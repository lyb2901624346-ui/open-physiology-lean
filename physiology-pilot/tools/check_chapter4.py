#!/usr/bin/env python3
"""Rust-to-Lean circulation models: exact arithmetic, exhaustive small finite states, and source provenance."""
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
 r=run("evaluate","circulation."+rule,json.dumps(data))
 assert r["result"]["status"]==status,(rule,data,status,r)
 assert r["implementation"]=="lean" and r["source"]["chapter"]==4
 assert 102<=r["source"]["pdf_page"]<=157 and r["source_review"]=="pdf_visual_checked"
 if expected is not None:assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
 COUNT+=1;RULES.add("circulation."+rule);return r["result"]
def frac(n,d,unit):return dict(numerator=n,denominator=d,unit=unit)
def exercise(rule,fields,values,invalid,compute,invalid_status="invalid_input",guard=False):
 for vals in it.product(*values):
  data=dict(zip(fields.split(),vals))
  if guard:
   confirmed,*vs=vals
   s="outside_model" if confirmed is False else "missing_input" if confirmed is None or None in vs else invalid_status if invalid(*vs) else "ok"
  else:
   vs=vals;s="missing_input" if None in vs else invalid_status if invalid(*vs) else "ok"
  ev(rule,data,s,compute(*vs) if s=="ok" else None)
def mapping(rule,key,mapping,field):
 for value,output in [(None,None),*mapping.items()]:
  ev(rule,{key:value},"missing_input" if value is None else "ok",None if value is None else {field:output})
