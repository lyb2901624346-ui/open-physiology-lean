#!/usr/bin/env python3
"""Exercise Rust-to-Lean calls, including unknown and invalid inputs."""
import itertools
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLI = ROOT / "engine" / "target" / "debug" / "physio"


def run(*args):
    return json.loads(subprocess.check_output([str(CLI), *args], text=True))


def evaluate(rule, data, expected):
    out = run("evaluate", rule, json.dumps(data))
    assert out["result"]["status"] == expected, (rule, data, out)
    assert out["implementation"] == "lean"
    assert out["source_review"] == "pdf_visual_checked"
    assert 24 <= out["source"]["pdf_page"] <= 35
    return out["result"]


def check_rules():
    count = 0
    for same, a, b in itertools.product([None, False, True], [None, -1, 0, 1, 2], [None, -1, 0, 1, 2]):
        if same is False:
            expect = "incomparable"
        elif same is None or a is None or b is None:
            expect = "missing_input"
        elif a <= 0 or b <= 0:
            expect = "invalid_threshold"
        elif a < b:
            expect = "first_higher"
        elif b < a:
            expect = "second_higher"
        else:
            expect = "equal"
        evaluate("excitability.compare_thresholds", {"same_protocol": same, "first": a, "second": b}, expect)
        count += 1

    for loop, a, b in itertools.product([None, False, True], [None, "increase", "decrease"], [None, "increase", "decrease"]):
        if loop is False:
            expect = "outside_model"
        elif loop is None or a is None or b is None:
            expect = "missing_input"
        elif a == b:
            expect = "positive_feedback"
        else:
            expect = "negative_feedback"
        evaluate("feedback.classify_direction", {"closed_loop": loop, "initial": a, "effect": b}, expect)
        count += 1

    components = ["receptor", "afferent", "center", "efferent", "effector"]
    for values in itertools.product([None, True, False], repeat=5):
        if False in values:
            expect = "incomplete"
        elif None in values:
            expect = "missing_input"
        else:
            expect = "structurally_complete"
        evaluate("reflex.check_structure", dict(zip(components, values)), expect)
        count += 1

    for volume in [None, -1, 0, 1, 10, 42000, 2147483647]:
        expect = "missing_input" if volume is None else "invalid_volume" if volume <= 0 else "ok"
        result = evaluate("fluid.model_partition", {"total_ml": volume}, expect)
        if volume and volume > 0:
            assert result["denominator"] == 3
            assert result["intracellular_numerator"] + result["extracellular_numerator"] == 3 * volume
            assert result["intracellular_numerator"] == 2 * result["extracellular_numerator"]
        count += 1
    return count


def check_knowledge():
    assert len(run("chapters")) == 13
    first = run("chapter", "1")
    assert first["structured_entries"] == 47 and first["executable_rules"] == 16
    assert run("chapter", "2")["structured_entries"] == 62
    assert run("search", "阈值")["results"]
    assert run("get", "feedback.feedforward")["source"]["line_start"] == 90
    assert run("evaluate", "demo.sum", '{"left":12,"right":3}')["result"]["value"] == 15

    entries = json.loads((ROOT / "knowledge" / "entries.json").read_text(encoding="utf-8"))
    ids = {entry["id"] for entry in entries}
    assert len(ids) == len(entries)
    index = run("audit")
    for entry in entries:
        assert set(entry["prerequisites"]) <= ids
        if entry["source"] and entry["source"]["chapter"] == 1:
            assert 1 <= entry["source"]["line_start"] <= entry["source"]["line_end"] <= 106
            assert entry["source"]["sha256"] == index["sha256"]
            assert entry["status"] == "pdf_visual_checked"

    invalid = [
        ["evaluate", "excitability.compare_thresholds", '{"first":"1","second":2}'],
        ["evaluate", "feedback.classify_direction", '{"initial":"sideways"}'],
        ["evaluate", "reflex.check_structure", '{"other":true}'],
        ["evaluate", "unknown", "{}"],
        ["chapter", "99"],
    ]
    for args in invalid:
        result = subprocess.run([str(CLI), *args], capture_output=True, text=True)
        assert result.returncode != 0, args


if __name__ == "__main__":
    print(f"Rust-to-Lean physiological rule cases passed: {check_rules()}")
    check_knowledge()
    print("Knowledge, provenance, chapter coverage, legacy demo and invalid-input checks passed")
