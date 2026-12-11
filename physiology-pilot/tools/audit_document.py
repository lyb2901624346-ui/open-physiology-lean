#!/usr/bin/env python3
"""Inspect document structure and visual evidence before knowledge extraction."""
import argparse
import hashlib
import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path
from zipfile import ZipFile

from lxml import etree
from PIL import Image, ImageOps, ImageSequence

from audit_pdf import inspect as inspect_pdf


PANDOC_READERS = {
    ".docx": "docx", ".odt": "odt", ".rtf": "rtf", ".epub": "epub",
    ".md": "markdown", ".markdown": "markdown", ".html": "html", ".htm": "html",
}
IMAGE_SUFFIXES = {".png", ".jpg", ".jpeg", ".tif", ".tiff", ".webp", ".bmp"}
NS = {
    "w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main",
    "m": "http://schemas.openxmlformats.org/officeDocument/2006/math",
    "r": "http://schemas.openxmlformats.org/officeDocument/2006/relationships",
}


def save_json(path, value):
    path.write_text(json.dumps(value, indent=2, ensure_ascii=False), encoding="utf-8")


def read_text(source):
    data = source.read_bytes()
    if data.startswith((b"\xff\xfe", b"\xfe\xff")):
        encodings = ("utf-16",)
    else:
        encodings = ("utf-8-sig", "gb18030")
    for encoding in encodings:
        try:
            return data.decode(encoding), encoding
        except UnicodeDecodeError:
            continue
    raise ValueError("Could not decode source as UTF-8, UTF-16 or GB18030")


def line_index(source, out):
    text, encoding = read_text(source)
    lines = [{"line": index, "text": line}
             for index, line in enumerate(text.splitlines(), 1)]
    save_json(out / "lines.json", lines)
    return {"encoding": encoding, "line_count": len(lines), "lines_file": "lines.json"}


def convert_office(source, out, target):
    """Produce a review copy with its own page numbering."""
    out.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="physio-lo-") as profile:
        result = subprocess.run(
            ["soffice", "--headless", f"-env:UserInstallation={Path(profile).as_uri()}",
             "--convert-to", target, "--outdir", str(out.resolve()), str(source.resolve())],
            capture_output=True, text=True, timeout=300, check=False,
        )
    converted = out / (source.stem + "." + target)
    if result.returncode or not converted.is_file() or converted.stat().st_size == 0:
        raise RuntimeError(f"Office conversion failed: {result.stdout}\n{result.stderr}")
    return converted


def inspect_docx_native(source, out):
    """Index native Word paragraphs, cells, equations and review annotations."""
    parser = etree.XMLParser(resolve_entities=False, no_network=True)
    parts = []
    paragraphs = []
    with ZipFile(source) as archive:
        names = archive.namelist()
        xml_parts = ["word/document.xml"]
        xml_parts += [name for name in names if name in {
            "word/footnotes.xml", "word/endnotes.xml", "word/comments.xml"
        } or (name.startswith(("word/header", "word/footer")) and name.endswith(".xml"))]
        for part in xml_parts:
            tree = etree.fromstring(archive.read(part), parser)
            counts = {
                "tables": len(tree.xpath(".//w:tbl", namespaces=NS)),
                "equations": len(tree.xpath(".//m:oMath", namespaces=NS)),
                "drawings": len(tree.xpath(".//w:drawing | .//w:pict", namespaces=NS)),
                "embedded_objects": len(tree.xpath(".//w:object | .//w:altChunk", namespaces=NS)),
                "tracked_changes": len(tree.xpath(".//w:ins | .//w:del | .//w:moveFrom | .//w:moveTo", namespaces=NS)),
            }
            parts.append({"part": part, **counts})
            for paragraph in tree.xpath(".//w:p", namespaces=NS):
                tokens = []
                for node in paragraph.xpath(".//w:t | .//w:delText | .//m:t | .//w:tab | .//w:br", namespaces=NS):
                    name = etree.QName(node).localname
                    if name == "tab":
                        tokens.append("\t")
                    elif name == "br":
                        tokens.append("\n")
                    else:
                        tokens.append(node.text or "")
                style = paragraph.xpath("./w:pPr/w:pStyle/@w:val", namespaces=NS)
                math = paragraph.xpath(".//m:oMath", namespaces=NS)
                paragraph_item = {
                    "part": part,
                    "xpath": paragraph.getroottree().getpath(paragraph),
                    "text": "".join(tokens),
                    "style": style[0] if style else None,
                    "equations_omml": [etree.tostring(node, encoding="unicode") for node in math],
                    "images": paragraph.xpath(".//@r:embed | .//@r:link", namespaces=NS),
                    "note_refs": paragraph.xpath(".//w:footnoteReference/@w:id | .//w:endnoteReference/@w:id", namespaces=NS),
                    "vertical_alignment": paragraph.xpath(".//w:vertAlign/@w:val", namespaces=NS),
                    "requires_visual_review": True,
                }
                paragraphs.append(paragraph_item)
    save_json(out / "word_paragraphs.json", paragraphs)
    return {"parts": parts, "paragraph_count": len(paragraphs),
            "paragraphs_file": "word_paragraphs.json"}


