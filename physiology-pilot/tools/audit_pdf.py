#!/usr/bin/env python3
"""Record page-level text-layer quality and render selected source pages."""
import argparse
import hashlib
import json
from pathlib import Path

import fitz


def inspect(source: Path, out: Path, render: list[int], dpi: int) -> None:
    out.mkdir(parents=True, exist_ok=True)
    text_dir = out / "text"
    text_dir.mkdir(exist_ok=True)
    pages = []
    with source.open("rb") as stream:
        source_hash = hashlib.file_digest(stream, "sha256").hexdigest()
    with fitz.open(source) as document:
        invalid = [number for number in render if not 1 <= number <= len(document)]
        if invalid:
            raise ValueError(f"page outside the PDF: {invalid}")
        for index, page in enumerate(document):
            number = index + 1
            content = page.get_text("text", sort=True)
            text_file = text_dir / f"{number:04}.txt"
            text_file.write_text(content, encoding="utf-8")
            pages.append({
                "pdf_page": number,
                "page_label": page.get_label() or None,
                "characters": len(content.strip()),
                "cjk_characters": sum("\u3400" <= char <= "\u9fff" for char in content),
                "replacement_characters": content.count("\ufffd"),
                "embedded_images": len(page.get_image_info()),
                "requires_visual_review": True,
                "text_file": str(text_file.relative_to(out)),
            })
        for number in sorted(set(render)):
            page = document[number - 1]
            page.get_pixmap(dpi=dpi, alpha=False).save(out / f"page-{number:04}.png")
    manifest = {"filename": source.name, "sha256": source_hash, "pages": pages}
    (out / "manifest.json").write_text(
        json.dumps(manifest, indent=2, ensure_ascii=False), encoding="utf-8"
    )
    print(f"Inspected {len(pages)} pages; rendered {len(set(render))} pages.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("pdf", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--render", type=int, nargs="*", default=[])
    parser.add_argument("--dpi", type=int, default=300)
    args = parser.parse_args()
    inspect(args.pdf, args.output, args.render, args.dpi)
