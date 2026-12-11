#!/usr/bin/env python3
"""Chapter 13: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
import itertools as it
import json
import subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
CLI=ROOT/"engine/target/debug/physio"
TRI=[None,False,True]
BIG=2**63-1
COUNT=0
REJECTED=0
RULES=set()
def run(*args):return json.loads(subprocess.check_output([str(CLI),*args],text=True))
def ev(rule,data,status="ok",expected=None):
    global COUNT
    r=run("evaluate","lifespan."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==13
    assert 423<=r["source"]["pdf_page"]<=432 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("lifespan."+rule)
def reject(rule,data):
    global REJECTED
    REJECTED+=1
    p=subprocess.run([str(CLI),"evaluate","lifespan."+rule,json.dumps(data)],capture_output=True)
    assert p.returncode!=0,(rule,data,p.stdout)
def frac(n,d,u="mL_per_min"):return dict(numerator=n,denominator=d,unit=u)
def exercise(rule,fields,values,invalid,compute):
    for vals in it.product(*values):
        data=dict(zip(fields.split(),vals))
        c,*args=vals
        status="outside_model" if c is False else "missing_input" if c is None or None in args else "invalid_input" if invalid(*args) else "ok"
        ev(rule,data,status,compute(*args) if status=="ok" else None)

LOOKUPS=json.loads('''
{
  "growth.definition": {
    "field": "concept",
    "keys": [
      "emphasis"
    ],
    "values": {
      "growth": [
        "quantitative_structural_change"
      ],
      "development": [
        "functional_and_structural_maturation"
      ]
    }
  },
  "growth.trajectory": {
    "field": "phase",
    "keys": [
      "relative_pattern"
    ],
    "values": {
      "early_life": [
        "first_spurt"
      ],
      "intervening_childhood": [
        "relatively_steady"
      ],
      "puberty": [
        "second_spurt"
      ],
      "post_fusion": [
        "longitudinal_growth_ceases"
      ]
    }
  },
  "growth.epiphyseal_state": {
    "field": "state",
    "keys": [
      "longitudinal_growth"
    ],
    "values": {
      "open": [
        "possible_if_other_requirements_met"
      ],
      "fused": [
        "ordinary_growth_plate_extension_unavailable"
      ]
    }
  },
  "growth.system_pattern": {
    "field": "system",
    "keys": [
      "relative_pattern"
    ],
    "values": {
      "neural": [
        "early_rapid_growth"
      ],
      "lymphoid": [
        "overshoot_then_decline"
      ],
      "reproductive": [
        "later_acceleration"
      ],
      "general": [
        "general_body_growth_curve"
      ]
    }
  },
  "growth.catchup": {
    "field": "context",
    "keys": [
      "interpretation"
    ],
    "values": {
      "constraint_persists": [
        "recovery_not_established"
      ],
      "prior_constraint_resolved": [
        "catchup_possible_not_guaranteed"
      ],
      "no_prior_constraint": [
        "catchup_label_not_established"
      ]
    }
  },
  "growth.motor_kind": {
    "field": "movement",
    "keys": [
      "category"
    ],
    "values": {
      "postural_control": [
        "gross_motor"
      ],
      "locomotion": [
        "gross_motor"
      ],
      "small_grasp_operation": [
        "fine_motor"
      ]
    }
  },
  "growth.motor_sequence": {
    "field": "pattern",
    "keys": [
      "sequence"
    ],
    "values": {
      "cephalocaudal": [
        "head_toward_lower_body"
      ],
      "proximodistal": [
        "proximal_toward_distal"
      ],
      "gross_to_fine": [
        "gross_toward_fine"
      ],
      "opposite_action_example": [
        "forward_then_reverse"
      ]
    }
  },
  "growth.language_stage": {
    "field": "example",
    "keys": [
      "stage"
    ],
    "values": {
      "nonmeaningful_babbling": [
        "preparatory"
      ],
      "meaningful_words": [
        "language_development"
      ],
      "expanding_expression": [
        "language_development"
      ]
    }
  },
  "growth.endocrine_phase": {
    "field": "phase",
    "keys": [
      "representative_regulation"
    ],
    "values": {
      "prenatal": [
        "placental_factors_local_igf_insulin"
      ],
      "postnatal": [
        "gh_igf_axis"
      ],
      "puberty": [
        "gh_igf_and_sex_steroids"
      ]
    }
  },
  "growth.hormone_role": {
    "field": "hormone",
    "keys": [
      "principal_role"
    ],
    "values": {
      "gh_igf": [
        "growth_signaling"
      ],
      "thyroid_hormone": [
        "neural_development_and_growth_support"
      ],
      "sex_steroids": [
        "pubertal_growth_and_epiphyseal_maturation"
      ],
      "insulin": [
        "anabolic_and_prenatal_growth_support"
      ],
      "glucocorticoid_excess": [
        "growth_inhibition"
      ]
    }
  },
  "growth.th_gh_cooperation": {
    "field": "target",
    "keys": [
      "role"
    ],
    "values": {
      "pituitary": [
        "supports_gh_synthesis"
      ],
      "growth_response": [
        "supports_gh_effect"
      ],
      "igf_response": [
        "supports_igf_responsiveness"
      ],
      "early_brain": [
        "supports_neural_development"
      ]
    }
  },
  "growth.sex_steroid_effect": {
    "field": "context",
    "keys": [
      "role"
    ],
    "values": {
      "pubertal_growth": [
        "supports_growth_spurt"
      ],
      "estrogen_signaling": [
        "promotes_epiphyseal_maturation"
      ],
      "aromatase": [
        "androgen_to_estrogen_conversion"
      ]
    }
  },
  "growth.gc_target": {
    "field": "target",
    "keys": [
      "direction"
    ],
    "values": {
      "pituitary_gh": [
        "decrease_secretion"
      ],
      "hepatic_igf1": [
        "decrease_production"
      ],
      "growth_plate": [
        "decrease_gh_igf_responsiveness"
      ]
    }
  },
  "growth.factor_type": {
    "field": "example",
    "keys": [
      "category"
    ],
    "values": {
      "inherited_variation": [
        "genetic"
      ],
      "gh_signal": [
        "endocrine"
      ],
      "nutrient_availability": [
        "nutritional"
      ],
      "environmental_contaminant": [
        "environmental"
      ],
      "social_support": [
        "social_psychological"
      ]
    }
  },
  "aging.level": {
    "field": "level",
    "keys": [
      "description"
    ],
    "values": {
      "cell": [
        "altered_cell_state"
      ],
      "organ_system": [
        "reduced_functional_reserve_tendency"
      ],
      "organism": [
        "integrated_age_related_change"
      ]
    }
  },
  "aging.hallmark": {
    "field": "hallmark",
    "keys": [
      "principal_change"
    ],
    "values": {
      "genomic_instability": [
        "genome_maintenance_disturbance"
      ],
      "telomere_attrition": [
        "loss_of_terminal_repeat_length"
      ],
      "epigenetic_alteration": [
        "altered_epigenetic_regulation"
      ],
      "loss_of_proteostasis": [
        "impaired_protein_homeostasis"
      ],
      "disabled_macroautophagy": [
        "impaired_macroautophagic_clearance"
      ],
      "deregulated_nutrient_sensing": [
        "altered_nutrient_signal_regulation"
      ],
      "mitochondrial_dysfunction": [
        "impaired_mitochondrial_function"
      ],
      "cellular_senescence": [
        "persistent_proliferative_arrest_state"
      ],
      "stem_cell_exhaustion": [
        "reduced_regenerative_capacity"
      ],
      "altered_intercellular_communication": [
        "altered_cell_to_cell_signals"
      ],
      "chronic_inflammation": [
        "persistent_inflammatory_activity"
      ],
      "dysbiosis": [
        "disturbed_microbiota_ecology"
      ]
    }
  },
  "aging.hallmark_evidence": {
    "field": "evidence",
    "keys": [
      "interpretation"
    ],
    "values": {
      "age_association": [
        "association_not_causation"
      ],
      "experimental_induction": [
        "mechanistic_evidence_in_tested_model"
      ],
      "experimental_moderation": [
        "intervention_evidence_in_tested_model"
      ]
    }
  },
  "aging.senescence_feature": {
    "field": "feature",
    "keys": [
      "interpretation"
    ],
    "values": {
      "persistent_arrest": [
        "reduced_proliferative_capacity"
      ],
      "enlarged_flattened_shape": [
        "associated_morphology"
      ],
      "sa_beta_gal": [
        "supportive_marker_not_sufficient"
      ],
      "secretory_change": [
        "altered_secreted_factors"
      ]
    }
  },
  "aging.sasp": {
    "field": "context",
    "keys": [
      "possible_role"
    ],
    "values": {
      "transient_clearance_or_repair": [
        "immune_clearance_and_repair_support"
      ],
      "persistent_secretory_activity": [
        "chronic_inflammatory_signaling"
      ]
    }
  },
  "aging.reserve": {
    "field": "context",
    "keys": [
      "interpretation"
    ],
    "values": {
      "ordinary_conditions": [
        "baseline_function_may_be_adequate"
      ],
      "additional_load": [
        "reduced_reserve_may_limit_adaptation"
      ]
    }
  },
  "aging.skin_substrate": {
    "field": "structure",
    "keys": [
      "related_property"
    ],
    "values": {
      "collagen_elastic_fibers": [
        "skin_mechanical_support"
      ],
      "melanocyte_related_pigment": [
        "hair_color"
      ],
      "subcutaneous_tissue": [
        "skin_contour"
      ]
    }
  },
  "aging.sensory_structure": {
    "field": "structure",
    "keys": [
      "related_function"
    ],
    "values": {
      "lens_elasticity": [
        "visual_accommodation"
      ],
      "ossicular_chain": [
        "sound_conduction"
      ],
      "cochlear_hair_cells": [
        "auditory_transduction"
      ]
    }
  },
  "aging.reproductive_pattern": {
    "field": "system",
    "keys": [
      "typical_pattern"
    ],
    "values": {
      "ovarian": [
        "menopausal_transition_and_declining_function"
      ],
      "testicular": [
        "variable_gradual_decline"
      ]
    }
  },
  "aging.organ_trend": {
    "field": "system",
    "keys": [
      "typical_tendency"
    ],
    "values": {
      "skin": [
        "altered_elasticity_and_repair"
      ],
      "special_senses": [
        "reduced_sensory_function"
      ],
      "reproductive": [
        "altered_gonadal_function"
      ],
      "cardiovascular": [
        "reduced_reserve_and_arterial_elasticity"
      ],
      "neural": [
        "altered_neural_structure_and_function"
      ],
      "endocrine": [
        "altered_endocrine_regulation"
      ]
    }
  },
  "aging.telomere": {
    "field": "concept",
    "keys": [
      "role"
    ],
    "values": {
      "telomere": [
        "chromosome_end_protection"
      ],
      "telomerase": [
        "repeat_maintenance"
      ],
      "replicative_senescence": [
        "limited_proliferative_capacity"
      ],
      "hayflick_limit": [
        "finite_population_doublings_in_model"
      ]
    }
  },
  "aging.oxidative": {
    "field": "context",
    "keys": [
      "interpretation"
    ],
    "values": {
      "excess_oxidative_burden": [
        "macromolecular_damage_possible"
      ],
      "stress_induced_senescence": [
        "may_occur_without_telomere_shortening"
      ],
      "regulated_redox_activity": [
        "not_equivalent_to_oxidative_damage"
      ]
    }
  },
  "aging.mechanism_evidence": {
    "field": "mechanism",
    "keys": [
      "interpretation"
    ],
    "values": {
      "replicative": [
        "telomere_related_proliferative_limit"
      ],
      "stress_induced": [
        "arrest_can_be_telomere_independent"
      ],
      "whole_organism": [
        "multiple_interacting_mechanisms"
      ]
    }
  },
  "aging.research": {
    "field": "evidence",
    "keys": [
      "scope"
    ],
    "values": {
      "cell_model": [
        "cell_model_only"
      ],
      "animal_model": [
        "animal_model_not_direct_human_proof"
      ],
      "human_observational": [
        "association_requires_causal_validation"
      ],
      "human_intervention": [
        "limited_to_tested_population_and_outcome"
      ]
    }
  }
}
''')
def main():
    chapter=run("chapter","13");entries=chapter["entries"]
    assert chapter["structured_entries"]==98 and chapter["executable_rules"]==30
    byid={e["id"]:e for e in entries}; assert len(byid)==98
    assert len({e["source"]["section"] for e in entries})==2
    assert all(all(p in byid for p in e["prerequisites"]) for e in entries)
    done=set();active=set()
    def visit(key):
        if key in done:return
        assert key not in active
        active.add(key)
        for p in byid[key]["prerequisites"]:visit(p)
        active.remove(key);done.add(key)
    for key in byid:visit(key)
    for e in entries:
        s=e["source"];assert 5409<=s["line_start"]<=s["line_end"]<=5499
        assert s["printed_pages"]==[p-23 for p in s["pdf_pages"]]
        assert all(423<=p<=432 for p in s["pdf_pages"])
        if "executable_rule" in e:
            assert e["status"]=="pdf_visual_checked" and s["visual_checked_pdf_pages"]
            assert set(s["visual_checked_pdf_pages"])<=set(s["pdf_pages"])
    for rule,case in LOOKUPS.items():
        field=case["field"]
        for key,val in case["values"].items():ev(rule,{field:key},expected=dict(zip(case["keys"],val)))
        ev(rule,{},"missing_input");ev(rule,{field:None},"missing_input")
        for bad in ["invalid_case",True,5,[],{}]:reject(rule,{field:bad})
        reject(rule,{field:next(iter(case["values"])),"unexpected":1})

    vals=[None,-BIG-1,-1,0,1,299,300,5000,9700,10000,10001,BIG]
    exercise("growth.percentile_span","ideal_continuous_percentile_scale lower_percentile_bp upper_percentile_bp",[TRI,vals,vals],lambda lo,hi: not (0<=lo<=hi<=10000),lambda lo,hi:dict(span_basis_points=hi-lo))
    exercise("aging.telomere.repeat_count","ideal_complete_ttaggg_repeats complete_repeat_units",[TRI,[None,-BIG-1,-1,0,1,7,100,BIG]],lambda n:n<0,lambda n:dict(length_base_pairs=n*6))
    ev("growth.percentile_span",{"ideal_continuous_percentile_scale":True,"lower_percentile_bp":300,"upper_percentile_bp":9700},expected={"span_basis_points":9400})
    ev("growth.percentile_span",{"ideal_continuous_percentile_scale":True,"lower_percentile_bp":5000,"upper_percentile_bp":5000},expected={"span_basis_points":0})
    ev("aging.telomere.repeat_count",{"ideal_complete_ttaggg_repeats":True,"complete_repeat_units":3},expected={"length_base_pairs":len("TTAGGG"*3)})
    ev("growth.epiphyseal_state",{"state":"fused"},expected={"longitudinal_growth":"ordinary_growth_plate_extension_unavailable"})
    ev("aging.senescence_feature",{"feature":"sa_beta_gal"},expected={"interpretation":"supportive_marker_not_sufficient"})
    ev("aging.oxidative",{"context":"stress_induced_senescence"},expected={"interpretation":"may_occur_without_telomere_shortening"})
    assert len(LOOKUPS["aging.hallmark"]["values"])==12
    assert set(LOOKUPS["growth.gc_target"]["values"])=={"pituitary_gh","hepatic_igf1","growth_plate"}
    for rule,guard,fs in [
        ("growth.percentile_span","ideal_continuous_percentile_scale",["lower_percentile_bp","upper_percentile_bp"]),
        ("aging.telomere.repeat_count","ideal_complete_ttaggg_repeats",["complete_repeat_units"])]:
        for field in fs:
            for bad in ["1",1.5,True,BIG+1,-BIG-2,[],{}]:reject(rule,{field:bad})
        for bad in ["true",1,[],{}]:reject(rule,{guard:bad})
        reject(rule,{"unknown":1});ev(rule,{},status="missing_input")
    assert RULES=={e["id"] for e in entries if e.get("executable_rule")}
    assert run("outline","13")["structured_entries"]==98
    assert run("audit","13")["source_line_range"]==[5409,5499]
    assert len(run("corrections","13")["corrections"])==11
    all_entries=json.loads((ROOT/"knowledge/entries.json").read_text())
    source_entries=[e for e in all_entries if e.get("source")]
    assert len(source_entries)==1629 and sum("executable_rule" in e for e in source_entries)==463
    assert {e["source"]["chapter"] for e in source_entries}==set(range(1,14))
    assert len({e["id"] for e in all_entries})==len(all_entries)
    index=json.loads((ROOT/"knowledge/source_index.json").read_text())
    assert index["chapters"][-1]["line_end"]==5499
    assert index["back_matter"]["recommended_reading_start_line"]==5500
    subprocess.check_call(["python",str(ROOT/"tools/generate_lifespan_catalog.py"),"--check"])
    print(f"Chapter 13: {COUNT} rule cases, {REJECTED} rejected malformed inputs, {len(RULES)} rules, {len(entries)} source-linked concepts.")
if __name__=="__main__":main()