def checks():
 exercise("pump.cycle_duration","heart_rate_bpm",[[None,-1,0,1,60,75,100,BIG]],lambda h:h<=0,lambda h:frac(60000,h,"ms"),"invalid_rate")
 phase={"isovolumic_contraction":(False,False,"unchanged","none"),"rapid_ejection":(False,True,"decreasing","ventricle_to_artery"),"reduced_ejection":(False,True,"decreasing","ventricle_to_artery"),"isovolumic_relaxation":(False,False,"unchanged","none"),"rapid_filling":(True,False,"increasing","atrium_to_ventricle"),"reduced_filling":(True,False,"increasing","atrium_to_ventricle"),"atrial_systole":(True,False,"increasing","atrium_to_ventricle")}
 for p in [None,*phase]:
  ev("pump.phase",dict(phase=p),"missing_input" if p is None else "ok",dict(zip(["av_open","semilunar_open","volume_trend","flow"],phase[p])) if p else None)
 exercise("pump.stroke_metrics","edv_ml esv_ml",[[None,-1,0,1,55,125,BIG]]*2,lambda a,b:a<=0 or b<0 or a<b,lambda a,b:dict(stroke_volume_ml=a-b,ef_percent_numerator=100*(a-b),ef_percent_denominator=a),"invalid_volume")
 exercise("pump.cardiac_output","stroke_volume_ml heart_rate_bpm",[[None,-1,0,70,BIG],[None,-1,0,75,BIG]],lambda a,b:min(a,b)<0,lambda a,b:dict(output_ml_per_min=a*b))
 exercise("pump.cardiac_index","output_ml_per_min body_surface_cm2",[[None,-1,0,5250,BIG],[None,-1,0,17500,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(10*a,b,"L_per_min_per_m2"))
 exercise("pump.reserve","rest_output_ml_per_min max_output_ml_per_min",[[None,-1,0,5000,25000,BIG]]*2,lambda a,b:a<0 or b<a,lambda a,b:dict(reserve_ml_per_min=b-a))
 opp={"increase":"decrease","decrease":"increase"}
 exercise("pump.load_effect","controlled_ascending_model factor change",[TRI,[None,"preload","afterload","contractility"],[None,*opp]],lambda *_:False,lambda f,ch:dict(stroke_volume_tendency=opp[ch] if f=="afterload" else ch),guard=True)
 exercise("pump.work","pressure_work_only stroke_volume_ml mean_arterial_mmhg mean_atrial_mmhg heart_rate_bpm",[TRI,[None,-1,0,70],[None,0,92],[0,6],[0,75]],lambda sv,pa,pv,hr:sv<0 or pa<pv or hr<0,lambda sv,pa,pv,hr:dict(stroke_pressure_work_uj_numerator=133322*sv*(pa-pv),minute_pressure_work_uj_numerator=133322*sv*(pa-pv)*hr,denominator=1000),guard=True)
 sounds={"s1":("av_valve_closure","onset_ventricular_systole"),"s2":("semilunar_valve_closure","onset_ventricular_diastole"),"s3":("rapid_filling_vibration","end_rapid_filling"),"s4":("atrial_contraction_vibration","late_diastole")}
 for s in [None,*sounds]:ev("pump.heart_sound",dict(sound=s),"missing_input" if not s else "ok",dict(zip(["event","timing"],sounds[s])) if s else None)
 ap={"ventricular":["fast_Na_in","transient_K_out","Ca_in_balanced_by_K_out","K_out","stable_rest_IK1_and_ion_homeostasis"],"sinoatrial":["L_type_Ca_in","no_distinct_phase","no_distinct_phase","K_out","declining_K_out_If_Ca_in"],"purkinje":["fast_Na_in","transient_K_out","Ca_in_balanced_by_K_out","K_out","spontaneous_depolarization_If_and_K_current"]}
 exercise("electric.phase_current","cell phase",[[None,*ap],[None,0,1,2,3,4]],lambda *_:False,lambda c,p:dict(dominant_mechanism=ap[c][p]))
 exercise("electric.phase4_ramp","linear_ramp_model maximum_diastolic_mv threshold_mv depolarization_mv_per_s",[TRI,[None,-90,-60,0],[None,-60,-40,0],[None,-1,0,20,100]],lambda m,t,s:t<=m or s<=0,lambda m,t,s:frac(1000*(t-m),s,"ms"),guard=True)
 exercise("electric.conduction_path","normal_conduction_model",[TRI],lambda:False,lambda:dict(path=["sa_node","atria","av_junction","his_bundle","bundle_branches","purkinje","ventricular_muscle"]),guard=True)
 mapping("electric.refractory","phase",{"effective":"no_propagated_response","relative":"higher_threshold","supernormal":"lower_threshold","recovered":"baseline_threshold"},"excitation")
 mapping("electric.ecg","component",{"p":"atrial_depolarization","qrs":"ventricular_depolarization","t":"ventricular_repolarization","u":"mechanism_uncertain","pr_interval":"atrial_onset_to_ventricular_onset","pr_segment":"post_atrial_to_ventricular_onset","qt":"ventricular_depolarization_to_repolarization_end","st":"ventricles_depolarized_plateau"},"meaning")
 mapping("vascular.function","kind",{"elastic":"store_elastic_energy_and_smooth_pulsatility","distribution":"distribute_blood_to_organs","pre_resistance":"major_adjustable_flow_resistance","sphincter":"regulate_entry_to_true_capillaries","exchange":"blood_tissue_exchange","post_resistance":"regulate_capillary_pressure","capacitance":"blood_reservoir_and_return","shunt":"bypass_exchange_bed"},"function")
 exercise("flow.velocity","flow_ul_per_s total_area_mm2",[[None,-1,0,1000,BIG],[None,-1,0,1,5,BIG]],lambda q,a:q<0 or a<=0,lambda q,a:frac(q,a,"mm_per_s"))
 exercise("flow.resistance","linear_pressure_flow_model upstream_mmhg downstream_mmhg resistance_mmhg_min_per_l",[TRI,[None,-10,0,90],[None,-10,0,90],[None,-1,0,1,20]],lambda a,b,r:r<=0,lambda a,b,r:frac(a-b,r,"L_per_min"),"invalid_resistance",True)
 exercise("flow.radius_ratio","rigid_laminar_same_other_factors before_radius_um after_radius_um",[TRI,[None,-1,0,1,10,20,BIG],[None,-1,0,1,10,20,BIG]],lambda a,b:min(a,b)<=0,lambda a,b:frac(b**4,a**4,"ratio_after_to_before"),"invalid_radius",True)
 exercise("flow.reynolds","pipe_model density_kg_per_m3 mean_speed_mm_per_s diameter_mm viscosity_micro_pa_s",[TRI,[None,0,1000],[0,1000],[1,10],[0,3500]],lambda r,v,d,e:r<=0 or v<0 or d<=0 or e<=0,lambda r,v,d,e:frac(r*v*d,e,"dimensionless"),guard=True)
 ev("flow.reynolds",dict(pipe_model=True,density_kg_per_m3=BIG,mean_speed_mm_per_s=BIG,diameter_mm=BIG,viscosity_micro_pa_s=1),expected=frac(BIG**3,1,"dimensionless"))
 exercise("pressure.metrics","systolic_mmhg diastolic_mmhg",[[None,-1,0,60,120,BIG],[None,-1,0,60,80,BIG]],lambda s,d:d<0 or s<d,lambda s,d:dict(pulse_pressure_mmhg=s-d,map_approx_mmhg_numerator=s+2*d,map_approx_denominator=3))
 def efp(a,b,x,y):
  p=a+y-b-x;return dict(efp_mmhg=p,direction="outward_filtration" if p>0 else "inward_in_classical_model" if p<0 else "balanced")
 exercise("microcirculation.filtration","classical_four_pressure_model capillary_mmhg interstitial_mmhg plasma_oncotic_mmhg interstitial_oncotic_mmhg",[TRI,[None,0,30],[None,-2,0,5],[-1,0,25],[0,5]],lambda a,b,x,y:x<0 or y<0,efp,guard=True)
 exercise("regulation.baroreflex","intact_acute_reflex_model pressure_change",[TRI,[None,*opp]],lambda *_:False,lambda d:dict(afferent_firing=d,vagal=d,sympathetic=opp[d],heart_rate=opp[d],peripheral_resistance=opp[d],pressure_correction=opp[d]),guard=True)
 mapping("regulation.receptor","receptor",{"cardiac_beta1":"increase_rate_conduction_contractility","cardiac_m":"decrease_rate_av_conduction_atrial_contractility","vascular_alpha1":"vasoconstriction","vascular_beta2":"vasodilation","vascular_v1":"vasoconstriction","renal_v2":"increase_water_reabsorption"},"effect")
 ras={"renin":("angiotensinogen","AngI"),"ace":("AngI","AngII")}
 for e in [None,*ras]:ev("regulation.ras_step",dict(enzyme=e),"missing_input" if e is None else "ok",dict(zip(["substrate","product"],ras[e])) if e else None)
 exercise("organ.local_hypoxia","local_response_model bed",[TRI,[None,"systemic_local","pulmonary_local"]],lambda *_:False,lambda b:dict(response="vasodilation_tendency" if b=="systemic_local" else "vasoconstriction_tendency"),guard=True)
 exercise("organ.cerebral_perfusion","map_mmhg icp_mmhg",[[None,-1,0,90,BIG],[None,-1,0,10,100,BIG]],lambda m,i:m<0,lambda m,i:dict(perfusion_pressure_mmhg=m-i))
 mapping("organ.coronary_phase","ventricle",{"left":"predominantly_diastolic","right":"less_systolic_diastolic_difference"},"perfusion_pattern")
def catalog():
 ch=run("chapter","4");assert (ch["structured_entries"],ch["executable_rules"],ch["visual_checked_entries"],ch["pdf_text_aligned_entries"])==(136,27,49,87)
 a=run("audit","4");assert a["pdf_pages"]==[102,157] and a["printed_pages"]==[79,134]
 assert len(a["records"])==714 and len(a["possible_detached_symbol_lines"])==96 and sum(bool(x["candidate_pages"]) for x in a["records"])==478
 c=run("corrections","4");assert len(c["corrections"])==20 and {x["equation_number"] for x in c["corrections"] if x["kind"]=="missing_formula"}=={"4-1","4-2","4-3","4-4","4-5"}
 ids={e["id"] for e in ch["entries"]};assert len(ids)==136
 assert {e["executable_rule"] for e in ch["entries"] if "executable_rule" in e}==RULES
 for e in ch["entries"]:
  s=e["source"];assert 1167<=s["line_start"]<=s["line_end"]<=1880 and s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
  assert all(79<=p<=134 and p+23==q for p,q in zip(s["printed_pages"],s["pdf_pages"]))
  assert set(e["prerequisites"])<=ids
  if e.get("executable_rule"):
   assert run("get",e["id"])==e and e["status"]=="pdf_visual_checked" and e["formalization"]["proofs"]
 assert {e["id"] for e in run("outline","4")["concepts"]}==ids
 assert run("search","泊肃叶")["results"]
 for rule,data in [("pump.cycle_duration",{"heart_rate_bpm":"75"}),("pump.stroke_metrics",{"edv_ml":125.5}),("pump.phase",{"phase":"unknown"}),("pump.cardiac_index",{"body_surface_m2":1.75}),("flow.radius_ratio",{"rigid_laminar_same_other_factors":"true"}),("flow.reynolds",{"density_kg_per_m3":BIG+1}),("electric.phase_current",{"cell":"ventricular","phase":5}),("electric.phase_current",{"cell":"other","phase":0}),("regulation.receptor",{"receptor":"none"}),("organ.coronary_phase",{"ventricle":"unknown"})]:
  assert subprocess.run([str(CLI),"evaluate","circulation."+rule,json.dumps(data)],capture_output=True).returncode != 0,(rule,data)
if __name__=="__main__":
 checks();catalog()
 print(f"Chapter 4 Rust-to-Lean rule cases passed: {COUNT}")
 print("Coverage, provenance, correction ledger, outline and strict inputs passed")
