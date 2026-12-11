#!/usr/bin/env python3
"""Chapter 11: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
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
    r=run("evaluate","endocrine."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==11
    assert 360<=r["source"]["pdf_page"]<=405 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("endocrine."+rule)
def reject(rule,data):
    global REJECTED
    REJECTED+=1
    p=subprocess.run([str(CLI),"evaluate","endocrine."+rule,json.dumps(data)],capture_output=True)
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
  "general.communication": {
    "field": "mode",
    "keys": [
      "destination"
    ],
    "values": {
      "endocrine": [
        "distant_target_via_blood"
      ],
      "neuroendocrine": [
        "neural_secretory_output_to_body_fluid"
      ],
      "paracrine": [
        "neighboring_cells"
      ],
      "autocrine": [
        "same_cell_type_or_secreting_cell"
      ],
      "intracrine": [
        "within_producing_cell"
      ]
    }
  },
  "general.hormone_origin": {
    "field": "hormone",
    "keys": [
      "principal_source",
      "chemical_class"
    ],
    "values": {
      "trh": [
        "hypothalamus",
        "peptide"
      ],
      "crh": [
        "hypothalamus",
        "peptide"
      ],
      "gnrh": [
        "hypothalamus",
        "peptide"
      ],
      "ghrh": [
        "hypothalamus",
        "peptide"
      ],
      "somatostatin": [
        "hypothalamus_and_other_tissues",
        "peptide"
      ],
      "dopamine": [
        "hypothalamus_and_other_neurons",
        "amine"
      ],
      "vasopressin": [
        "hypothalamus_released_from_neurohypophysis",
        "peptide"
      ],
      "oxytocin": [
        "hypothalamus_released_from_neurohypophysis",
        "peptide"
      ],
      "tsh": [
        "anterior_pituitary",
        "glycoprotein"
      ],
      "fsh": [
        "anterior_pituitary",
        "glycoprotein"
      ],
      "lh": [
        "anterior_pituitary",
        "glycoprotein"
      ],
      "acth": [
        "anterior_pituitary",
        "peptide"
      ],
      "gh": [
        "anterior_pituitary",
        "protein"
      ],
      "prl": [
        "anterior_pituitary",
        "protein"
      ],
      "melatonin": [
        "pineal",
        "amine"
      ],
      "t3_t4": [
        "thyroid_follicular_system",
        "iodinated_amino_acid_derivatives"
      ],
      "calcitonin": [
        "thyroid_c_cells",
        "peptide"
      ],
      "pth": [
        "parathyroid_chief_cells",
        "peptide"
      ],
      "insulin": [
        "pancreatic_beta_cells",
        "peptide_protein"
      ],
      "glucagon": [
        "pancreatic_alpha_cells",
        "peptide"
      ],
      "cortisol": [
        "adrenal_cortex",
        "steroid"
      ],
      "aldosterone": [
        "adrenal_cortex",
        "steroid"
      ],
      "epinephrine_ne": [
        "adrenal_medulla",
        "amine"
      ],
      "testosterone": [
        "testicular_leydig_cells",
        "steroid"
      ],
      "estradiol": [
        "ovarian_follicular_system",
        "steroid"
      ],
      "progesterone": [
        "corpus_luteum",
        "steroid"
      ],
      "anp": [
        "cardiac_atrial_myocytes",
        "peptide"
      ],
      "igf1": [
        "liver_and_other_tissues",
        "peptide_protein"
      ],
      "calcitriol": [
        "kidney_activation",
        "secosteroid"
      ],
      "epo": [
        "kidney_mainly",
        "glycoprotein"
      ],
      "leptin": [
        "adipose_tissue",
        "protein"
      ],
      "prostaglandin": [
        "many_tissues",
        "fatty_acid_derivative"
      ]
    }
  },
  "general.chemical_class": {
    "field": "kind",
    "keys": [
      "representative_precursor"
    ],
    "values": {
      "catecholamine": [
        "tyrosine"
      ],
      "thyroid_hormone": [
        "iodinated_tyrosyl_residues_in_thyroglobulin"
      ],
      "melatonin": [
        "tryptophan_derivative"
      ],
      "peptide_protein": [
        "translated_polypeptide_precursor"
      ],
      "steroid": [
        "cholesterol"
      ],
      "eicosanoid": [
        "polyunsaturated_fatty_acid"
      ]
    }
  },
  "general.receptor_location": {
    "field": "hormone_group",
    "keys": [
      "canonical_location"
    ],
    "values": {
      "peptide_protein": [
        "cell_membrane"
      ],
      "catecholamine": [
        "cell_membrane"
      ],
      "steroid": [
        "intracellular_nuclear"
      ],
      "thyroid": [
        "intracellular_nuclear"
      ],
      "calcitriol": [
        "intracellular_nuclear"
      ]
    }
  },
  "general.receptor_signal": {
    "field": "receptor",
    "keys": [
      "signal_class",
      "effector"
    ],
    "values": {
      "tsh_receptor": [
        "gpcr_gs",
        "ac_camp"
      ],
      "acth_mc2r": [
        "gpcr_gs",
        "ac_camp"
      ],
      "glucagon_receptor": [
        "gpcr_gs",
        "ac_camp"
      ],
      "vasopressin_v2": [
        "gpcr_gs",
        "ac_camp"
      ],
      "vasopressin_v1a": [
        "gpcr_gq",
        "plc_ip3_dag"
      ],
      "oxytocin_receptor": [
        "gpcr_gq",
        "plc_ip3_dag"
      ],
      "gnrh_receptor": [
        "gpcr_gq",
        "plc_ip3_dag"
      ],
      "trh_receptor": [
        "gpcr_gq",
        "plc_ip3_dag"
      ],
      "dopamine_d2": [
        "gpcr_gi_o",
        "ac_inhibition"
      ],
      "somatostatin_receptor": [
        "gpcr_gi_o",
        "ac_inhibition"
      ],
      "angiotensin_at1": [
        "gpcr_gq",
        "plc_ip3_dag"
      ],
      "insulin_receptor": [
        "intrinsic_rtk",
        "irs_pi3k_akt"
      ],
      "igf1_receptor": [
        "intrinsic_rtk",
        "tyrosine_phosphorylation"
      ],
      "gh_receptor": [
        "kinase_associated",
        "jak_stat"
      ],
      "prl_receptor": [
        "kinase_associated",
        "jak_stat"
      ],
      "epo_receptor": [
        "kinase_associated",
        "jak_stat"
      ],
      "leptin_long_receptor": [
        "kinase_associated",
        "jak_stat"
      ],
      "anp_npr_a": [
        "membrane_guanylyl_cyclase",
        "cgmp"
      ],
      "nitric_oxide_soluble_gc": [
        "soluble_guanylyl_cyclase",
        "cgmp"
      ],
      "cortisol_gr": [
        "nuclear_receptor",
        "gene_regulation"
      ],
      "aldosterone_mr": [
        "nuclear_receptor",
        "gene_regulation"
      ],
      "thyroid_tr": [
        "nuclear_receptor",
        "gene_regulation"
      ],
      "calcitriol_vdr": [
        "nuclear_receptor",
        "gene_regulation"
      ]
    }
  },
  "general.gprotein": {
    "field": "protein",
    "keys": [
      "target",
      "messenger_tendency"
    ],
    "values": {
      "gs": [
        "adenylyl_cyclase",
        "camp_increase"
      ],
      "gi": [
        "adenylyl_cyclase",
        "camp_decrease"
      ],
      "gq": [
        "phospholipase_c",
        "ip3_dag_increase"
      ]
    }
  },
  "general.nuclear_path": {
    "field": "stage",
    "keys": [
      "next_event"
    ],
    "values": {
      "ligand_access": [
        "receptor_binding_or_activation"
      ],
      "receptor_activation": [
        "response_element_coregulator_change"
      ],
      "response_element_change": [
        "transcription_change"
      ],
      "transcription_change": [
        "protein_expression_change"
      ]
    }
  },
  "general.interaction": {
    "field": "kind",
    "keys": [
      "meaning"
    ],
    "values": {
      "synergy": [
        "combined_effect_exceeds_additive_reference"
      ],
      "antagonism": [
        "opposing_effects"
      ],
      "permissive": [
        "enables_full_response_to_other_signal"
      ],
      "competition": [
        "shared_binding_site_competition"
      ]
    }
  },
  "general.feedback_scope": {
    "field": "kind",
    "keys": [
      "canonical_return_path"
    ],
    "values": {
      "long": [
        "target_hormone_to_hypothalamus_and_pituitary"
      ],
      "short": [
        "pituitary_hormone_to_hypothalamus"
      ],
      "ultrashort": [
        "hypothalamic_signal_to_own_controller"
      ],
      "positive": [
        "response_reinforces_upstream_signal"
      ]
    }
  },
  "pituitary.route": {
    "field": "target",
    "keys": [
      "route",
      "release_site"
    ],
    "values": {
      "anterior": [
        "portal_vascular_system",
        "anterior_pituitary_cells"
      ],
      "posterior": [
        "hypothalamo_neurohypophyseal_axons",
        "neurohypophyseal_terminals"
      ]
    }
  },
  "pituitary.hypothalamic_control": {
    "field": "regulator",
    "keys": [
      "pituitary_target",
      "secretion_tendency"
    ],
    "values": {
      "trh": [
        "tsh",
        "increase"
      ],
      "crh": [
        "acth",
        "increase"
      ],
      "pulsatile_gnrh": [
        "fsh_lh",
        "increase"
      ],
      "ghrh": [
        "gh",
        "increase"
      ],
      "somatostatin": [
        "gh",
        "decrease"
      ],
      "dopamine": [
        "prl",
        "decrease"
      ]
    }
  },
  "pituitary.anterior_cell": {
    "field": "cell",
    "keys": [
      "hormone"
    ],
    "values": {
      "somatotroph": [
        "gh"
      ],
      "lactotroph": [
        "prl"
      ],
      "thyrotroph": [
        "tsh"
      ],
      "corticotroph": [
        "acth"
      ],
      "gonadotroph": [
        "fsh_lh"
      ]
    }
  },
  "pituitary.axis": {
    "field": "axis",
    "keys": [
      "hypothalamus",
      "pituitary",
      "target_output"
    ],
    "values": {
      "hpt": [
        "trh",
        "tsh",
        "thyroid_hormones"
      ],
      "hpa": [
        "crh",
        "acth",
        "cortisol"
      ],
      "hpg": [
        "pulsatile_gnrh",
        "fsh_lh",
        "gonadal_hormones"
      ],
      "gh_igf": [
        "ghrh",
        "gh",
        "igf1"
      ]
    }
  },
  "pituitary.gh_action": {
    "field": "pathway",
    "keys": [
      "principal_mechanism"
    ],
    "values": {
      "direct": [
        "ghr_jak_stat_and_metabolic_regulation"
      ],
      "indirect": [
        "igf1_mediated_growth_signals"
      ]
    }
  },
  "pituitary.gh_regulation": {
    "field": "factor",
    "keys": [
      "gh_tendency"
    ],
    "values": {
      "ghrh": [
        "increase"
      ],
      "somatostatin": [
        "decrease"
      ],
      "igf1_negative_feedback": [
        "decrease"
      ],
      "slow_wave_sleep": [
        "often_increase"
      ]
    }
  },
  "pituitary.prl_regulation": {
    "field": "input",
    "keys": [
      "prl_tendency"
    ],
    "values": {
      "dopamine_increased": [
        "decrease"
      ],
      "dopaminergic_inhibition_reduced": [
        "increase"
      ],
      "suckling_reflex": [
        "increase"
      ]
    }
  },
  "pituitary.lactation": {
    "field": "hormone",
    "keys": [
      "principal_role"
    ],
    "values": {
      "prolactin": [
        "milk_production"
      ],
      "oxytocin": [
        "milk_ejection"
      ]
    }
  },
  "pituitary.posterior_hormone": {
    "field": "hormone",
    "keys": [
      "synthesis",
      "release"
    ],
    "values": {
      "vasopressin": [
        "hypothalamic_magnocellular_neurons",
        "posterior_pituitary_terminals"
      ],
      "oxytocin": [
        "hypothalamic_magnocellular_neurons",
        "posterior_pituitary_terminals"
      ]
    }
  },
  "pituitary.vp_receptor": {
    "field": "receptor",
    "keys": [
      "target",
      "principal_action"
    ],
    "values": {
      "v2": [
        "collecting_duct_principal_cell",
        "aqp2_membrane_insertion_water_permeability_increase"
      ],
      "v1a": [
        "vascular_smooth_muscle",
        "contraction"
      ]
    }
  },
  "pituitary.vp_regulation": {
    "field": "stimulus",
    "keys": [
      "vp_tendency"
    ],
    "values": {
      "effective_osmolality_increase": [
        "increase"
      ],
      "effective_osmolality_decrease": [
        "decrease"
      ],
      "effective_circulating_volume_decrease": [
        "increase"
      ]
    }
  },
  "pituitary.ot_reflex": {
    "field": "input",
    "keys": [
      "associated_response"
    ],
    "values": {
      "cervical_stretch_in_labor": [
        "oxytocin_release_and_contraction"
      ],
      "suckling_related_input": [
        "oxytocin_release_and_milk_ejection"
      ]
    }
  },
  "pineal.melatonin": {
    "field": "phase",
    "keys": [
      "tendency"
    ],
    "values": {
      "biological_dark_phase": [
        "relatively_high"
      ],
      "biological_light_phase": [
        "relatively_low"
      ]
    }
  },
  "thyroid.follicular_cell": {
    "field": "cell",
    "keys": [
      "output"
    ],
    "values": {
      "follicular": [
        "t3_t4"
      ],
      "parafollicular_c": [
        "calcitonin"
      ]
    }
  },
  "thyroid.synthesis": {
    "field": "stage",
    "keys": [
      "principal_event"
    ],
    "values": {
      "thyroglobulin": [
        "synthesis_and_secretion_to_colloid"
      ],
      "iodide_trapping": [
        "basolateral_nis_uptake"
      ],
      "apical_transport": [
        "iodide_to_follicular_lumen"
      ],
      "oxidation_organification": [
        "tpo_dependent_iodination_on_tg"
      ],
      "coupling": [
        "iodotyrosyl_coupling"
      ],
      "release": [
        "endocytosis_proteolysis_and_t3_t4_export"
      ],
      "recycle": [
        "deiodination_of_uncoupled_mit_dit"
      ]
    }
  },
  "thyroid.coupling": {
    "field": "pair",
    "keys": [
      "product",
      "iodine_atoms"
    ],
    "values": {
      "mit_donor_dit_acceptor": [
        "t3",
        "3"
      ],
      "dit_donor_dit_acceptor": [
        "t4",
        "4"
      ]
    }
  },
  "thyroid.deiodination": {
    "field": "route",
    "keys": [
      "product"
    ],
    "values": {
      "outer_ring": [
        "t3"
      ],
      "inner_ring": [
        "reverse_t3"
      ]
    }
  },
  "thyroid.transport": {
    "field": "pool",
    "keys": [
      "role"
    ],
    "values": {
      "bound": [
        "transport_and_buffer_reservoir"
      ],
      "free": [
        "available_for_tissue_signaling_and_feedback"
      ]
    }
  },
  "thyroid.effects": {
    "field": "system",
    "keys": [
      "representative_role"
    ],
    "values": {
      "development": [
        "supports_brain_and_skeletal_maturation"
      ],
      "energy": [
        "regulates_metabolic_turnover_and_heat_production"
      ],
      "cardiac": [
        "supports_rate_and_contractile_function"
      ],
      "nervous_system": [
        "supports_neural_excitability"
      ],
      "lipoprotein": [
        "regulates_cholesterol_synthesis_and_clearance"
      ],
      "protein": [
        "supports_protein_turnover_and_growth"
      ]
    }
  },
  "thyroid.axis_feedback": {
    "field": "thyroid_signal",
    "keys": [
      "trh_tendency",
      "tsh_tendency"
    ],
    "values": {
      "increase": [
        "decrease",
        "decrease"
      ],
      "decrease": [
        "increase",
        "increase"
      ]
    }
  },
  "thyroid.tsh_action": {
    "field": "target_process",
    "keys": [
      "tendency"
    ],
    "values": {
      "iodide_uptake": [
        "increase"
      ],
      "hormone_synthesis": [
        "increase"
      ],
      "hormone_release": [
        "increase"
      ],
      "follicular_growth": [
        "increase"
      ]
    }
  },
  "thyroid.iodine_autoregulation": {
    "field": "state",
    "keys": [
      "canonical_tendency"
    ],
    "values": {
      "acute_excess_iodide": [
        "temporary_organification_inhibition"
      ],
      "adapted_escape": [
        "organification_can_recover"
      ]
    }
  },
  "calcium.pth_feedback": {
    "field": "calcium_signal",
    "keys": [
      "pth_tendency"
    ],
    "values": {
      "decrease": [
        "increase"
      ],
      "increase": [
        "decrease"
      ]
    }
  },
  "calcium.pth_targets": {
    "field": "target",
    "keys": [
      "representative_action"
    ],
    "values": {
      "renal_calcium": [
        "reabsorption_increase"
      ],
      "renal_phosphate": [
        "proximal_reabsorption_decrease"
      ],
      "renal_1alpha_hydroxylase": [
        "activity_increase"
      ],
      "bone_resorption_signaling": [
        "osteoblast_lineage_rankl_mediated_regulation"
      ]
    }
  },
  "calcium.pth_bone_pattern": {
    "field": "pattern",
    "keys": [
      "representative_bias"
    ],
    "values": {
      "sustained_signal": [
        "resorption_bias"
      ],
      "intermittent_signal": [
        "formation_bias"
      ]
    }
  },
  "calcium.vitd_activation": {
    "field": "stage",
    "keys": [
      "site",
      "product"
    ],
    "values": {
      "cutaneous_precursor": [
        "skin",
        "cholecalciferol"
      ],
      "cholecalciferol": [
        "liver",
        "25_hydroxyvitamin_d"
      ],
      "25_hydroxyvitamin_d": [
        "kidney",
        "1_25_dihydroxyvitamin_d"
      ]
    }
  },
  "calcium.calcitriol_targets": {
    "field": "target",
    "keys": [
      "principal_response"
    ],
    "values": {
      "intestinal_calcium": [
        "absorption_increase"
      ],
      "intestinal_phosphate": [
        "absorption_increase"
      ],
      "renal_calcium": [
        "reabsorption_support"
      ],
      "bone": [
        "mineral_homeostasis_and_remodeling"
      ]
    }
  },
  "calcium.calcitriol_feedback": {
    "field": "factor",
    "keys": [
      "activation_tendency"
    ],
    "values": {
      "pth_increase": [
        "increase"
      ],
      "calcitriol_feedback_increase": [
        "decrease"
      ],
      "low_calcium_related_signal": [
        "increase"
      ]
    }
  },
  "calcium.calcitonin": {
    "field": "signal",
    "keys": [
      "principal_tendency"
    ],
    "values": {
      "calcium_increase": [
        "calcitonin_release_increase"
      ],
      "calcitonin_increase": [
        "osteoclast_activity_decrease"
      ]
    }
  },
  "adrenal.zone": {
    "field": "zone",
    "keys": [
      "principal_hormone"
    ],
    "values": {
      "glomerulosa": [
        "aldosterone"
      ],
      "fasciculata": [
        "cortisol"
      ],
      "reticularis": [
        "adrenal_androgens"
      ],
      "medulla": [
        "catecholamines"
      ]
    }
  },
  "adrenal.steroid_synthesis": {
    "field": "branch",
    "keys": [
      "shared_precursor",
      "major_product"
    ],
    "values": {
      "mineralocorticoid": [
        "cholesterol_pregnenolone",
        "aldosterone"
      ],
      "glucocorticoid": [
        "cholesterol_pregnenolone",
        "cortisol"
      ],
      "androgen": [
        "cholesterol_pregnenolone",
        "dhea_and_other_precursors"
      ]
    }
  },
  "adrenal.cortisol_effect": {
    "field": "system",
    "keys": [
      "representative_action"
    ],
    "values": {
      "hepatic_glucose": [
        "gluconeogenesis_increase"
      ],
      "peripheral_protein": [
        "context_dependent_protein_turnover"
      ],
      "vascular": [
        "permissive_support_of_catecholamine_response"
      ],
      "immune": [
        "inflammatory_response_modulation"
      ],
      "stress": [
        "supports_integrated_stress_response"
      ]
    }
  },
  "adrenal.hpa_feedback": {
    "field": "cortisol_signal",
    "keys": [
      "crh_tendency",
      "acth_tendency"
    ],
    "values": {
      "increase": [
        "decrease",
        "decrease"
      ],
      "decrease": [
        "increase",
        "increase"
      ]
    }
  },
  "adrenal.aldosterone_action": {
    "field": "process",
    "keys": [
      "tendency"
    ],
    "values": {
      "sodium_reabsorption": [
        "increase"
      ],
      "potassium_secretion": [
        "increase"
      ]
    }
  },
  "adrenal.aldosterone_control": {
    "field": "stimulus",
    "keys": [
      "tendency"
    ],
    "values": {
      "angiotensin_ii_increase": [
        "increase"
      ],
      "extracellular_potassium_increase": [
        "increase"
      ],
      "acth_acute_signal": [
        "transient_increase_possible"
      ]
    }
  },
  "adrenal.medulla_activation": {
    "field": "input",
    "keys": [
      "representative_effect"
    ],
    "values": {
      "sympathetic_preganglionic": [
        "catecholamine_release_increase"
      ],
      "cortical_cortisol_signal": [
        "supports_epinephrine_synthesis"
      ]
    }
  },
  "adrenal.stress_comparison": {
    "field": "network",
    "keys": [
      "principal_output",
      "typical_time_course"
    ],
    "values": {
      "sympathoadrenal": [
        "catecholamines",
        "rapid"
      ],
      "hpa": [
        "cortisol",
        "relatively_slower_and_sustained"
      ]
    }
  },
  "islet.cell_type": {
    "field": "cell",
    "keys": [
      "hormone"
    ],
    "values": {
      "alpha": [
        "glucagon"
      ],
      "beta": [
        "insulin"
      ],
      "delta": [
        "somatostatin"
      ],
      "pp": [
        "pancreatic_polypeptide"
      ]
    }
  },
  "islet.insulin_processing": {
    "field": "stage",
    "keys": [
      "next_product"
    ],
    "values": {
      "preproinsulin": [
        "proinsulin"
      ],
      "proinsulin": [
        "insulin_and_c_peptide"
      ]
    }
  },
  "islet.insulin_signaling": {
    "field": "branch",
    "keys": [
      "principal_endpoint"
    ],
    "values": {
      "pi3k_akt": [
        "metabolic_signaling_and_glut4_trafficking"
      ],
      "mapk": [
        "growth_related_gene_regulation"
      ]
    }
  },
  "islet.insulin_action": {
    "field": "target",
    "keys": [
      "principal_tendency"
    ],
    "values": {
      "muscle_glut4": [
        "membrane_transport_increase"
      ],
      "adipose_glut4": [
        "membrane_transport_increase"
      ],
      "hepatic_gluconeogenesis": [
        "decrease"
      ],
      "hepatic_glycogen_synthesis": [
        "increase"
      ],
      "adipose_lipolysis": [
        "decrease"
      ],
      "protein_synthesis": [
        "increase"
      ]
    }
  },
  "islet.beta_glucose_path": {
    "field": "stage",
    "keys": [
      "next_event"
    ],
    "values": {
      "glucose_metabolism": [
        "atp_adp_ratio_increase"
      ],
      "atp_adp_ratio_increase": [
        "katp_closure"
      ],
      "katp_closure": [
        "potassium_efflux_decrease"
      ],
      "potassium_efflux_decrease": [
        "membrane_depolarization"
      ],
      "membrane_depolarization": [
        "voltage_gated_calcium_channel_opening"
      ],
      "voltage_gated_calcium_channel_opening": [
        "calcium_influx"
      ],
      "calcium_influx": [
        "insulin_granule_exocytosis"
      ]
    }
  },
  "islet.biphasic": {
    "field": "phase",
    "keys": [
      "principal_feature"
    ],
    "values": {
      "first": [
        "rapid_release_of_readily_releasable_pool"
      ],
      "second": [
        "sustained_recruitment_and_release"
      ]
    }
  },
  "islet.insulin_regulation": {
    "field": "factor",
    "keys": [
      "insulin_tendency"
    ],
    "values": {
      "glucose_increase": [
        "increase"
      ],
      "amino_acid_signal": [
        "increase"
      ],
      "incretin_with_glucose": [
        "increase"
      ],
      "somatostatin": [
        "decrease"
      ],
      "alpha2_adrenergic": [
        "decrease"
      ],
      "vagal_cholinergic": [
        "increase"
      ]
    }
  },
  "islet.glucagon_action": {
    "field": "target",
    "keys": [
      "tendency"
    ],
    "values": {
      "hepatic_glycogenolysis": [
        "increase"
      ],
      "hepatic_gluconeogenesis": [
        "increase"
      ],
      "hepatic_glycogen_synthesis": [
        "decrease"
      ]
    }
  },
  "islet.glucagon_regulation": {
    "field": "factor",
    "keys": [
      "glucagon_tendency"
    ],
    "values": {
      "glucose_signal_decrease": [
        "increase"
      ],
      "glucose_signal_increase": [
        "decrease"
      ],
      "amino_acids": [
        "increase"
      ],
      "local_insulin_direct": [
        "decrease"
      ],
      "somatostatin": [
        "decrease"
      ],
      "beta_adrenergic": [
        "increase"
      ]
    }
  },
  "islet.glucose_hormone": {
    "field": "hormone",
    "keys": [
      "representative_glycemic_tendency"
    ],
    "values": {
      "insulin": [
        "lower"
      ],
      "glucagon": [
        "raise"
      ],
      "epinephrine": [
        "raise"
      ],
      "glucocorticoid": [
        "raise"
      ]
    }
  },
  "islet.secretion_feedback": {
    "field": "glucose_signal",
    "keys": [
      "insulin_tendency",
      "glucagon_tendency"
    ],
    "values": {
      "increase": [
        "increase",
        "decrease"
      ],
      "decrease": [
        "decrease",
        "increase"
      ]
    }
  },
  "tissue.eicosanoid_path": {
    "field": "stage",
    "keys": [
      "product"
    ],
    "values": {
      "membrane_phospholipid": [
        "arachidonic_acid"
      ],
      "arachidonic_acid_via_cox": [
        "pgg2_pgh2"
      ],
      "pgh2_via_prostacyclin_synthase": [
        "pgi2"
      ],
      "pgh2_via_thromboxane_synthase": [
        "txa2"
      ],
      "pgh2_via_other_synthases": [
        "other_prostaglandins"
      ]
    }
  },
  "tissue.adipokines": {
    "field": "hormone",
    "keys": [
      "representative_signal"
    ],
    "values": {
      "leptin": [
        "energy_store_related_signaling_to_central_networks"
      ],
      "adiponectin": [
        "adipor_ampk_related_metabolic_signaling"
      ]
    }
  },
  "tissue.musculoskeletal": {
    "field": "factor",
    "keys": [
      "source",
      "representative_role"
    ],
    "values": {
      "myostatin": [
        "skeletal_muscle",
        "muscle_growth_regulation"
      ],
      "fgf23": [
        "bone_cells",
        "phosphate_homeostasis"
      ],
      "osteocalcin": [
        "bone_cells",
        "bone_matrix_and_research_signaling"
      ]
    }
  },
  "tissue.organ_origin": {
    "field": "organ",
    "keys": [
      "representative_signal"
    ],
    "values": {
      "heart": [
        "natriuretic_peptides"
      ],
      "liver": [
        "igf1"
      ],
      "kidney": [
        "epo_renin_calcitriol"
      ]
    }
  }
}
''')

def main():
    chapter=run("chapter","11");entries=chapter["entries"]
    assert chapter["structured_entries"]==205 and chapter["executable_rules"]==66
    byid={e["id"]:e for e in entries}; assert len(byid)==205
    assert len({e["source"]["section"] for e in entries})==7
    assert all(all(p in byid for p in e["prerequisites"]) for e in entries)
    for e in entries:
        s=e["source"]
        assert 4678<=s["line_start"]<=s["line_end"]<=5225
        assert s["printed_pages"]==[p-23 for p in s["pdf_pages"]]
        assert all(360<=p<=405 for p in s["pdf_pages"])
        if "executable_rule" in e:
            assert e["status"]=="pdf_visual_checked" and s["visual_checked_pdf_pages"]
            assert set(s["visual_checked_pdf_pages"])<=set(s["pdf_pages"])
    for rule,case in LOOKUPS.items():
        field=case["field"]
        for key,val in case["values"].items():
            ev(rule,{field:key},expected=dict(zip(case["keys"],val)))
        ev(rule,{},"missing_input");ev(rule,{field:None},"missing_input")
        for bad in ["invalid_case",True,5,[],{}]:
            reject(rule,{field:bad})
        reject(rule,{field:next(iter(case["values"])),"unexpected":1})
    # Independent exact integer arithmetic and guard / boundary values.
    quantities=[None,-BIG-1,-1,0,1,2,7,100,BIG]
    fractions=[None,-1,0,1,300,5000,9999,10000,10001,BIG]
    exercise("general.binding_partition","ideal_known_partition total_arbitrary_units bound_basis_points",[TRI,quantities,fractions],lambda a,b:a<0 or not 0<=b<=10000,lambda a,b:dict(bound_numerator=a*b,free_numerator=a*(10000-b),denominator=10000,unit="arbitrary_units"))
    exercise("general.signal_gain","same_counting_model input_count output_count",[TRI,quantities,quantities],lambda a,b:a<=0 or b<0,lambda a,b:frac(b,a,"dimensionless"))
    exercise("thyroid.nis_stoichiometry","ideal_two_na_one_i_cycle cycles",[TRI,quantities],lambda a:a<0,lambda a:dict(sodium_count=2*a,iodide_count=a,net_positive_elementary_charges=a))
    exercise("thyroid.iodine_bookkeeping","ideal_molecular_count t3_count t4_count",[TRI,quantities,quantities],lambda a,b:a<0 or b<0,lambda a,b:dict(iodine_atom_count=3*a+4*b))
    exercise("islet.c_peptide_count","complete_ideal_processing proinsulin_count",[TRI,quantities],lambda a:a<0,lambda a:dict(insulin_molecules=a,c_peptide_molecules=a))
    ev("general.binding_partition",{"ideal_known_partition":True,"total_arbitrary_units":BIG,"bound_basis_points":9999},expected=dict(bound_numerator=BIG*9999,free_numerator=BIG,denominator=10000,unit="arbitrary_units"))
    ev("general.signal_gain",{"same_counting_model":True,"input_count":5,"output_count":35},expected=frac(35,5,"dimensionless"))
    ev("thyroid.nis_stoichiometry",{"ideal_two_na_one_i_cycle":True,"cycles":3},expected={"sodium_count":6,"iodide_count":3,"net_positive_elementary_charges":3})
    ev("thyroid.iodine_bookkeeping",{"ideal_molecular_count":True,"t3_count":2,"t4_count":5},expected={"iodine_atom_count":26})
    for rule,field in [("general.binding_partition","bound_basis_points"),("general.signal_gain","input_count"),("thyroid.nis_stoichiometry","cycles"),("thyroid.iodine_bookkeeping","t3_count"),("islet.c_peptide_count","proinsulin_count")]:
        for bad in ["1",1.5,True,BIG+1,-BIG-2]:reject(rule,{field:bad})
        reject(rule,{"unknown":1});ev(rule,{},status="missing_input")
    assert RULES=={e["id"] for e in entries if e.get("executable_rule")}
    assert run("outline","11")["structured_entries"]==205
    assert run("audit","11")["source_line_range"]==[4678,5225]
    assert len(run("corrections","11")["corrections"])==17
    subprocess.check_call(["python",str(ROOT/"tools/generate_endocrine_catalog.py"),"--check"])
    print(f"Chapter 11: {COUNT} rule cases, {REJECTED} rejected malformed inputs, {len(RULES)} rules, {len(entries)} source-linked concepts.")
if __name__=="__main__":main()
