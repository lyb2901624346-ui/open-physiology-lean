#!/usr/bin/env python3
"""Test the complete chapter-one catalog and Rust/Lean teaching models."""
import itertools
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLI = ROOT / "engine" / "target" / "debug" / "physio"
TRI = [None, False, True]
count = 0


def run(*args):
    return json.loads(subprocess.check_output([str(CLI), *args], text=True))


def evaluate(rule, data, expected):
    global count
    result = run("evaluate", rule, json.dumps(data))
    assert result["result"]["status"] == expected, (rule, data, result)
    assert result["source_review"] == "pdf_visual_checked"
    assert result["implementation"] == "lean"
    assert result["source"]["chapter"] == 1
    assert 24 <= result["source"]["pdf_page"] <= 35
    count += 1
    return result["result"]


def requirements(values):
    if False in values:
        return "not_met"
    if None in values:
        return "missing_input"
    return "conditions_met"


def check_models():
    for focus, status in [(None,"missing_input"),("molecule","cellular_molecular"),("cell","cellular_molecular"),("organ","organ_system"),("system","organ_system"),("whole_organism","whole_organism")]:
        evaluate("intro.research.study_level",{"focus":focus},status)

    for phase, preparation in itertools.product([None,"acute","chronic"],[None,"intact_awake","intact_anesthetized","isolated"]):
        if None in (phase, preparation):
            status="missing_input"
        elif phase=="acute":
            status="acute_in_vitro" if preparation=="isolated" else "acute_in_vivo"
        else:
            status="chronic" if preparation=="intact_awake" else "outside_model"
        evaluate("intro.research.experiment_type",{"phase":phase,"preparation":preparation},status)

    for values in itertools.product(TRI,repeat=3):
        evaluate("intro.research.levels_evidence",dict(zip(["cellular_molecular_evidence","organ_system_evidence","whole_organism_evidence"],values)),requirements(values))
        evaluate("intro.life.stimulus_conditions",dict(zip(["adequate_strength","adequate_duration","appropriate_change_rate"],values)),requirements(values))

    for protocol,strength,threshold in itertools.product(TRI,[None,-1,0,1,2,3],[None,-1,0,1,2]):
        if protocol is False:
            status="incomparable"
        elif None in (protocol,strength,threshold):
            status="missing_input"
        elif strength<0 or threshold<=0:
            status="invalid_input"
        elif strength<threshold:
            status="subthreshold"
        elif strength==threshold:
            status="threshold"
        else:
            status="suprathreshold"
        evaluate("intro.life.stimulus_class",{"same_protocol":protocol,"strength":strength,"threshold":threshold},status)

    for site in [None,"cytosol","plasma","interstitial","lymph","cerebrospinal","stomach_lumen","intestinal_lumen","sweat_duct","urethra_lumen","bladder_lumen"]:
        if site is None:
            status="missing_input"
        elif site=="cytosol":
            status="intracellular"
        elif site in {"plasma","interstitial","lymph","cerebrospinal"}:
            status="internal_extracellular"
        else:
            status="external_connected_lumen"
        evaluate("intro.fluid.compartment",{"site":site},status)

    for mass in [None,-1,0,1,70000,2147483647]:
        status="missing_input" if mass is None else "invalid_mass" if mass<=0 else "ok"
        r=evaluate("intro.fluid.mass_partition",{"mass_g":mass},status)
        if status=="ok":
            assert (r["total_fluid_numerator"],r["intracellular_numerator"],r["extracellular_numerator"],r["denominator"])==(3*mass,2*mass,mass,5)

    for same, lo, hi, obs in itertools.product(TRI,[None,-1,1],[None,0,2],[None,[],[None],[0],[1],[2],[3],[1,None],[None,3],[0,1,2]]):
        if same is False:
            status="incomparable"
        elif same is None or lo is None or hi is None:
            status="missing_input"
        elif hi<lo:
            status="invalid_interval"
        elif not obs:
            status="missing_input"
        elif any(v is not None and (v<lo or v>hi) for v in obs):
            status="outside_observed_interval"
        elif None in obs:
            status="missing_input"
        else:
            status="within_observed_interval"
        evaluate("intro.homeostasis.range",{"same_units":same,"lower":lo,"upper":hi,"observations":obs},status)

    for path,target,neuron in itertools.product([None,"blood","local_diffusion"],[None,"self","neighbor","distant"],TRI):
        if path=="blood" and neuron is True:
            status="neurocrine"
        elif path=="blood" and neuron is False:
            status="telecrine"
        elif path=="local_diffusion" and target is not None:
            status={"self":"autocrine","neighbor":"paracrine","distant":"outside_model"}[target]
        else:
            status="missing_input"
        evaluate("intro.regulation.humoral_route",{"path":path,"target_relation":target,"neuron_blood_release":neuron},status)

    labels=["neural","humoral","intrinsic"]
    for values in itertools.product(TRI,repeat=3):
        status="partial_evidence" if None in values else "known_modes"
        r=evaluate("intro.regulation.modes",dict(zip(labels,values)),status)
        assert r["known_modes"]==[label for label,v in zip(labels,values) if v is True]
        assert r["unassessed"]==[label for label,v in zip(labels,values) if v is None]

    for output,anticipation in itertools.product(TRI,repeat=2):
        status="missing_input" if None in (output,anticipation) else {(True,True):"combined",(True,False):"feedback",(False,True):"feedforward",(False,False):"neither_identified"}[(output,anticipation)]
        evaluate("intro.feedback.control_mode",{"uses_output_feedback":output,"anticipates_disturbance":anticipation},status)

    for same,target,current,correction in itertools.product(TRI,[None,-1,0,2],[None,-2,0,3],[None,-4,-1,0,1,5]):
        status="incomparable" if same is False else "missing_input" if None in (same,target,current,correction) else "ok"
        r=evaluate("intro.feedback.correction_step",{"same_units":same,"target":target,"current":current,"correction":correction},status)
        if status=="ok":
            before=current-target; after=current+correction-target
            trend="at_setpoint" if after==0 else "toward_setpoint" if abs(after)<abs(before) else "away_from_setpoint" if abs(after)>abs(before) else "unchanged_error_magnitude"
            assert (r["error_before"],r["error_after"],r["new_value"],r["trend"],r["crossed_setpoint"])==(before,after,current+correction,trend,before*after<0)


