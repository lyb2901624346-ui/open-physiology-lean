#!/usr/bin/env python3
"""Chapter 7: Rust strict schemas, Lean execution, exact quantities and source provenance."""
import itertools as it
import json
import subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
CLI=ROOT/"engine/target/debug/physio"
TRI=[None,False,True]
BIG=2**63-1
COUNT=0
RULES=set()
def run(*args):return json.loads(subprocess.check_output([str(CLI),*args],text=True))
def ev(rule,data,status="ok",expected=None):
    global COUNT
    r=run("evaluate","metabolism."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==7
    assert 219<=r["source"]["pdf_page"]<=235 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("metabolism."+rule)
def reject(rule,data):
    p=subprocess.run([str(CLI),"evaluate","metabolism."+rule,json.dumps(data)],capture_output=True)
    assert p.returncode!=0,(rule,data,p.stdout)
def frac(n,d,u):return dict(numerator=n,denominator=d,unit=u)
def exercise(rule,fields,values,invalid,compute,guard=True):
    for vals in it.product(*values):
        data=dict(zip(fields.split(),vals))
        if guard:
            c,*args=vals
            status="outside_model" if c is False else "missing_input" if c is None or None in args else "invalid_input" if invalid(*args) else "ok"
        else:
            args=vals
            status="missing_input" if None in args else "invalid_input" if invalid(*args) else "ok"
        ev(rule,data,status,compute(*args) if status=="ok" else None)

LOOKUPS=json.loads('''
{
  "energy.atp_source": {
    "field": "process",
    "keys": [
      "mechanism",
      "result"
    ],
    "values": {
      "substrate_level": [
        "direct_phosphate_transfer",
        "ATP_generation"
      ],
      "oxidative": [
        "respiratory_chain_proton_gradient",
        "ATP_generation"
      ],
      "phosphocreatine": [
        "creatine_kinase_phosphate_transfer_to_ADP",
        "rapid_ATP_buffer"
      ],
      "atp_hydrolysis": [
        "ATP_to_ADP_and_phosphate",
        "energy_delivery"
      ]
    }
  },
  "energy.fuel_pathway": {
    "field": "fuel",
    "keys": [
      "principal_pathway",
      "intermediate_or_product"
    ],
    "values": {
      "glucose_aerobic": [
        "aerobic_oxidation",
        "CO2_water"
      ],
      "glucose_anaerobic": [
        "glycolysis",
        "lactate"
      ],
      "fatty_acid": [
        "beta_oxidation",
        "acetyl_CoA"
      ],
      "amino_acid": [
        "deamination_and_carbon_skeleton_metabolism",
        "keto_acids"
      ]
    }
  },
  "calorimetry.substrate_profile": {
    "field": "substrate",
    "keys": [
      "physical_heat_kj_per_g",
      "biological_heat_kj_per_g",
      "oxygen_l_per_g",
      "co2_l_per_g",
      "rq",
      "oxygen_heat_kj_per_l"
    ],
    "values": {
      "carbohydrate": [
        "17.2",
        "17.2",
        "0.83",
        "0.83",
        "1.00",
        "21.1"
      ],
      "fat": [
        "39.8",
        "39.8",
        "2.03",
        "1.43",
        "0.70",
        "19.6"
      ],
      "protein": [
        "23.4",
        "18.0",
        "0.95",
        "0.76",
        "0.80",
        "18.9"
      ]
    }
  },
  "calorimetry.measurement": {
    "field": "method",
    "keys": [
      "observable",
      "principle"
    ],
    "values": {
      "direct": [
        "released_heat",
        "insulated_calorimeter_at_steady_state"
      ],
      "indirect": [
        "net_O2_consumption_and_CO2_production",
        "oxidation_stoichiometry"
      ],
      "open_circuit": [
        "inspired_expired_gas_exchange",
        "flow_and_gas_composition"
      ],
      "closed_circuit": [
        "gas_volume_fall_and_CO2_capture",
        "oxygen_consumption"
      ],
      "doubly_labeled_water": [
        "differential_stable_isotope_elimination",
        "CO2_production_estimate"
      ]
    }
  },
  "regulation.metabolic_factors": {
    "field": "factor",
    "keys": [
      "direction",
      "principal_mechanism"
    ],
    "values": {
      "muscle_activity": [
        "increase",
        "ATP_turnover"
      ],
      "cold_below_thermoneutral": [
        "increase",
        "muscle_tone_shivering_metabolic_heat"
      ],
      "heat_above_thermoneutral": [
        "increase_possible",
        "heat_dissipation_and_metabolic_activity"
      ],
      "emotional_stress": [
        "increase",
        "sympathetic_activation_muscle_tone"
      ],
      "postprandial": [
        "increase",
        "digestion_absorption_processing"
      ]
    }
  },
  "regulation.feeding_signals": {
    "field": "signal",
    "keys": [
      "source",
      "physiological_direction",
      "time_scale"
    ],
    "values": {
      "gastric_distension": [
        "stomach_duodenum_vagal_afferents",
        "satiety",
        "meal_related"
      ],
      "cck": [
        "upper_small_intestine",
        "satiety",
        "meal_related"
      ],
      "ghrelin": [
        "stomach",
        "feeding_signal",
        "meal_related"
      ],
      "leptin": [
        "white_adipose",
        "long_term_energy_store_feedback",
        "long_term"
      ],
      "npy": [
        "hypothalamus",
        "feeding_signal",
        "neural"
      ],
      "orexin": [
        "hypothalamus",
        "feeding_signal",
        "neural"
      ],
      "msh": [
        "hypothalamus",
        "satiety_signal",
        "neural"
      ]
    }
  },
  "temperature.site_reference": {
    "field": "site",
    "keys": [
      "lower_degc",
      "upper_degc"
    ],
    "values": {
      "rectal": [
        "36.5",
        "37.7"
      ],
      "oral": [
        "36.3",
        "37.2"
      ],
      "axillary": [
        "36.0",
        "37.0"
      ]
    }
  },
  "heat.organ_profile": {
    "field": "organ",
    "keys": [
      "body_mass_percent",
      "rest_heat_percent",
      "active_heat_percent"
    ],
    "values": {
      "brain": [
        "2.5",
        "16",
        "3"
      ],
      "viscera": [
        "34",
        "56",
        "22"
      ],
      "skeletal_muscle": [
        "40",
        "18",
        "73"
      ],
      "other": [
        "23.5",
        "10",
        "2"
      ]
    }
  },
  "heat.thermogenesis": {
    "field": "kind",
    "keys": [
      "principal_effector",
      "mechanism"
    ],
    "values": {
      "shivering": [
        "skeletal_muscle",
        "involuntary_contractions_heat"
      ],
      "nonshivering": [
        "brown_adipose_and_other_metabolic_tissues",
        "metabolic_heat"
      ],
      "brown_adipose": [
        "mitochondrial_UCP",
        "proton_gradient_dissipation_as_heat"
      ]
    }
  },
  "heat.transfer_modes": {
    "field": "mode",
    "keys": [
      "mechanism",
      "key_factor"
    ],
    "values": {
      "radiation": [
        "thermal_radiation",
        "radiant_temperature_difference"
      ],
      "conduction": [
        "direct_contact",
        "contact_temperature_difference"
      ],
      "convection": [
        "moving_fluid",
        "fluid_temperature_difference_and_flow"
      ],
      "evaporation": [
        "water_vaporization",
        "actual_water_evaporated"
      ]
    }
  },
  "heat.sweating": {
    "field": "kind",
    "keys": [
      "trigger",
      "principal_distribution"
    ],
    "values": {
      "thermal": [
        "warm_stimulus",
        "widespread_eccrine"
      ],
      "mental": [
        "emotional_stimulus",
        "palms_soles_forehead"
      ],
      "gustatory": [
        "oral_sensory_stimulus",
        "head_face_neck"
      ],
      "insensible": [
        "passive_water_vaporization",
        "skin_and_respiratory_mucosa"
      ]
    }
  },
  "heat.sweat_duct": {
    "field": "stage",
    "keys": [
      "tonicity",
      "dominant_process"
    ],
    "values": {
      "primary": [
        "approximately_isotonic",
        "secretory_coil_fluid"
      ],
      "final": [
        "hypotonic",
        "duct_NaCl_reabsorption"
      ]
    }
  },
  "heat.skin_flow": {
    "field": "environment",
    "keys": [
      "skin_vascular_tone",
      "skin_blood_flow",
      "tendency"
    ],
    "values": {
      "warm": [
        "decreased",
        "increased",
        "facilitate_heat_transfer_to_surface"
      ],
      "cold": [
        "increased",
        "decreased",
        "conserve_core_heat"
      ]
    }
  },
  "control.central_sensor": {
    "field": "sensor",
    "keys": [
      "firing_with_local_warming",
      "firing_with_local_cooling"
    ],
    "values": {
      "warm_sensitive": [
        "increase",
        "decrease"
      ],
      "cold_sensitive": [
        "decrease",
        "increase"
      ]
    }
  },
  "control.temperature_elevation": {
    "field": "mechanism",
    "keys": [
      "setpoint",
      "change_type"
    ],
    "values": {
      "pyrogenic_reset": [
        "upward",
        "regulated_elevation"
      ],
      "heat_dissipation_failure": [
        "not_raised_by_that_mechanism",
        "unregulated_elevation"
      ]
    }
  },
  "control.acclimatization": {
    "field": "kind",
    "keys": [
      "representative_changes"
    ],
    "values": {
      "heat": [
        "sweat_threshold_lower_earlier_sweating_lower_sweat_salt"
      ],
      "cold": [
        "nonshivering_heat_and_insulation_adaptation"
      ]
    }
  }
}
''')

def checks():
    for rule,spec in LOOKUPS.items():
        f=spec["field"]
        for val,out in spec["values"].items():
            ev(rule,{f:val},expected=dict(zip(spec["keys"],out)))
        ev(rule,{f:None},"missing_input")
        ev(rule,{},"missing_input")
        reject(rule,{f:"unknown"})
        reject(rule,{f:2})
        reject(rule,{f:next(iter(spec["values"])),"unknown":1})
    ns=[None,-1,0,1,10,BIG]
    exercise("energy.glucose_atp","ideal_textbook_model glucose_mol oxygen_mode",[TRI,ns,[None,"aerobic","anaerobic"]],lambda n,m:n<0,lambda n,m:dict(minimum_atp_mol=n*(30 if m=="aerobic" else 2),maximum_atp_mol=n*(32 if m=="aerobic" else 2)))
    exercise("calorimetry.glucose_oxidation","complete_oxidation glucose_mol",[TRI,ns],lambda n:n<0,lambda n:dict(oxygen_consumed_mol=6*n,co2_produced_mol=6*n,water_produced_mol=6*n))
    exercise("calorimetry.energy_conservation","complete_energy_accounting heat_j external_work_j",[TRI,ns,ns],lambda a,b:min(a,b)<0,lambda a,b:dict(released_j=a+b))
    exercise("calorimetry.rq","same_interval_gas_basis co2_produced_ml o2_consumed_ml",[TRI,[None,-1,0,70,100,120,BIG],[None,-1,0,100,BIG]],lambda a,b:a<0 or b<=0,lambda a,b:frac(a,b,"dimensionless"))
    # Values from Table 7-2, printed 199; independent fixed expected table.
    v=[1962,1964,1969,1974,1979,1984,1989,1995,1999,2005,2010,2015,2020,2026,2031,2036,2041,2046,2051,2056,2061,2067,2071,2077,2082,2087,2093,2098,2103,2108,2113]
    for r in [None,-1,0,69,*range(70,101),101,BIG]:
        status="missing_input" if r is None else "ok" if 70<=r<=100 else "outside_model"
        ev("calorimetry.nprq_reference",{"nprq_hundredths":r},status,dict(oxygen_heat_centi_kj_per_l=v[r-70]) if status=="ok" else None)
    for c,o,r in it.product(TRI,[None,-1,0,500,BIG],[None,69,70,82,100,101,BIG]):
        status="outside_model" if c is False else "missing_input" if None in (c,o,r) else "invalid_input" if o<0 else "outside_model" if r<70 or r>100 else "ok"
        ev("calorimetry.oxygen_heat",dict(steady_nonprotein_model=c,oxygen_consumed_ml=o,nprq_hundredths=r),status,frac(o*v[r-70],100,"J") if status=="ok" else None)
    exercise("calorimetry.protein_nitrogen","urinary_nitrogen_model urinary_nitrogen_mg",[TRI,[None,-1,0,1,160,BIG]],lambda n:n<0,lambda n:frac(25*n,4,"mg"))
    exercise("basal.surface_area","stevenson_model height_cm mass_kg",[TRI,[None,-1,0,1,170,BIG],[None,-1,0,1,60,BIG]],lambda h,m:min(h,m)<=0 or 61*h+128*m-1529<=0,lambda h,m:dict(area_1e4_m2=61*h+128*m-1529))
    exercise("basal.normalized_rate","basal_nprq_082_model oxygen_ml_per_hour area_1e4_m2",[TRI,[None,-1,0,14000,BIG],[None,-1,0,16000,BIG]],lambda o,a:o<0 or a<=0,lambda o,a:frac(202*o,a,"kJ_per_m2_hour"))
    exercise("basal.relative_rate","comparable_reference measured_rate_tenths reference_rate_tenths",[TRI,[None,-1,0,1400,1578,1800,BIG],[None,-1,0,1578,BIG]],lambda m,r:m<0 or r<=0,lambda m,r:frac(100*(m-r),r,"percent"))
    for c,s,o in it.product(TRI,[None,-BIG,0,34000,35000,BIG],[None,-BIG,0,34000,35000,BIG]):
        status="outside_model" if c is False else "missing_input" if None in (c,s,o) else "outward" if s>o else "inward" if s<o else "zero_gradient"
        ev("heat.dry_direction",dict(passive_exchange_model=c,skin_millidegc=s,counterpart_millidegc=o),status)
    exercise("heat.evaporation","textbook_latent_heat_model evaporated_water_g",[TRI,ns],lambda n:n<0,lambda n:dict(heat_removed_j=2430*n))
    exercise("heat.storage","complete_heat_accounting generated_heat_j net_loss_j",[TRI,ns,[None,-BIG,-1,0,10,BIG]],lambda g,l:g<0,lambda g,l:dict(net_stored_j=g-l,direction="gain" if g>l else "loss" if g<l else "balance"))
    def response(t,s):
        if t<s:return dict(heat_production="increase",heat_loss="decrease",response="heat_conservation_and_production")
        if t>s:return dict(heat_production="decrease",heat_loss="increase",response="heat_dissipation")
        return dict(heat_production="balanced",heat_loss="balanced",response="no_error")
    exercise("control.setpoint","intact_setpoint_model core_millidegc setpoint_millidegc",[TRI,[None,-BIG,37000,39000,BIG],[None,-BIG,37000,39000,BIG]],lambda *_:False,response)
    # Explicit medical physiology examples, no individualized care.
    ev("control.setpoint",dict(intact_setpoint_model=True,core_millidegc=38000,setpoint_millidegc=39000),expected=response(38000,39000))
    ev("control.setpoint",dict(intact_setpoint_model=True,core_millidegc=38000,setpoint_millidegc=37000),expected=response(38000,37000))
    for r,d in [
        ("energy.glucose_atp",{"oxygen_mode":"mixed"}),
        ("calorimetry.rq",{"co2_produced_ml":"80"}),
        ("calorimetry.nprq_reference",{"nprq_hundredths":82.5}),
        ("calorimetry.oxygen_heat",{"oxygen_consumed_ml":BIG+1}),
        ("basal.normalized_rate",{"basal_nprq_082_model":"true"}),
        ("heat.evaporation",{"evaporated_water_kg":1}),
        ("control.setpoint",{"setpoint_millidegc":True})]:reject(r,d)
def catalog():
    ch=run("chapter","7")
    assert (ch["structured_entries"],ch["executable_rules"],ch["visual_checked_entries"],ch["pdf_text_aligned_entries"])==(104,30,87,17)
    a=run("audit","7");assert a["pdf_pages"]==[219,235] and a["printed_pages"]==[196,212]
    assert len(a["records"])==201 and len(a["possible_detached_symbol_lines"])==3 and sum(bool(x["candidate_pages"]) for x in a["records"])==122
    c=run("corrections","7");assert len(c["corrections"])==16
    assert {x["equation_number"] for x in c["corrections"] if x["kind"]=="missing_formula"}=={"7-1","7-2","7-4"}
    assert len([x for x in c["corrections"] if x["kind"]=="source_numeric_discrepancy"])==2
    es=ch["entries"];ids={e["id"] for e in es}
    assert len(ids)==104 and {e["executable_rule"] for e in es if "executable_rule" in e}==RULES
    assert {e["id"] for e in run("outline","7")["concepts"]}==ids
    assert len({e["source"]["section"] for e in es})==2
    assert run("search","调定点")["results"]
    for e in es:
        s=e["source"]
        assert 2756<=s["line_start"]<=s["line_end"]<=2956 and s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
        assert all(196<=p<=212 and p+23==q for p,q in zip(s["printed_pages"],s["pdf_pages"]))
        assert set(e["prerequisites"])<=ids
        if "executable_rule" in e:
            assert run("get",e["id"])==e and e["status"]=="pdf_visual_checked" and e["formalization"]["proofs"]
if __name__=="__main__":
    checks();catalog()
    print(f"Chapter 7 Rust-to-Lean rule cases passed: {COUNT}")
    print("Chapter coverage, provenance, correction ledger, exact arithmetic, strict inputs passed")
