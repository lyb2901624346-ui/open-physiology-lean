#!/usr/bin/env python3
"""Generate a typed Lean representation of all chapter-six knowledge entries."""
import argparse
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def lean_string(value):
    return json.dumps(value, ensure_ascii=False)


def lean_list(values):
    return "[" + ", ".join(values) + "]"


def generate():
    entries = [
        e for e in json.loads((ROOT / "knowledge/entries.json").read_text(encoding="utf-8"))
        if e.get("source") and e["source"]["chapter"] == 6
    ]
    sections = json.loads((ROOT / "knowledge/source_index.json").read_text(encoding="utf-8"))["chapters"][5]["sections"]
    section_numbers = {s["title"]: i for i, s in enumerate(sections, 1)}
    rows = []
    for entry in entries:
        source = entry["source"]
        rule = f"some {lean_string(entry['executable_rule'])}" if "executable_rule" in entry else "none"
        row = [
            lean_string(entry["id"]), lean_string(entry["title"]), lean_string(entry["statement"]),
            str(section_numbers[source["section"]]), str(source["line_start"]), str(source["line_end"]),
            lean_list(map(str, source["printed_pages"])),
            lean_list(map(lean_string, entry["prerequisites"])), rule,
        ]
        rows.append("  ⟨" + ", ".join(row) + "⟩")
    return """import Std

namespace DigestionCatalog

set_option maxHeartbeats 2000000
set_option maxRecDepth 30000

-- Generated from the reviewed knowledge catalog. These are source-linked
-- educational statements; the theorems check structural catalog properties.
structure Concept where
  id : String
  title : String
  statement : String
  sectionNumber : Nat
  txtStart : Nat
  txtEnd : Nat
  printedPages : List Nat
  prerequisites : List String
  executableRule : Option String
  deriving Repr

def concepts : List Concept := [
""" + ",\n".join(rows) + """
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 30000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 30000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6,7,8] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 30000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 8 ∧ 2307 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 2755) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (165 ≤ p ∧ p ≤ 195))) = true := by
  decide

set_option maxRecDepth 30000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = """ + str(len(entries)) + """ := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = """ + str(sum("executable_rule" in e for e in entries)) + """ := by decide

end DigestionCatalog
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    target = ROOT / "proofs/DigestionCatalog.lean"
    content = generate()
    if args.check:
        if target.read_text(encoding="utf-8") != content:
            raise SystemExit("Lean catalog and JSON entries differ")
        print("Lean catalog matches source-linked JSON entries")
    else:
        target.write_text(content, encoding="utf-8")
