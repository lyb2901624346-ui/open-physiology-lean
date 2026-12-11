#!/usr/bin/env python3
"""Chapter 12: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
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
    r=run("evaluate","reproduction."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==12
    assert 406<=r["source"]["pdf_page"]<=422 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("reproduction."+rule)
def reject(rule,data):
    global REJECTED
    REJECTED+=1
    p=subprocess.run([str(CLI),"evaluate","reproduction."+rule,json.dumps(data)],capture_output=True)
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
  "male.testis_cells": {
    "field": "cell",
    "keys": [
      "site",
      "role"
    ],
    "values": {
      "germ": [
        "seminiferous_epithelium",
        "gamete_development"
      ],
      "sertoli": [
        "seminiferous_epithelium",
        "germ_cell_support"
      ],
      "leydig": [
        "interstitium",
        "androgen_synthesis"
      ]
    }
  },
  "male.spermatogenesis_stage": {
    "field": "stage",
    "keys": [
      "next_stage",
      "principal_process"
    ],
    "values": {
      "differentiating_spermatogonium": [
        "primary_spermatocyte",
        "mitotic_differentiation_and_dna_replication"
      ],
      "primary_spermatocyte": [
        "secondary_spermatocytes",
        "meiosis_i"
      ],
      "secondary_spermatocyte": [
        "spermatids",
        "meiosis_ii"
      ],
      "spermatid": [
        "spermatozoon",
        "spermiogenesis"
      ]
    }
  },
  "male.meiosis_state": {
    "field": "stage",
    "keys": [
      "chromosome_sets",
      "dna_content_c"
    ],
    "values": {
      "spermatogonium_g1": [
        "2",
        "2"
      ],
      "primary_spermatocyte_post_s": [
        "2",
        "4"
      ],
      "secondary_spermatocyte": [
        "1",
        "2"
      ],
      "spermatid": [
        "1",
        "1"
      ],
      "spermatozoon": [
        "1",
        "1"
      ]
    }
  },
  "male.sertoli_function": {
    "field": "function",
    "keys": [
      "mechanism"
    ],
    "values": {
      "barrier": [
        "inter_sertoli_tight_junctions"
      ],
      "androgen_environment": [
        "androgen_binding_protein"
      ],
      "feedback": [
        "inhibin_related_fsh_inhibition"
      ],
      "structural_support": [
        "support_and_nutrient_exchange"
      ],
      "clearance": [
        "phagocytosis_of_residual_material"
      ]
    }
  },
  "male.sperm_maturation": {
    "field": "site_or_stage",
    "keys": [
      "principal_event"
    ],
    "values": {
      "testis": [
        "spermiogenesis"
      ],
      "epididymis": [
        "functional_maturation_and_storage"
      ],
      "capacitation": [
        "functional_changes_enabling_fertilization"
      ]
    }
  },
  "male.androgen_conversion": {
    "field": "enzyme",
    "keys": [
      "substrate",
      "product"
    ],
    "values": {
      "five_alpha_reductase": [
        "testosterone",
        "dihydrotestosterone"
      ],
      "aromatase": [
        "testosterone",
        "estradiol"
      ]
    }
  },
  "male.androgen_receptor": {
    "field": "kind",
    "keys": [
      "representative_mechanism"
    ],
    "values": {
      "genomic": [
        "androgen_receptor_mediated_gene_regulation"
      ],
      "nongenomic": [
        "rapid_cell_signaling"
      ]
    }
  },
  "male.hpg_forward": {
    "field": "signal",
    "keys": [
      "target",
      "principal_effect"
    ],
    "values": {
      "pulsatile_gnrh": [
        "pituitary_gonadotroph",
        "fsh_lh_release"
      ],
      "fsh": [
        "sertoli",
        "support_spermatogenesis"
      ],
      "lh": [
        "leydig",
        "testosterone_synthesis"
      ]
    }
  },
  "male.hpg_feedback": {
    "field": "signal",
    "keys": [
      "dominant_feedback"
    ],
    "values": {
      "androgen_feedback": [
        "gnrh_lh_inhibition"
      ],
      "inhibin_feedback": [
        "preferential_fsh_inhibition"
      ]
    }
  },
  "female.oocyte_stage": {
    "field": "stage",
    "keys": [
      "arrest_or_state",
      "next_event"
    ],
    "values": {
      "primary_oocyte": [
        "prophase_i",
        "meiotic_resumption_near_ovulation"
      ],
      "secondary_oocyte": [
        "metaphase_ii",
        "completion_of_meiosis_ii_after_activation"
      ],
      "completed_meiosis_ii": [
        "haploid_ovum",
        "pronuclear_stage_if_fertilized"
      ]
    }
  },
  "female.oocyte_meiosis_state": {
    "field": "stage",
    "keys": [
      "chromosome_sets",
      "dna_content_c"
    ],
    "values": {
      "primary_oocyte_post_s": [
        "2",
        "4"
      ],
      "secondary_oocyte": [
        "1",
        "2"
      ],
      "ovum_after_meiosis_ii": [
        "1",
        "1"
      ]
    }
  },
  "female.follicle_stage": {
    "field": "stage",
    "keys": [
      "feature"
    ],
    "values": {
      "primordial": [
        "primary_oocyte_with_flattened_pregranulosa_cells"
      ],
      "primary": [
        "cuboidal_granulosa_and_developing_zona"
      ],
      "antral": [
        "fluid_filled_antrum_and_theca"
      ],
      "mature": [
        "large_antrum_cumulus_and_corona"
      ]
    }
  },
  "female.follicle_regulation": {
    "field": "phase",
    "keys": [
      "principal_feature"
    ],
    "values": {
      "early_growth": [
        "relatively_gonadotropin_independent"
      ],
      "later_growth": [
        "increasing_gonadotropin_support"
      ],
      "cyclic_recruitment": [
        "fsh_dependent_antral_cohort"
      ],
      "dominant_selection": [
        "differential_follicle_responsiveness"
      ],
      "atresia": [
        "follicle_regression"
      ]
    }
  },
  "female.two_cell": {
    "field": "cell",
    "keys": [
      "principal_gonadotropin",
      "principal_product",
      "process"
    ],
    "values": {
      "theca_interna": [
        "lh",
        "androgen_precursors",
        "steroidogenesis"
      ],
      "granulosa": [
        "fsh",
        "estrogens",
        "aromatization"
      ]
    }
  },
  "female.ovarian_structure": {
    "field": "structure",
    "keys": [
      "principal_role"
    ],
    "values": {
      "follicle": [
        "oocyte_support_and_estrogen_production"
      ],
      "corpus_luteum": [
        "progesterone_and_estrogen_production"
      ],
      "corpus_albicans": [
        "fibrous_regression_remnant"
      ]
    }
  },
  "female.ovulation_trigger": {
    "field": "stage",
    "keys": [
      "next_event"
    ],
    "values": {
      "mature_follicle_sustained_estradiol": [
        "positive_feedback"
      ],
      "positive_feedback": [
        "lh_surge"
      ],
      "lh_surge": [
        "ovulatory_and_luteinization_processes"
      ]
    }
  },
  "female.hormonal_effect": {
    "field": "target",
    "keys": [
      "principal_tendency"
    ],
    "values": {
      "endometrium_estrogen": [
        "proliferation"
      ],
      "endometrium_progesterone_after_priming": [
        "secretory_differentiation"
      ],
      "cervical_mucus_estrogen": [
        "relatively_thinner"
      ],
      "cervical_mucus_progesterone": [
        "relatively_thicker"
      ],
      "uterine_muscle_progesterone": [
        "reduced_excitability"
      ],
      "breast_estrogen": [
        "ductal_development"
      ],
      "breast_progesterone_context": [
        "lobuloalveolar_development_support"
      ]
    }
  },
  "female.endometrial_phase": {
    "field": "phase",
    "keys": [
      "hormonal_context",
      "tissue_feature"
    ],
    "values": {
      "menstrual": [
        "withdrawal_of_ovarian_steroids",
        "functional_layer_shedding"
      ],
      "proliferative": [
        "estrogen_related_signal",
        "repair_and_proliferation"
      ],
      "secretory": [
        "progesterone_after_estrogen_priming",
        "glandular_secretory_differentiation"
      ]
    }
  },
  "female.cycle_correspondence": {
    "field": "ovarian_phase",
    "keys": [
      "endometrial_phase"
    ],
    "values": {
      "early_follicular": [
        "menstrual_or_early_repair"
      ],
      "later_follicular": [
        "proliferative"
      ],
      "luteal": [
        "secretory"
      ]
    }
  },
  "female.hpg_feedback": {
    "field": "context",
    "keys": [
      "dominant_tendency"
    ],
    "values": {
      "ordinary_ovarian_steroids": [
        "negative_feedback"
      ],
      "sustained_preovulatory_estradiol": [
        "positive_feedback_lh_surge"
      ],
      "luteal_steroids": [
        "negative_feedback"
      ],
      "inhibin": [
        "preferential_fsh_inhibition"
      ]
    }
  },
  "female.gnrh_pattern": {
    "field": "pattern",
    "keys": [
      "representative_longer_term_response"
    ],
    "values": {
      "physiological_pulsatile": [
        "supports_gonadotropin_secretion"
      ],
      "sustained_receptor_stimulation": [
        "desensitization_possible"
      ]
    }
  },
  "female.luteal_outcome": {
    "field": "context",
    "keys": [
      "luteal_tendency"
    ],
    "values": {
      "no_pregnancy_maintenance_signal": [
        "regression"
      ],
      "early_pregnancy_hcg_signal": [
        "maintenance"
      ]
    }
  },
  "female.ovarian_aging": {
    "field": "state",
    "keys": [
      "representative_axis_tendency"
    ],
    "values": {
      "reduced_follicular_feedback": [
        "gonadotropin_tendency_increase"
      ],
      "variable_perimenopausal_function": [
        "cycle_and_hormone_variability"
      ]
    }
  },
  "pregnancy.fertilization_stage": {
    "field": "stage",
    "keys": [
      "principal_event"
    ],
    "values": {
      "capacitation": [
        "functional_changes_supporting_fertilization"
      ],
      "acrosome_reaction": [
        "acrosomal_membrane_and_content_changes"
      ],
      "zona_interaction": [
        "sperm_interaction_with_and_passage_of_zona"
      ],
      "gamete_membrane_fusion": [
        "oocyte_activation"
      ],
      "cortical_granule_response": [
        "zona_modification_against_polyspermy"
      ],
      "oocyte_activation": [
        "completion_of_meiosis_ii"
      ],
      "pronuclear_stage": [
        "maternal_paternal_genetic_contribution"
      ]
    }
  },
  "pregnancy.preimplantation": {
    "field": "stage",
    "keys": [
      "next_stage"
    ],
    "values": {
      "zygote": [
        "cleavage_stages"
      ],
      "cleavage_stages": [
        "morula"
      ],
      "morula": [
        "blastocyst"
      ],
      "blastocyst": [
        "implantation_process_if_conditions_permit"
      ]
    }
  },
  "pregnancy.implantation_sync": {
    "field": "condition",
    "keys": [
      "model_result"
    ],
    "values": {
      "neither_ready": [
        "necessary_conditions_not_met"
      ],
      "embryo_only_ready": [
        "necessary_conditions_not_met"
      ],
      "endometrium_only_ready": [
        "necessary_conditions_not_met"
      ],
      "both_ready": [
        "two_prerequisites_met_not_sufficient"
      ]
    }
  },
  "pregnancy.implantation_stage": {
    "field": "stage",
    "keys": [
      "principal_event"
    ],
    "values": {
      "apposition": [
        "blastocyst_positioning_near_endometrium"
      ],
      "adhesion": [
        "attachment_to_receptive_endometrium"
      ],
      "invasion": [
        "trophoblast_penetration_and_placental_development"
      ]
    }
  },
  "pregnancy.luteal_placental_shift": {
    "field": "phase",
    "keys": [
      "principal_steroid_support"
    ],
    "values": {
      "early_luteal_support": [
        "corpus_luteum_supported_by_hcg"
      ],
      "established_placental_function": [
        "placenta_major_steroid_source"
      ]
    }
  },
  "pregnancy.placental_exchange": {
    "field": "substance",
    "keys": [
      "representative_mechanism"
    ],
    "values": {
      "oxygen_carbon_dioxide": [
        "diffusion"
      ],
      "glucose": [
        "facilitated_transport"
      ],
      "amino_acids": [
        "transporter_mediated"
      ]
    }
  },
  "pregnancy.placental_hormone": {
    "field": "hormone",
    "keys": [
      "representative_role"
    ],
    "values": {
      "hcg": [
        "early_corpus_luteum_support"
      ],
      "hpl": [
        "maternal_fetal_metabolic_adaptation"
      ],
      "estrogens": [
        "reproductive_tissue_adaptation"
      ],
      "progesterone": [
        "support_of_quiescent_uterine_environment"
      ]
    }
  },
  "pregnancy.maternal_adaptation": {
    "field": "system",
    "keys": [
      "representative_tendency"
    ],
    "values": {
      "blood_volume": [
        "increase"
      ],
      "cardiac_output": [
        "increase"
      ],
      "plasma_vs_red_cell_volume": [
        "plasma_increase_relatively_greater"
      ],
      "pulmonary_ventilation": [
        "increase"
      ]
    }
  },
  "pregnancy.uterine_phase": {
    "field": "phase",
    "keys": [
      "representative_state"
    ],
    "values": {
      "quiescence": [
        "relatively_low_contractile_activity"
      ],
      "activation": [
        "increased_responsiveness_and_connectivity"
      ],
      "contraction": [
        "coordinated_labor_activity"
      ],
      "involution": [
        "postpartum_recovery"
      ]
    }
  },
  "pregnancy.labor_feedback": {
    "field": "stage",
    "keys": [
      "associated_event"
    ],
    "values": {
      "labor_cervical_stretch": [
        "neuroendocrine_oxytocin_release"
      ],
      "oxytocin_signal": [
        "uterine_contraction"
      ],
      "contraction_related_mechanical_feedback": [
        "reinforced_afferent_input"
      ]
    }
  },
  "pregnancy.labor_regulation": {
    "field": "network",
    "keys": [
      "representative_contribution"
    ],
    "values": {
      "fetal_placental": [
        "developmental_and_endocrine_signals"
      ],
      "uterine_tissue": [
        "functional_progesterone_withdrawal_and_responsiveness"
      ],
      "local_prostaglandin": [
        "contractile_and_cervical_remodeling_signals"
      ],
      "maternal_oxytocin": [
        "contraction_amplification"
      ]
    }
  },
  "sexual.maturation_axis": {
    "field": "stage",
    "keys": [
      "representative_axis_feature"
    ],
    "values": {
      "prepubertal_typical": [
        "relatively_low_axis_activity"
      ],
      "pubertal_activation": [
        "increased_pulsatile_hpg_activity"
      ]
    }
  },
  "sexual.autonomic_reflex": {
    "field": "component",
    "keys": [
      "representative_system"
    ],
    "values": {
      "erectile_tissue_vasodilation": [
        "parasympathetic_and_local_nitrergic"
      ],
      "emission": [
        "sympathetic"
      ],
      "expulsive_muscle_reflex": [
        "somatic_motor"
      ]
    }
  },
  "sexual.contraception_mechanism": {
    "field": "mechanism",
    "keys": [
      "principal_stage_affected"
    ],
    "values": {
      "barrier": [
        "gamete_contact"
      ],
      "ovulation_suppression": [
        "ovulation"
      ],
      "gamete_transport_interruption": [
        "gamete_transport"
      ]
    }
  }
}
''')

def main():
    chapter=run("chapter","12");entries=chapter["entries"]
    assert chapter["structured_entries"]==123 and chapter["executable_rules"]==40
    byid={e["id"]:e for e in entries}; assert len(byid)==123
    assert len({e["source"]["section"] for e in entries})==4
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
        s=e["source"];assert 5226<=s["line_start"]<=s["line_end"]<=5408
        assert s["printed_pages"]==[p-23 for p in s["pdf_pages"]]
        assert all(406<=p<=422 for p in s["pdf_pages"])
        if "executable_rule" in e:
            assert e["status"]=="pdf_visual_checked" and s["visual_checked_pdf_pages"]
            assert set(s["visual_checked_pdf_pages"])<=set(s["pdf_pages"])
    for rule,case in LOOKUPS.items():
        field=case["field"]
        for key,val in case["values"].items():ev(rule,{field:key},expected=dict(zip(case["keys"],val)))
        ev(rule,{},"missing_input");ev(rule,{field:None},"missing_input")
        for bad in ["invalid_case",True,5,[],{}]:reject(rule,{field:bad})
        reject(rule,{field:next(iter(case["values"])),"unexpected":1})
    vals=[None,-BIG-1,-1,0,1,2,3,7,23,46,100,BIG]
    exercise("male.meiosis_yield","complete_meiosis_no_loss primary_count",[TRI,vals],lambda a:a<0,lambda a:dict(secondary_cells=2*a,spermatid_cells=4*a))
    exercise("female.oocyte_yield","complete_meiosis_no_loss primary_count",[TRI,vals],lambda a:a<0,lambda a:dict(functional_ovum_count=a))
    exercise("pregnancy.chromosomes","matching_haploid_sets_model haploid_chromosome_count",[TRI,vals],lambda a:a<=0,lambda a:dict(combined_chromosome_count=2*a))
    # Independent lineage-pair contrast; human euploid schematic count.
    for n in [0,1,4,7,BIG]:
        ev("male.meiosis_yield",{"complete_meiosis_no_loss":True,"primary_count":n},expected={"secondary_cells":2*n,"spermatid_cells":4*n})
        ev("female.oocyte_yield",{"complete_meiosis_no_loss":True,"primary_count":n},expected={"functional_ovum_count":n})
    ev("pregnancy.chromosomes",{"matching_haploid_sets_model":True,"haploid_chromosome_count":23},expected={"combined_chromosome_count":46})
    for rule,field in [("male.meiosis_yield","primary_count"),("female.oocyte_yield","primary_count"),("pregnancy.chromosomes","haploid_chromosome_count")]:
        for bad in ["1",1.5,True,BIG+1,-BIG-2]:reject(rule,{field:bad})
        reject(rule,{"unknown":1});ev(rule,{},status="missing_input")
    assert RULES=={e["id"] for e in entries if e.get("executable_rule")}
    assert run("outline","12")["structured_entries"]==123
    assert run("audit","12")["source_line_range"]==[5226,5408]
    assert len(run("corrections","12")["corrections"])==12
    subprocess.check_call(["python",str(ROOT/"tools/generate_reproduction_catalog.py"),"--check"])
    print(f"Chapter 12: {COUNT} rule cases, {REJECTED} rejected malformed inputs, {len(RULES)} rules, {len(entries)} source-linked concepts.")
if __name__=="__main__":main()
