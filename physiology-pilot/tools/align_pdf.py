#!/usr/bin/env python3
"""Locate probable PDF pages for TXT lines using distinctive character anchors."""
import argparse
import hashlib
import json
import re
import unicodedata
from pathlib import Path

import fitz


def normalized(value):
    return "".join(c for c in unicodedata.normalize("NFKC", value) if c.isalnum())


def anchors(value, size=14):
    if len(value) < size:
        return []
    positions = set(range(0, len(value) - size + 1, 8))
    positions.add(len(value) - size)
    return sorted({value[p:p + size] for p in positions})


def align(txt, pdf, line_start, line_end, pdf_start, pdf_end, print_offset):
    lines = txt.read_text(encoding="utf-8-sig").splitlines()
    with fitz.open(pdf) as doc:
        if not 1 <= pdf_start <= pdf_end <= len(doc):
            raise ValueError("PDF page range is invalid")
        if not 1 <= line_start <= line_end <= len(lines):
            raise ValueError("TXT line range is invalid")
        pages = {p: normalized(doc[p - 1].get_text()) for p in range(pdf_start, pdf_end + 1)}
        records = []
        fragment_lines = []
        for n in range(line_start, line_end + 1):
            raw = lines[n - 1]
            norm = normalized(raw)
            needles = anchors(norm)
            scores = [(p, sum(needle in content for needle in needles)) for p, content in pages.items()]
            matched = [{"pdf_page": p, "printed_page": p - print_offset, "anchors": score}
                       for p, score in scores if score > 0]
            matched.sort(key=lambda hit: (-hit["anchors"], hit["pdf_page"]))
            if matched:
                best = matched[0]["anchors"]
                matched = [hit for hit in matched if hit["anchors"] >= max(1, best // 4)]
            fragment = bool(raw.strip()) and not re.search(r"[\u3400-\u9fffA-Za-z]", raw) and bool(re.search(r"[+−⁺⁻-]", raw))
            if fragment:
                fragment_lines.append(n)
            records.append({
                "txt_line": n, "anchor_count": len(needles), "candidate_pages": matched,
                "possible_detached_symbol_fragment": fragment,
            })
    with pdf.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    return {"txt_filename": txt.name, "txt_sha256": hashlib.sha256(txt.read_bytes()).hexdigest(),
            "pdf_filename": "生理学第10版.pdf", "pdf_sha256": digest, "pdf_pages": [pdf_start, pdf_end],
            "printed_pages": [pdf_start - print_offset, pdf_end - print_offset],
            "source_line_range": [line_start, line_end],
            "possible_detached_symbol_lines": fragment_lines,
            "records": records, "review_note": "Anchor matches locate candidate pages, not proof of OCR accuracy. Formula and diagram evidence is reviewed separately."}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("txt", type=Path)
    parser.add_argument("pdf", type=Path)
    parser.add_argument("--lines", nargs=2, type=int, required=True)
    parser.add_argument("--pages", nargs=2, type=int, required=True)
    parser.add_argument("--print-offset", type=int, required=True)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    result = align(args.txt,args.pdf,*args.lines,*args.pages,args.print_offset)
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding="utf-8")
    print(f"Mapped {len(result['records'])} TXT lines against {args.pages[1]-args.pages[0]+1} PDF pages")