def inspect_native_math(source, out, suffix):
    """Preserve math markup that may be flattened by a document converter."""
    candidates = []

    def scan(part, root):
        matches = root.xpath(
            "//*[local-name()='math' or local-name()='object' or "
            "contains(concat(' ', normalize-space(@class), ' '), ' math ')]"
        )
        for node in matches:
            candidates.append({
                "part": part, "xpath": node.getroottree().getpath(node),
                "markup": etree.tostring(node, encoding="unicode"),
                "requires_visual_review": True,
            })

    if suffix in {".odt", ".epub"}:
        parser = etree.XMLParser(resolve_entities=False, no_network=True)
        with ZipFile(source) as archive:
            for name in archive.namelist():
                if suffix == ".odt" and name.endswith("content.xml"):
                    scan(name, etree.fromstring(archive.read(name), parser))
                elif suffix == ".epub" and name.lower().endswith((".xhtml", ".html", ".htm")):
                    raw = archive.read(name)
                    try:
                        root = etree.fromstring(raw, parser)
                    except etree.XMLSyntaxError:
                        root = etree.HTML(raw, etree.HTMLParser(no_network=True))
                    if root is not None:
                        scan(name, root)
    elif suffix in {".html", ".htm"}:
        content, _ = read_text(source)
        root = etree.HTML(content, etree.HTMLParser(no_network=True))
        if root is not None:
            scan(source.name, root)
    elif suffix == ".rtf":
        raw = source.read_bytes()
        controls = Counter(
            item.decode("ascii") for item in re.findall(
                rb"\\(object|objdata|field|sub|super|pict)\b", raw
            )
        )
        return {"rtf_control_counts": dict(controls), "requires_visual_review": True}
    else:
        return None
    save_json(out / "native_math_candidates.json", candidates)
    return {"candidate_count": len(candidates), "file": "native_math_candidates.json"}


def walk_pandoc(value, path=()):
    if isinstance(value, dict):
        if "t" in value:
            yield path, value["t"]
        for key, child in value.items():
            yield from walk_pandoc(child, (*path, key))
    elif isinstance(value, list):
        for index, child in enumerate(value):
            yield from walk_pandoc(child, (*path, index))


def inspect_structured(source, out, reader):
    command = ["pandoc", "--from", reader, "--to", "json"]
    if reader == "docx":
        command += ["--track-changes=all"]
    if reader in {"docx", "odt", "epub"}:
        command += ["--extract-media=media"]
    # Normalize plain-text formats with known encodings before passing to Pandoc.
    if reader in {"markdown", "html"}:
        content, _ = read_text(source)
        result = subprocess.run(command, input=content, cwd=out, capture_output=True,
                                text=True, check=True, timeout=300)
    else:
        result = subprocess.run([*command, str(source.resolve())], cwd=out,
                                capture_output=True, text=True, check=True, timeout=300)
    ast = json.loads(result.stdout)
    save_json(out / "structure.json", ast)
    types = Counter(kind for _, kind in walk_pandoc(ast))
    locators = [
        {"path": list(path), "type": kind, "requires_visual_review": True}
        for path, kind in walk_pandoc(ast.get("blocks", []), ("blocks",))
        if kind in {"Header", "Para", "Table", "Math", "Image", "Note",
                    "Figure", "CodeBlock", "RawBlock", "RawInline", "Superscript", "Subscript"}
    ]
    save_json(out / "locators.json", locators)
    return {"reader": reader, "node_counts": dict(types), "ast_file": "structure.json",
            "locators_file": "locators.json", "warnings": result.stderr.strip()}


def run_ocr(image, output, tessdata, lang):
    command = ["tesseract", str(image), str(output), "-l", lang, "--psm", "3"]
    if tessdata is not None:
        command += ["--tessdata-dir", str(tessdata)]
    command += ["-c", "tessedit_create_txt=1", "-c", "tessedit_create_tsv=1"]
    subprocess.run(command, capture_output=True, text=True, check=True, timeout=180)
    for suffix in (".txt", ".tsv"):
        if not output.with_suffix(suffix).is_file():
            raise RuntimeError(f"OCR did not generate {suffix} output")


