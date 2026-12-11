#!/usr/bin/env python3
"""Check executable cell models, numerical examples, and source provenance."""
import itertools
import json
import math
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLI = ROOT / "engine" / "target" / "debug" / "physio"
count = 0


def run(*args):
    return json.loads(subprocess.check_output([str(CLI), *args], text=True))


def evaluate(rule, data, status):
    global count
    value = run("evaluate", rule, json.dumps(data))
    assert value["result"]["status"] == status, (rule, data, value)
    assert value["implementation"] == "lean"
    assert value["source_review"] == "pdf_visual_checked"
    assert value["source"]["chapter"] == 2
    assert 36 <= value["source"]["pdf_page"] <= 75
    count += 1
    return value["result"]


def check_models():
    for eligible, inside, outside in itertools.product([None, False, True], [None, -1, 0, 2], [None, -1, 0, 3]):
        if eligible is False:
            status = "outside_model"
        elif eligible is None or inside is None or outside is None:
            status = "missing_input"
        elif min(inside, outside) < 0:
            status = "invalid_concentration"
        elif inside > outside:
            status = "outward"
        elif inside < outside:
            status = "inward"
        else:
            status = "no_net_diffusion"
        evaluate("cell.transport.diffusion", {"confirmed_neutral_permeable_same_units": eligible,
                                                "inside": inside, "outside": outside}, status)

    for cycles in [None, -1, 0, 1, 10, 2147483647]:
        status = "missing_input" if cycles is None else "invalid_cycles" if cycles < 0 else "ok"
        r = evaluate("cell.transport.sodium_pump", {"cycles": cycles}, status)
        if status == "ok":
            assert (r["sodium_out"],r["potassium_in"],r["atp_consumed"],r["net_positive_charge_out_e"]) == (3*cycles,2*cycles,cycles,cycles)

    for family, status in [(None,"missing_input"),("gs","stimulates_ac_increases_camp"),("gi","inhibits_ac_decreases_camp")]:
        evaluate("cell.signal.ac_camp", {"family": family}, status)

    for same, inside, outside, z in itertools.product([None,False,True], [None,0,4,140], [None,0,4,140], [-1,0,1,2,None]):
        if same is False:
            status = "incomparable"
        elif same is None or inside is None or outside is None or z is None:
            status = "missing_input"
        elif min(inside,outside)<=0 or z==0:
            status = "invalid_input"
        else:
            status = "ok"
        r=evaluate("cell.electric.nernst",{"same_units":same,"inside":inside,"outside":outside,"valence":z},status)
        if status=="ok":
            expected=61.5/z*math.log10(outside/inside)
            assert abs(r["approx_mv"]-expected)<1e-5
            assert r["exact_sign_model"]==("negative" if z*(outside-inside)<0 else "positive" if z*(outside-inside)>0 else "zero")

    for p_k,p_na in itertools.product([0,1,100], [0,1,4]):
        data=dict(same_units=True,k_inside=140,k_outside=4,na_inside=12,na_outside=145,p_k=p_k,p_na=p_na)
        status="invalid_input" if p_k==p_na==0 else "ok"
        r=evaluate("cell.electric.goldman",data,status)
        if status=="ok":
            out=p_k*4+p_na*145; inside=p_k*140+p_na*12
            assert abs(r["approx_mv"]-61.5*math.log10(out/inside))<1e-5
            assert r["exact_sign_model"]==("negative" if out<inside else "positive" if out>inside else "zero")
    evaluate("cell.electric.goldman", {"same_units":False}, "incomparable")
    evaluate("cell.electric.goldman", {"same_units":True}, "missing_input")
    evaluate("cell.electric.goldman",dict(same_units=True,k_inside=0,k_outside=4,na_inside=12,na_outside=145,p_k=100,p_na=4),"invalid_input")

    for g,v,e in itertools.product([None,-1,0,2], [None,-70,0,60], [None,-90,0,60]):
        status="missing_input" if None in (g,v,e) else "invalid_conductance" if g<0 else "ok"
        r=evaluate("cell.electric.channel_current",{"conductance_ns":g,"vm_mv":v,"equilibrium_mv":e},status)
        if status=="ok":
            assert r["current_pa"]==g*(v-e) and r["driving_force_mv"]==v-e
            assert r["direction"]==("inward_current" if r["current_pa"]<0 else "outward_current" if r["current_pa"]>0 else "zero_current")

    for n,p,i in itertools.product([None,-1,0,5,2147483647], [None,-1,0,2500,10000,10001], [None,-2147483648,0,3]):
        status="missing_input" if None in (n,p,i) else "invalid_input" if n<0 or not 0<=p<=10000 else "ok"
        r=evaluate("cell.electric.population_current",{"channel_count":n,"open_probability_bp":p,"single_current_pa":i},status)
        if status=="ok":
            assert r["current_pa_numerator"]==n*p*i and r["denominator"]==10000

    for c,v in itertools.product([None,-1,0,20,2147483647], [None,-70,0,60]):
        status="missing_input" if None in (c,v) else "invalid_capacitance" if c<0 else "ok"
        r=evaluate("cell.electric.capacitor_charge",{"capacitance_pf":c,"voltage_mv":v},status)
        if status=="ok":
            assert r["charge_fc"]==c*v

    for phase,adequate in itertools.product([None,"absolute","relative","resting"],[None,False,True]):
        status="blocked" if phase=="absolute" else "missing_input" if phase is None or adequate is None else "possible_in_model" if adequate else "insufficient_stimulus"
        evaluate("cell.electric.refractory",{"phase":phase,"adequate_stimulus":adequate},status)

    for before,after,thick,thin in [(None,2100,1600,1000),(2500,2100,1600,1000),(2500,1900,1600,1000),(2500,2500,1600,1000),(1500,1200,1600,1000),(2100,2500,1600,1000),(5000,2100,1600,1000),(2500,2100,0,1000),(2500,2100,1600,-1)]:
        status="missing_input" if None in (before,after,thick,thin) else "outside_model" if thick<=0 or thin<=0 or after<thick or before<after or before>thick+2*thin or thin>after else "ok"
        r=evaluate("cell.muscle.sarcomere",{"before_nm":before,"after_nm":after,"thick_nm":thick,"thin_nm":thin},status)
        if status=="ok":
            for label,length in [("before",before),("after",after)]:
                assert r[label]=={"a_band_nm":thick,"combined_i_band_nm":length-thick,"h_band_nm":max(0,length-2*thin)}
            assert r["after"]["combined_i_band_nm"]<=r["before"]["combined_i_band_nm"]
            assert r["after"]["h_band_nm"]<=r["before"]["h_band_nm"]

    for kind,status in [(None,"missing_input"),("skeletal","troponin_c"),("cardiac","troponin_c"),("smooth","calmodulin_mlck")]:
        evaluate("cell.muscle.calcium_sensor",{"muscle_type":kind},status)


