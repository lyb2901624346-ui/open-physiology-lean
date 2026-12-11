#!/usr/bin/env python3
"""Validate blood teaching models across the Rust/Lean boundary."""
import itertools as it
import json
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CLI = ROOT / "engine/target/debug/physio"
TRI = [None, False, True]
COUNT = 0

def run(*args):
    return json.loads(subprocess.check_output([str(CLI), *args], text=True))

def evaluate(rule, data, expected_status):
    global COUNT
    response = run("evaluate", "blood."+rule, json.dumps(data))
    assert response["result"]["status"] == expected_status,(rule,data,response)
    assert response["implementation"] == "lean"
    assert response["source_review"] == "pdf_visual_checked"
    assert response["source"]["chapter"] == 3
    assert 76 <= response["source"]["pdf_page"] <= 101
    COUNT += 1
    return response["result"]

def band(n,low,high):
    return "below_reference" if n<low else "above_reference" if n>high else "within_reference"

def checks():
    for p,t in it.product([None,-1,0,1,45,100,2**63-1], [None,-1,0,1,100,2**63-1]):
        status = "missing_input" if None in (p,t) else "invalid_volume" if p<0 or t<=0 or p>t else "ok"
        r=evaluate("composition.hematocrit",dict(packed_ul=p,total_ul=t),status)
        if status=="ok": assert (r["numerator"],r["denominator"]) == (100*p,t)
    for a,g in it.product([None,-1,0,29,30,49,50,51,2**63-1],[None,-1,0,20,2**63-1]):
        status="missing_input" if None in (a,g) else "invalid_input" if a<0 or g<=0 else band(2*a,3*g,5*g)
        r=evaluate("plasma.albumin_ratio",dict(albumin_mg_per_l=a,globulin_mg_per_l=g),status)
        if status.endswith("_reference"): assert (r["numerator"],r["denominator"])==(a,g)
    for confirmed in TRI:
        for a,b,c,d in it.product([0,1,3],repeat=4):
            status="outside_model" if confirmed is False else "missing_input" if confirmed is None else "invalid_concentration" if c>a or d>b else "ok"
            r=evaluate("osmosis.classify",dict(simple_membrane_same_units=confirmed,inside_total=a,outside_total=b,inside_effective=c,outside_effective=d),status)
            if status=="ok":
                sign=lambda x,y: "hypo" if y<x else "hyper" if y>x else "iso"
                assert r["osmolarity_relation"]==sign(a,b)+"osmotic"
                assert r["tonicity_relation"]==sign(c,d)+"tonic"
                assert r["cell_water_tendency"]==("into_cell" if d<c else "out_of_cell" if d>c else "no_net_osmotic_change")
    evaluate("osmosis.classify",dict(simple_membrane_same_units=True,inside_total=300,outside_total=300,inside_effective=300,outside_effective=0),"ok")
    evaluate("osmosis.classify",dict(simple_membrane_same_units=True,inside_total=-1,outside_total=1,inside_effective=0,outside_effective=0),"invalid_concentration")
    evaluate("osmosis.classify",dict(simple_membrane_same_units=True),"missing_input")
    for ph in [None,-1,0,734,735,740,745,746,1400,1401]:
        status="missing_input" if ph is None else "invalid_input" if not 0<=ph<=1400 else band(ph,735,745)
        evaluate("plasma.ph_range",dict(ph_x100=ph),status)
    for total,bp in it.product([None,-1,0,6000,2**63-1],[None,-1,0,5000,10000,10001]):
        status="missing_input" if None in (total,bp) else "invalid_input" if total<0 or not 0<=bp<=10000 else "ok"
        r=evaluate("cells.differential_count",dict(total_cells_per_ul=total,fraction_bp=bp),status)
        if status=="ok": assert (r["numerator"],r["denominator"])==(total*bp,10000)
    for vals in it.product(TRI,repeat=4):
        status="listed_resources_not_met" if False in vals else "missing_input" if None in vals else "listed_resources_met"
        evaluate("rbc.production_resources",dict(zip(["protein","iron","folate","b12"],vals)),status)
    for event,expected in [(None,None),("adhesion",("GP_Ib_IX_V","vWF")),("aggregation",("GP_IIb_IIIa","fibrinogen"))]:
        r=evaluate("platelet.binding",dict(event=event),"ok" if expected else "missing_input")
        if expected: assert (r["receptor"],r["bridge"])==expected
    for factor in [None,-1,*range(15)]:
        status="missing_input" if factor is None else "invalid_factor" if factor not in set(range(1,14))-{6} else "ok"
        r=evaluate("coagulation.vitamin_k",dict(factor=factor),status)
        if status=="ok": assert r["vitamin_k_dependent"]==(factor in [2,7,9,10])
    complexes={
        "intrinsic_tenase":(["IXa","VIIIa","Ca2+","phospholipid"],"X","Xa"),
        "extrinsic_tenase":(["TF","VIIa","Ca2+"],"X","Xa"),
        "prothrombinase":(["Xa","Va","Ca2+","phospholipid"],"II","IIa"),
    }
    for name,spec in complexes.items():
        r=evaluate("coagulation.complex",dict(complex=name),"ok")
        assert (r["components"],r["substrate"],r["product"])==spec
    evaluate("coagulation.complex",{},"missing_input")
    effects={
        "tpa":("activator","plasminogen"),
        "upa":("activator","plasminogen"),
        "plasmin":("degrades","fibrin_and_fibrinogen"),
        "pai1":("inhibitor","tPA_and_uPA"),
        "alpha2_antiplasmin":("inhibitor","plasmin"),
        "tafi":("suppresses","fibrinolysis"),
    }
    for agent,expected in effects.items():
        r=evaluate("fibrinolysis.role",dict(agent=agent),"ok")
        assert (r["role"],r["target"])==expected
    evaluate("fibrinolysis.role",{},"missing_input")
    antigens={"A":(True,False),"B":(False,True),"AB":(True,True),"O":(False,False)}
    groups=[None,*antigens]
    for c,g in it.product(TRI,groups):
        status="outside_model" if c is False else "missing_input" if c is None or g is None else "ok"
        r=evaluate("abo.antigens",dict(ordinary_adult_abo_model=c,group=g),status)
        if status=="ok":
            a,b=antigens[g]
            assert (r["antigen_a"],r["antigen_b"],r["expected_anti_a"],r["expected_anti_b"])==(a,b,not a,not b)
    for c,a,b in it.product(TRI,[None,"A","B","O"],[None,"A","B","O"]):
        status="outside_model" if c is False else "missing_input" if None in (c,a,b) else "ok"
        r=evaluate("abo.genotype",dict(ordinary_h_present_model=c,first_allele=a,second_allele=b),status)
        if status=="ok":
            expected="".join(sorted({a,b}-{"O"})) or "O"
            assert r["phenotype"]==expected
    # Exhaust every Boolean pattern, and every partially unknown pattern
    for vals in it.product(TRI,repeat=5):
        fa,fb,ra,rb,oc=vals
        expected="missing_input" if None in vals else "consistent_pattern" if (not oc and fa!=ra and fb!=rb) else "discrepant_pattern"
        r=evaluate("abo.typing",dict(zip(["forward_a","forward_b","reverse_a","reverse_b","o_cell_control"],vals),ordinary_adult_abo_model=True),expected)
        if expected=="consistent_pattern":
            assert antigens[r["educational_pattern"]]==(fa,fb)
        else: assert "educational_pattern" not in r
    for c in [None,False]:
        evaluate("abo.typing",dict(ordinary_adult_abo_model=c),"missing_input" if c is None else "outside_model")
    for c,d,r in it.product(TRI,groups,groups):
        status="outside_model" if c is False else "missing_input" if None in(c,d,r) else "abo_antigen_conflict" if any(x and not y for x,y in zip(antigens[d],antigens[r])) else "no_abo_antigen_conflict_in_model"
        evaluate("abo.rbc_antigen_conflict",dict(ordinary_adult_abo_model=c,donor=d,recipient=r),status)
    for d in TRI:
        evaluate("rh.d_antigen",dict(d_present=d),"missing_input" if d is None else "d_positive" if d else "d_negative")
    for m in [None,-1,0,1,60000,80000,2**63-1]:
        status="missing_input" if m is None else "invalid_mass" if m<=0 else "ok"
        r=evaluate("volume.estimate",dict(mass_g=m),status)
        if status=="ok": assert (r["lower_ml_numerator"],r["upper_ml_numerator"],r["denominator"])==(70*m,80*m,1000)

