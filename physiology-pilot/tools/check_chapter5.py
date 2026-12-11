#!/usr/bin/env python3
"""Respiratory models: Rust/Lean end-to-end, strict schemas, exact arithmetic, provenance."""
import itertools as it
import json
import subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
CLI=ROOT/"engine/target/debug/physio"
TRI=[None,False,True]; BIG=2**63-1; COUNT=0; RULES=set()
def run(*args):return json.loads(subprocess.check_output([str(CLI),*args],text=True))
def ev(rule,data,status="ok",expected=None):
 global COUNT
 r=run("evaluate","respiration."+rule,json.dumps(data))
 assert r["result"]["status"]==status,(rule,data,status,r)
 assert r["implementation"]=="lean" and r["source"]["chapter"]==5
 assert 158<=r["source"]["pdf_page"]<=187 and r["source_review"]=="pdf_visual_checked"
 if expected is not None:assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
 COUNT+=1; RULES.add("respiration."+rule); return r["result"]
def frac(n,d,unit):return dict(numerator=n,denominator=d,unit=unit)
def exercise(rule,fields,values,invalid,compute,invalid_status="invalid_input",guard=False):
 for vals in it.product(*values):
  data=dict(zip(fields.split(),vals))
  if guard:
   c,*vs=vals
   s="outside_model" if c is False else "missing_input" if c is None or None in vs else invalid_status if invalid(*vs) else "ok"
  else:
   vs=vals;s="missing_input" if None in vs else invalid_status if invalid(*vs) else "ok"
  ev(rule,data,s,compute(*vs) if s=="ok" else None)
def lookup(rule,field,values,keys):
 for x in [None,*values]:
  ev(rule,{field:x},"missing_input" if x is None else "ok",None if x is None else dict(zip(keys,values[x])))
def direction(a,b,positive,negative,equal):
 return positive if a>b else negative if a<b else equal