def check_catalog():
    chapter=run("chapter","1")
    assert chapter["structured_entries"]==47
    assert chapter["executable_rules"]==16
    assert chapter["visual_checked_entries"]==47
    assert chapter["review_status"]=="pdf_visual_checked"
    alignment=run("audit","1")
    assert alignment["pdf_pages"]==[24,35]
    assert len(alignment["records"])==106
    corrections=run("corrections","1")
    assert corrections["reviewed_printed_pages"]==list(range(1,13))
    assert any(c["kind"]=="duplicated_ocr_characters" for c in corrections["corrections"])
    for entry in chapter["entries"]:
        source=entry["source"]
        assert 1<=source["line_start"]<=source["line_end"]<=106
        assert source["pdf_sha256"]==alignment["pdf_sha256"]
        assert source["sha256"]==alignment["txt_sha256"]
        assert all(p+23==q for p,q in zip(source["printed_pages"],source["pdf_pages"]))
        if "executable_rule" in entry:
            assert entry["formalization"]["proofs"]
    subprocess.run([sys.executable,str(ROOT/"tools"/"generate_intro_catalog.py"),"--check"],check=True)
    for rule,data in [
        ("intro.research.study_level",{"focus":"unknown"}),
        ("intro.fluid.compartment",{"site":"unknown"}),
        ("intro.homeostasis.range",{"observations":["x"]}),
        ("intro.regulation.humoral_route",{"path":"local"}),
        ("intro.feedback.correction_step",{"correction":"4"}),
        ("intro.life.stimulus_class",{"extra":1}),
    ]:
        p=subprocess.run([str(CLI),"evaluate",rule,json.dumps(data)],capture_output=True,text=True)
        assert p.returncode!=0,(rule,data)


if __name__=="__main__":
    check_models()
    check_catalog()
    print(f"New introduction rule cases passed: {count}")
    print("Catalog, provenance, correction ledger, invalid-input and query checks passed")
