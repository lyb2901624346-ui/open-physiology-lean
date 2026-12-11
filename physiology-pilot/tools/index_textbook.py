#!/usr/bin/env python3
"""Build a source-location catalog and OCR triage without copying textbook prose."""
import argparse
import hashlib
import json
import re
from pathlib import Path

CHAPTER = re.compile(r"^第[一二三四五六七八九十0-9]+章\s*(.+)$")
SECTION = re.compile(r"^第[一二三四五六七八九十0-9]+节\s*(.+)$")
CJK = re.compile(r"[\u3400-\u9fff]")
FIGURE = re.compile(r"图\s*\d+\s*[-－—]\s*\d+")
TABLE = re.compile(r"表\s*\d+\s*[-－—]\s*\d+")


def index(source: Path):
    data = source.read_bytes()
    text = data.decode("utf-8-sig")
    lines = text.splitlines()
    chapters = []
    duplicate_candidates = []
    incomplete_candidates = []
    figure_caption_lines = []
    table_caption_lines = []
    back_matter_start = None
    recommended_reading_start = None
    current = None

    for number, line in enumerate(lines, 1):
        line = line.strip()
        if line == "推荐阅读" and current and current["chapter"] == 13:
            recommended_reading_start = number
            current["line_end"] = number - 1
            current = None
        if line == "中英文名词对照索引":
            back_matter_start = number
            if current:
                current["line_end"] = number - 1
            current = None
        if back_matter_start is not None:
            continue
        match = CHAPTER.match(line)
        if match and len(line) <= 65:
            if current:
                current["line_end"] = number - 1
            current = {"chapter": len(chapters) + 1, "title": match.group(1).strip(),
                       "line_start": number, "line_end": None, "sections": []}
            chapters.append(current)
        match = SECTION.match(line)
        if match and current and len(line) <= 80:
            current["sections"].append({"title": match.group(1).strip(), "line": number})
        if FIGURE.match(line):
            figure_caption_lines.append(number)
        if TABLE.match(line):
            table_caption_lines.append(number)
        if len(line) >= 8:
            repeated = sum(a == b and CJK.fullmatch(a) is not None for a, b in zip(line, line[1:]))
            if repeated / len(line) >= 0.30:
                duplicate_candidates.append(number)
        # Long prose ending without sentence punctuation may be a wrapped line or a missing span.
        if len(line) >= 100 and CJK.search(line[-1]):
            incomplete_candidates.append(number)
    if current:
        current["line_end"] = len(lines)
    return {
        "source": source.name,
        "sha256": hashlib.sha256(data).hexdigest(),
        "encoding": "UTF-8",
        "bytes": len(data),
        "characters": len(text),
        "lines": len(lines),
        "replacement_characters": text.count("\ufffd"),
        "chapters": chapters,
        "index_start_line": back_matter_start,
        "back_matter": {"recommended_reading_start_line": recommended_reading_start, "index_start_line": back_matter_start},
        "figure_mentions": len(FIGURE.findall(text)),
        "table_mentions": len(TABLE.findall(text)),
        "figure_caption_candidates": figure_caption_lines,
        "table_caption_candidates": table_caption_lines,
        "repeated_character_candidates": duplicate_candidates,
        "unpunctuated_long_line_candidates": incomplete_candidates,
        "review_status": "pdf_pending",
        "note": "Candidate flags are heuristics, not confirmed OCR errors or a coverage score. Source coordinates are TXT lines."
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    result = index(args.source)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, ensure_ascii=False, indent=2), encoding="utf-8")
    print(f"Indexed {len(result['chapters'])} chapters and {result['lines']} lines.")