def provenance():
    ch=run("chapter","3")
    assert ch["structured_entries"]==77 and ch["executable_rules"]==16
    assert ch["visual_checked_entries"]==44 and ch["pdf_text_aligned_entries"]==33
    a=run("audit","3")
    assert a["pdf_pages"]==[76,101] and a["printed_pages"]==[53,78]
    assert len(a["records"])==336 and len(a["possible_detached_symbol_lines"])==23
    assert sum(bool(x["candidate_pages"]) for x in a["records"])==187
    c=run("corrections","3")
    assert len(c["corrections"])==15
    ids={e["id"] for e in ch["entries"]}
    assert len(ids)==77
    short=run("outline","3")
    assert short["structured_entries"]==77 and short["executable_rules"]==16
    assert {e["id"] for e in short["concepts"]}==ids
    assert all("statement" not in e and "formalization" not in e for e in short["concepts"])
    assert len(json.dumps(short,ensure_ascii=False)) < len(json.dumps(ch,ensure_ascii=False))
    for e in ch["entries"]:
        s=e["source"]
        assert 831<=s["line_start"]<=s["line_end"]<=1166
        assert s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
        assert all(53<=v<=78 and v+23==p for v,p in zip(s["printed_pages"],s["pdf_pages"]))
        assert set(e["prerequisites"])<=ids
        if e.get("executable_rule"):
            assert run("get",e["id"])==e
            assert e["formalization"]["proofs"]
            assert e["status"]=="pdf_visual_checked"
    assert len(run("search","凝血")["results"])>0
    for rule,data in [
        ("composition.hematocrit",{"packed_ul":"100"}),("plasma.ph_range",{"ph_x100":7.4}),
        ("abo.genotype",{"first_allele":"AB"}),("abo.antigens",{"group":"C"}),
        ("abo.typing",{"forward_a":"true"}),("platelet.binding",{"event":"other"}),
        ("volume.estimate",{"mass_kg":60}),("coagulation.complex",{"complex":"unknown"}),
        ("plasma.ph_range",{"ph_x100":2**63}),
    ]:
        r=subprocess.run([str(CLI),"evaluate","blood."+rule,json.dumps(data)],capture_output=True,text=True)
        assert r.returncode != 0,(rule,data)

if __name__=="__main__":
    checks()
    provenance()
    print(f"Chapter 3 Rust-to-Lean rule cases passed: {COUNT}")
    print("Chapter coverage, provenance, correction ledger, rejected invalid inputs, and queries passed")