def checks():
 for c,a,b in it.product(TRI,[None,-1000,0,1000],[None,-1000,0,1000]):
  s="outside_model" if c is False else "missing_input" if None in (c,a,b) else direction(a,b,"into_lungs","out_of_lungs","no_net_flow")
  ev("ventilation.pressure_flow",dict(open_passive_airway_model=c,atmospheric_mcmh2o=a,alveolar_mcmh2o=b),s)
 lookup("ventilation.muscle_phase","phase",{"quiet_inspiration":("active","diaphragm_external_intercostals"),"quiet_expiration":("passive","elastic_recoil"),"forced_inspiration":("active","inspiratory_and_accessory_muscles"),"forced_expiration":("active","internal_intercostals_abdominals")},["activity","principal_mechanism"])
 exercise("ventilation.transpulmonary","alveolar_mcmh2o pleural_mcmh2o",[[None,-1000,0,1000,BIG],[None,-5000,0,1000,-BIG]],lambda *_:False,lambda a,b:dict(transpulmonary_mcmh2o=a-b))
 exercise("mechanics.compliance","delta_volume_ml delta_pressure_mcmh2o",[[None,-1,0,500,BIG],[None,-1,0,2500,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(1000*a,b,"mL_per_cmH2O"))
 exercise("mechanics.specific_compliance","compliance_ml_per_cmh2o frc_ml",[[None,-1,0,200,BIG],[None,-1,0,2500,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(a,b,"per_cmH2O"))
 exercise("mechanics.combined_compliance","lung_ml_per_cmh2o chest_ml_per_cmh2o",[[None,-1,0,100,200,BIG]]*2,lambda a,b:a<=0 or b<=0,lambda a,b:frac(a*b,a+b,"mL_per_cmH2O"))
 exercise("mechanics.laplace","single_spherical_interface tension_mn_per_m radius_um",[TRI,[None,-1,0,25,BIG],[None,-1,0,100,200,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(2000*a,b,"Pa"),guard=True)
 exercise("mechanics.airway_resistance","pressure_drop_mcmh2o flow_ml_per_s",[[None,-1,0,1000,BIG],[None,-1,0,500,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(a,b,"cmH2O_s_per_L"))
 exercise("volume.capacities","tv_ml irv_ml erv_ml rv_ml",[[None,-1,0,500],[None,-1,0,2000],[0,1000],[0,1500,BIG]],lambda a,b,c,d:min(a,b,c,d)<0,lambda a,b,c,d:dict(ic_ml=a+b,frc_ml=c+d,vc_ml=a+b+c,tlc_ml=a+b+c+d),"invalid_volume")
 exercise("volume.fev_ratio","fev1_ml fvc_ml",[[None,-1,0,1500,3000,BIG],[None,-1,0,1500,3000,BIG]],lambda a,b:a<0 or b<=0 or a>b,lambda a,b:frac(100*a,b,"percent"),"invalid_volume")
 for c,tv,f,d in it.product(TRI,[None,-1,0,250,500,1000],[None,-1,0,8,16],[None,-1,0,150,500]):
  s="outside_model" if c is False else "missing_input" if None in (c,tv,f,d) else "invalid_input" if min(tv,f,d)<0 else "outside_model" if d>tv else "ok"
  data=dict(conventional_breathing_model=c,tv_ml=tv,frequency_per_min=f,dead_space_ml=d)
  ev("ventilation.minute_alveolar",data,s,dict(minute_ml_per_min=tv*f,alveolar_ml_per_min=(tv-d)*f,dead_space_ml_per_min=d*f) if s=="ok" else None)
 for tv,f,va in [(500,16,5600),(1000,8,6800),(250,32,3200),(500,12,4200)]:
  ev("ventilation.minute_alveolar",dict(conventional_breathing_model=True,tv_ml=tv,frequency_per_min=f,dead_space_ml=150),expected=dict(minute_ml_per_min=tv*f,alveolar_ml_per_min=va))
 exercise("ventilation.reserve","maximum_ml_per_min resting_ml_per_min",[[None,-1,0,6000,150000,BIG],[None,-1,0,6000,150000,BIG]],lambda a,b:a<=0 or b<0 or a<b,lambda a,b:frac(100*(a-b),a,"percent"))
 exercise("exchange.partial_pressure","total_mmhg fraction_bp",[[None,-1,0,760,BIG],[None,-1,0,4,2100,10000,10001]],lambda a,b:a<0 or not 0<=b<=10000,lambda a,b:frac(a*b,10000,"mmHg"))
 for c,a,b in it.product(TRI,[None,-1,0,40,100],[None,-1,0,40,100]):
  s="outside_model" if c is False else "missing_input" if None in (c,a,b) else "invalid_pressure" if min(a,b)<0 else direction(a,b,"source_to_target","target_to_source","no_net_diffusion")
  ev("exchange.diffusion_direction",dict(passive_same_gas_model=c,source_mmhg=a,target_mmhg=b),s)
 fields="before_gradient_mmhg before_area_cm2 before_distance_um after_gradient_mmhg after_area_cm2 after_distance_um".split()
 for c in TRI:
  for vals in [(10,20,2,10,40,2),(10,20,2,5,20,2),(10,20,2,10,20,4),(BIG,BIG,BIG,BIG,BIG,BIG),(10,20,2,0,20,2),(10,20,2,10,0,2),*[tuple(0 if j==i else v for j,v in enumerate((10,20,2,10,20,2))) for i in range(6)],*[tuple(None if j==i else v for j,v in enumerate((10,20,2,10,20,2))) for i in range(6)],*[tuple(-1 if j==i else v for j,v in enumerate((10,20,2,10,20,2))) for i in range(6)]]:
   vals=tuple(vals)
   a,b,d,x,y,z=vals
   s="outside_model" if c is False else "missing_input" if c is None or None in vals else "invalid_input" if a<=0 or b<=0 or d<=0 or x<0 or y<0 or z<=0 else "ok"
   ev("exchange.diffusion_ratio",dict(zip(fields,vals),same_gas_temperature_solubility=c),s,frac(x*y*d,a*b*z,"ratio_after_to_before") if s=="ok" else None)
 exercise("exchange.diffusing_capacity","gas_transfer_ml_per_min mean_alveolar_mmhg mean_capillary_mmhg",[[None,-1,0,200],[None,-1,0,40,100],[None,-1,0,40,100]],lambda g,a,b:min(g,a,b)<0 or a==b,lambda g,a,b:frac(g,abs(a-b),"mL_per_min_per_mmHg"))
 for a,b in it.product([None,-1,0,1,4200,5000,BIG],[None,-1,0,1,5000,BIG]):
  s="missing_input" if None in(a,b) else "invalid_input" if min(a,b)<0 else "undefined_zero_zero" if a==b==0 else "no_perfusion_limit" if b==0 else "no_ventilation_limit" if a==0 else "at_textbook_reference" if 100*a==84*b else "above_textbook_reference" if 100*a>84*b else "below_textbook_reference"
  r=ev("exchange.vq",dict(alveolar_ventilation_ml_per_min=a,perfusion_ml_per_min=b),s,dict(numerator=a,denominator=b) if None not in(a,b) and a>=0 and b>0 else None)
  if b==0:assert "denominator" not in r
 exercise("transport.hb_oxygen","nominal_hb_binding_model hb_mg_per_dl saturation_bp",[TRI,[None,-1,0,7500,15000,BIG],[None,-1,0,7500,9750,10000,10001]],lambda h,s:h<0 or not 0<=s<=10000,lambda h,s:dict(capacity_ml_per_dl_numerator=134*h,capacity_denominator=100000,bound_ml_per_dl_numerator=134*h*s,bound_denominator=1000000000),guard=True)
 exercise("transport.oxygen_saturation","bound_oxygen_ul_per_dl capacity_ul_per_dl",[[None,-1,0,14400,19400,20100,BIG],[None,-1,0,20100,BIG]],lambda a,b:a<0 or b<=0 or a>b,lambda a,b:frac(a*100,b,"percent"))
 def shift(f,c):
  left=(f=="ph" and c=="increase") or (f!="ph" and c=="decrease")
  return dict(shift="left" if left else "right",p50="decrease" if left else "increase",affinity="increase" if left else "decrease")
 exercise("transport.curve_shift","one_factor_ordinary_hb factor change",[TRI,[None,"ph","pco2","temperature","dpg"],[None,"increase","decrease"]],lambda *_:False,shift,guard=True)
 lookup("transport.chloride_shift","location",{"tissues":("out_of_rbc","into_rbc"),"lungs":("into_rbc","out_of_rbc")},["bicarbonate","chloride"])
 lookup("transport.haldane","location",{"tissues":("deoxygenation_promotes_CO2_uptake",),"lungs":("oxygenation_promotes_CO2_release",)},["effect"])
 lookup("regulation.chemoreceptor","stimulus",{"arterial_low_po2":("direct_stimulus","not_direct_stimulus"),"arterial_high_pco2":("stimulated","indirect_via_local_H"),"arterial_high_h":("direct_stimulus","limited_direct_access"),"central_high_h":("not_specified","direct_stimulus")},["peripheral","central"])
 lookup("regulation.stretch_reflex","kind",{"inflation":("inhibits_inspiration",),"deflation":("promotes_inspiration",)},["effect"])
 lookup("regulation.protective_reflex","kind",{"cough":("larynx_trachea_bronchi","vagus"),"sneeze":("nasal_mucosa","trigeminal")},["site","afferent"])
def catalog():
 ch=run("chapter","5");assert (ch["structured_entries"],ch["executable_rules"],ch["visual_checked_entries"],ch["pdf_text_aligned_entries"])==(100,25,50,50)
 a=run("audit","5");assert a["pdf_pages"]==[158,187] and a["printed_pages"]==[135,164]
 assert len(a["records"])==426 and len(a["possible_detached_symbol_lines"])==55 and sum(bool(x["candidate_pages"]) for x in a["records"])==265
 c=run("corrections","5");assert len(c["corrections"])==27 and {x["equation_number"] for x in c["corrections"] if x["kind"]=="missing_formula"}=={f"5-{i}" for i in range(4,17)}
 assert any(x["kind"]=="numerical_example_inconsistency" for x in c["corrections"])
 ids={e["id"] for e in ch["entries"]};assert len(ids)==100
 assert {e["executable_rule"] for e in ch["entries"] if "executable_rule" in e}==RULES
 for e in ch["entries"]:
  s=e["source"];assert 1881<=s["line_start"]<=s["line_end"]<=2306 and s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
  assert all(135<=p<=164 and p+23==q for p,q in zip(s["printed_pages"],s["pdf_pages"]))
  assert set(e["prerequisites"])<=ids
  if e.get("executable_rule"):assert run("get",e["id"])==e and e["status"]=="pdf_visual_checked" and e["formalization"]["proofs"]
 assert {e["id"] for e in run("outline","5")["concepts"]}==ids
 assert run("search","波尔效应")["results"]
 for rule,data in [("ventilation.minute_alveolar",{"tv_ml":"500"}),("volume.capacities",{"tv_ml":500.5}),("ventilation.muscle_phase",{"phase":"other"}),("mechanics.compliance",{"delta_pressure_cmh2o":2}),("exchange.vq",{"perfusion_ml_per_min":BIG+1}),("transport.curve_shift",{"factor":"CO"}),("regulation.chemoreceptor",{"stimulus":"oxygen"}),("transport.hb_oxygen",{"nominal_hb_binding_model":"true"})]:
  assert subprocess.run([str(CLI),"evaluate","respiration."+rule,json.dumps(data)],capture_output=True).returncode!=0,(rule,data)
if __name__=="__main__":
 checks();catalog()
 print(f"Chapter 5 Rust-to-Lean rule cases passed: {COUNT}")
 print("Source, outline, correction ledger, chapter coverage and strict inputs passed")