def inspect_pdf_source(source, out, render, ocr_pages, dpi, tessdata, lang):
    selected = sorted(set(render) | set(ocr_pages))
    inspect_pdf(source, out, selected, dpi)
    page_manifest = json.loads((out / "manifest.json").read_text(encoding="utf-8"))
    for record in page_manifest["pages"]:
        number = record["pdf_page"]
        record["ocr_recommended"] = record["characters"] < 30 or record["replacement_characters"] > 0
        if number in ocr_pages:
            base = out / f"ocr-{number:04}"
            run_ocr(out / f"page-{number:04}.png", base, tessdata, lang)
            record["ocr_text"] = base.with_suffix(".txt").name
            record["ocr_boxes"] = base.with_suffix(".tsv").name
    save_json(out / "manifest.json", page_manifest)
    return {"page_count": len(page_manifest["pages"]),
            "page_manifest": "manifest.json", "ocr_pages": sorted(set(ocr_pages))}


def inspect_image(source, out, tessdata, lang):
    records = []
    with Image.open(source) as image:
        for number, frame in enumerate(ImageSequence.Iterator(image), 1):
            png = out / f"image-{number:04}.png"
            rendered = ImageOps.exif_transpose(frame).convert("RGB")
            rendered.save(png)
            output = out / f"ocr-{number:04}"
            run_ocr(png, output, tessdata, lang)
            records.append({"image_index": number, "width": rendered.width, "height": rendered.height,
                            "render": png.name, "ocr_text": output.with_suffix(".txt").name,
                            "ocr_boxes": output.with_suffix(".tsv").name, "requires_visual_review": True})
    save_json(out / "images.json", records)
    return {"image_count": len(records), "records": "images.json"}


def audit(source, out, render, ocr_pages, dpi, tessdata, lang):
    if not source.is_file():
        raise FileNotFoundError(source)
    suffix = source.suffix.lower()
    supported = {".pdf", ".doc", ".txt"} | set(PANDOC_READERS) | IMAGE_SUFFIXES
    if suffix not in supported:
        raise ValueError(f"Unsupported extension: {suffix}")
    with source.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    # A new directory prevents stale evidence from an unrelated document or failed run.
    out.mkdir(parents=True, exist_ok=False)
    manifest = {"source_filename": source.name, "source_sha256": digest,
                "format": suffix[1:], "knowledge_status": "unreviewed"}
    if suffix == ".pdf":
        manifest["pdf"] = inspect_pdf_source(source, out / "pdf", render, ocr_pages, dpi, tessdata, lang)
    elif suffix in IMAGE_SUFFIXES:
        manifest["images"] = inspect_image(source, out, tessdata, lang)
    elif suffix == ".txt":
        manifest["text"] = line_index(source, out)
    else:
        review_source = source
        if suffix == ".doc":
            review_source = convert_office(source, out / "derived", "docx")
            manifest["derived_docx"] = str(review_source.relative_to(out))
            suffix = ".docx"
        if suffix in {".md", ".markdown", ".html", ".htm"}:
            manifest["text"] = line_index(source, out)
        if suffix == ".docx":
            manifest["word_native"] = inspect_docx_native(review_source, out)
        native_math = inspect_native_math(review_source, out, suffix)
        if native_math is not None:
            manifest["native_math"] = native_math
        manifest["structure"] = inspect_structured(review_source, out, PANDOC_READERS[suffix])
        if render or ocr_pages:
            if suffix not in {".docx", ".odt", ".rtf"}:
                raise ValueError("Page rendering is supported for PDF and editable office documents")
            preview = convert_office(review_source, out / "preview", "pdf")
            manifest["preview_pdf"] = str(preview.relative_to(out))
            manifest["preview_pages"] = inspect_pdf_source(
                preview, out / "preview" / "pages", render, ocr_pages, dpi, tessdata, lang)
            manifest["preview_page_note"] = "Converted page numbers are specific to this rendered copy."
    save_json(out / "intake.json", manifest)
    print(f"Inspected {source.name}; {out / 'intake.json'}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--output", required=True, type=Path)
    parser.add_argument("--render", type=int, nargs="*", default=[])
    parser.add_argument("--ocr", type=int, nargs="*", default=[])
    parser.add_argument("--dpi", type=int, default=300)
    local_tessdata = Path(__file__).resolve().parents[2] / "toolchains" / "tessdata"
    parser.add_argument("--tessdata", type=Path, default=local_tessdata if local_tessdata.exists() else None)
    parser.add_argument("--lang", default="chi_sim+eng")
    args = parser.parse_args()
    if args.dpi <= 0:
        parser.error("--dpi must be positive")
    if args.render or args.ocr:
        if args.source.suffix.lower() not in {".pdf", ".doc", ".docx", ".odt", ".rtf"}:
            parser.error("page selection is limited to PDF and office documents")
    audit(args.source, args.output, args.render, args.ocr, args.dpi, args.tessdata, args.lang)