def check_provenance():
    chapter=run("chapter","2")
    assert chapter["structured_entries"]==62
    assert chapter["executable_rules"]==11
    assert chapter["visual_checked_entries"]==15
    assert chapter["pdf_text_aligned_entries"]==47
    alignment=run("audit","2")
    assert alignment["pdf_pages"]==[36,75] and len(alignment["records"])==724
    assert len(alignment["possible_detached_symbol_lines"])==211
    corrections=run("corrections","2")
    assert len([c for c in corrections["corrections"] if c["kind"]=="missing_formula"])==6
    assert any(c.get("corrected_fragment")=="动作电位" for c in corrections["corrections"])
    for e in chapter["entries"]:
        source=e["source"]
        assert 107<=source["line_start"]<=source["line_end"]<=830
        assert source["pdf_sha256"]==alignment["pdf_sha256"]
        assert source["sha256"]==alignment["txt_sha256"]
        assert all(p+23==q for p,q in zip(source["printed_pages"],source["pdf_pages"]))
    assert len(run("search","Nernst")["results"])>=1
    for rule,data in [("cell.electric.nernst",{"inside":"140"}),("cell.signal.ac_camp",{"family":"gq"}),("cell.electric.refractory",{"phase":"unknown"}),("cell.muscle.calcium_sensor",{"muscle_type":"other"}),("cell.transport.sodium_pump",{"unknown":5})]:
        p=subprocess.run([str(CLI),"evaluate",rule,json.dumps(data)],capture_output=True,text=True)
        assert p.returncode!=0,(rule,data)


if __name__=="__main__":
    check_models()
    check_provenance()
    print(f"Chapter 2 Rust-to-Lean rule cases passed: {count}")
    print("PDF/TXT provenance, correction ledger, query and invalid-input checks passed")
