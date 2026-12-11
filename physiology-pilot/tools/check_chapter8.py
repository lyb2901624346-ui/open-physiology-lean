#!/usr/bin/env python3
"""Chapter 8: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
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
    r=run("evaluate","renal."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==8
    assert 236<=r["source"]["pdf_page"]<=264 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("renal."+rule)
def reject(rule,data):
    p=subprocess.run([str(CLI),"evaluate","renal."+rule,json.dumps(data)],capture_output=True)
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
  "anatomy.nephron_type": {
    "field": "kind",
    "keys": [
      "location",
      "loop_length",
      "efferent_capillary_system",
      "principal_role"
    ],
    "values": {
      "cortical": [
        "outer_cortex",
        "short",
        "peritubular",
        "bulk_reabsorption"
      ],
      "juxtamedullary": [
        "near_corticomedullary_border",
        "long",
        "peritubular_and_vasa_recta",
        "medullary_gradient"
      ]
    }
  },
  "anatomy.jga": {
    "field": "cell",
    "keys": [
      "location",
      "function"
    ],
    "values": {
      "granular": [
        "afferent_arteriole_wall",
        "renin_release"
      ],
      "macula_densa": [
        "distal_tubule_at_vascular_pole",
        "tubular_NaCl_sensing"
      ],
      "extraglomerular_mesangial": [
        "between_arterioles_and_macula_densa",
        "local_signaling_and_support"
      ]
    }
  },
  "anatomy.filter_layer": {
    "field": "layer",
    "keys": [
      "structure",
      "principal_selective_feature"
    ],
    "values": {
      "endothelium": [
        "fenestrated_endothelium",
        "cells_and_macromolecules_barrier"
      ],
      "basement_membrane": [
        "glomerular_basement_membrane",
        "size_and_charge_selectivity"
      ],
      "podocyte": [
        "interdigitating_foot_processes_slit_diaphragm",
        "macromolecular_barrier"
      ]
    }
  },
  "filtration.myogenic": {
    "field": "change",
    "keys": [
      "afferent_tone",
      "tendency"
    ],
    "values": {
      "increase": [
        "increase",
        "buffer_flow_increase"
      ],
      "decrease": [
        "decrease",
        "buffer_flow_decrease"
      ]
    }
  },
  "filtration.tgf": {
    "field": "signal",
    "keys": [
      "afferent_resistance",
      "renin_release"
    ],
    "values": {
      "low_nacl_delivery": [
        "decrease",
        "increase"
      ],
      "high_nacl_delivery": [
        "increase",
        "decrease"
      ]
    }
  },
  "filtration.factor": {
    "field": "factor",
    "keys": [
      "gfr_tendency",
      "explanation"
    ],
    "values": {
      "glomerular_pressure_increase": [
        "increase",
        "higher_filtration_drive"
      ],
      "capsular_pressure_increase": [
        "decrease",
        "higher_opposing_pressure"
      ],
      "plasma_oncotic_pressure_increase": [
        "decrease",
        "higher_opposing_pressure"
      ],
      "kf_decrease": [
        "decrease",
        "less_effective_surface_or_permeability"
      ],
      "afferent_constriction": [
        "decrease",
        "lower_glomerular_pressure_and_flow"
      ],
      "moderate_efferent_constriction": [
        "increase_possible",
        "higher_glomerular_pressure"
      ],
      "plasma_flow_increase": [
        "increase_tendency",
        "slower_oncotic_pressure_rise_along_capillary"
      ]
    }
  },
  "tubule.transport_path": {
    "field": "path",
    "keys": [
      "route",
      "driving_force"
    ],
    "values": {
      "primary_active": [
        "membrane_pump",
        "ATP_hydrolysis"
      ],
      "secondary_active": [
        "coupled_transporter",
        "other_solute_electrochemical_gradient"
      ],
      "passive_solute": [
        "channel_carrier_or_paracellular",
        "electrochemical_gradient"
      ],
      "water": [
        "aquaporin_or_paracellular",
        "osmotic_gradient"
      ],
      "protein_endocytosis": [
        "vesicular_uptake",
        "energy_dependent"
      ]
    }
  },
  "tubule.proximal_region": {
    "field": "region",
    "keys": [
      "principal_solute_route",
      "water_behavior"
    ],
    "values": {
      "early": [
        "Na_H_exchange_and_Na_nutrient_cotransport",
        "near_isosmotic_reabsorption"
      ],
      "late": [
        "NaCl_transcellular_and_paracellular",
        "near_isosmotic_reabsorption"
      ]
    }
  },
  "tubule.segment_profile": {
    "field": "segment",
    "keys": [
      "water_permeability",
      "salt_transport",
      "urea_behavior"
    ],
    "values": {
      "proximal": [
        "high_AQP1",
        "bulk_reabsorption",
        "partial_reabsorption"
      ],
      "thin_descending": [
        "high_AQP1",
        "relatively_low_NaCl_permeability",
        "UT_A2_entry_from_medulla"
      ],
      "thin_ascending": [
        "low",
        "passive_NaCl_exit",
        "low_permeability"
      ],
      "thick_ascending": [
        "low",
        "NKCC2_active_NaCl_reabsorption",
        "low_permeability"
      ],
      "early_distal": [
        "low",
        "NCC_NaCl_reabsorption",
        "low_permeability"
      ],
      "cortical_outer_medullary_collecting": [
        "ADH_dependent",
        "ENaC_Na_reabsorption",
        "low_permeability"
      ],
      "inner_medullary_collecting": [
        "ADH_dependent",
        "Na_reabsorption",
        "UT_A1_A3_high_when_ADH"
      ]
    }
  },
  "tubule.transporter_site": {
    "field": "transporter",
    "keys": [
      "site",
      "membrane",
      "principal_transport"
    ],
    "values": {
      "nhe": [
        "proximal_tubule",
        "apical",
        "Na_in_H_out"
      ],
      "aqp1": [
        "proximal_and_thin_descending",
        "apical_and_basolateral",
        "water"
      ],
      "nkcc2": [
        "thick_ascending_limb",
        "apical",
        "Na_K_2Cl_in"
      ],
      "ncc": [
        "early_distal_tubule",
        "apical",
        "Na_Cl_in"
      ],
      "enac": [
        "collecting_principal_cell",
        "apical",
        "Na_in"
      ],
      "romk": [
        "thick_ascending_and_collecting_principal",
        "apical",
        "K_to_lumen"
      ],
      "aqp2": [
        "collecting_principal_cell",
        "apical_regulated",
        "water"
      ],
      "aqp3_4": [
        "collecting_principal_cell",
        "basolateral",
        "water"
      ],
      "na_k_atpase": [
        "tubular_epithelium",
        "basolateral",
        "Na_out_K_in"
      ],
      "h_atpase": [
        "type_a_intercalated_cell",
        "apical",
        "H_to_lumen"
      ],
      "h_k_atpase": [
        "type_a_intercalated_cell",
        "apical",
        "H_to_lumen_K_in"
      ]
    }
  },
  "tubule.collecting_cell": {
    "field": "cell",
    "keys": [
      "principal_reabsorption",
      "principal_secretion"
    ],
    "values": {
      "principal": [
        "Na_water_regulated",
        "K"
      ],
      "type_a_intercalated": [
        "bicarbonate_to_blood_K_reabsorption",
        "H"
      ]
    }
  },
  "tubule.glucose_site": {
    "field": "region",
    "keys": [
      "apical_transporter",
      "typical_share"
    ],
    "values": {
      "s1_s2": [
        "SGLT2",
        "about_90_percent"
      ],
      "s3": [
        "SGLT1",
        "remaining_filtered_glucose"
      ]
    }
  },
  "tubule.acid_step": {
    "field": "step",
    "keys": [
      "mechanism",
      "direction"
    ],
    "values": {
      "apical_h_secretion": [
        "Na_H_exchange",
        "H_to_lumen"
      ],
      "luminal_bicarbonate_conversion": [
        "carbonic_anhydrase",
        "HCO3_to_CO2_and_water"
      ],
      "co2_diffusion": [
        "passive_diffusion",
        "CO2_to_cell"
      ],
      "intracellular_reaction": [
        "carbonic_anhydrase",
        "H_and_HCO3_formation"
      ],
      "basolateral_bicarbonate_exit": [
        "coupled_transport",
        "HCO3_to_interstitium"
      ]
    }
  },
  "tubule.acid_buffer": {
    "field": "buffer",
    "keys": [
      "reaction_product"
    ],
    "values": {
      "bicarbonate": [
        "CO2_and_water"
      ],
      "phosphate": [
        "H2PO4_minus"
      ],
      "ammonia": [
        "NH4_plus"
      ]
    }
  },
  "tubule.k_secretion": {
    "field": "factor",
    "keys": [
      "secretion_tendency",
      "reason"
    ],
    "values": {
      "higher_distal_flow": [
        "increase",
        "luminal_K_removed"
      ],
      "more_negative_lumen": [
        "increase",
        "electrical_gradient_for_K"
      ],
      "enac_inhibition": [
        "decrease",
        "less_lumen_negative_potential"
      ],
      "aldosterone_increase": [
        "increase",
        "Na_transport_and_K_gradient"
      ]
    }
  },
  "tubule.urea_recycling": {
    "field": "stage",
    "keys": [
      "next_location",
      "mechanism"
    ],
    "values": {
      "inner_collecting_lumen": [
        "inner_medullary_interstitium",
        "UT_A1_A3"
      ],
      "inner_medullary_interstitium": [
        "thin_descending_lumen",
        "UT_A2"
      ],
      "thin_descending_lumen": [
        "distal_segments_to_collecting",
        "tubular_flow"
      ]
    }
  },
  "tubule.inhibition_site": {
    "field": "target",
    "keys": [
      "principal_site",
      "direct_effect"
    ],
    "values": {
      "nkcc2": [
        "thick_ascending_limb",
        "reduce_NaCl_reabsorption"
      ],
      "ncc": [
        "early_distal_tubule",
        "reduce_NaCl_reabsorption"
      ],
      "enac": [
        "collecting_principal_cell",
        "reduce_Na_entry_and_lumen_negative_potential"
      ],
      "carbonic_anhydrase": [
        "proximal_tubule",
        "reduce_bicarbonate_reclamation"
      ],
      "sglt2": [
        "early_proximal_tubule",
        "reduce_glucose_reabsorption"
      ]
    }
  },
  "concentration.countercurrent": {
    "field": "system",
    "keys": [
      "principal_role",
      "mechanism"
    ],
    "values": {
      "loop_of_henle": [
        "establish_gradient",
        "different_water_salt_permeability_and_opposite_flow"
      ],
      "vasa_recta": [
        "preserve_gradient",
        "passive_countercurrent_exchange"
      ],
      "urea_recycling": [
        "support_inner_medullary_gradient",
        "urea_accumulation"
      ],
      "collecting_duct": [
        "use_gradient",
        "ADH_regulated_water_permeability"
      ]
    }
  },
  "concentration.vasa_recta": {
    "field": "limb",
    "keys": [
      "water_direction",
      "solute_direction"
    ],
    "values": {
      "descending": [
        "blood_to_interstitium",
        "interstitium_to_blood"
      ],
      "ascending": [
        "interstitium_to_blood",
        "blood_to_interstitium"
      ]
    }
  },
  "concentration.gradient_factor": {
    "field": "factor",
    "keys": [
      "gradient_or_concentration_tendency"
    ],
    "values": {
      "nkcc2_impairment": [
        "gradient_decrease"
      ],
      "less_urea_recycling": [
        "inner_medullary_gradient_decrease"
      ],
      "excess_medullary_blood_flow": [
        "gradient_washout"
      ],
      "markedly_reduced_medullary_oxygen_delivery": [
        "transport_impairment_possible"
      ],
      "long_loop_intact": [
        "stronger_gradient_capacity"
      ]
    }
  },
  "regulation.sympathetic": {
    "field": "target",
    "keys": [
      "receptor",
      "effect"
    ],
    "values": {
      "renal_vascular_smooth_muscle": [
        "alpha",
        "vasoconstriction"
      ],
      "granular_cell": [
        "beta",
        "renin_release_increase"
      ],
      "proximal_tubule": [
        "alpha1",
        "Na_water_reabsorption_increase"
      ]
    }
  },
  "regulation.adh_receptor": {
    "field": "receptor",
    "keys": [
      "site",
      "effect"
    ],
    "values": {
      "v1": [
        "vascular_smooth_muscle",
        "vasoconstriction"
      ],
      "v2": [
        "collecting_principal_basolateral",
        "AQP2_membrane_insertion"
      ]
    }
  },
  "regulation.adh_signal": {
    "field": "signal",
    "keys": [
      "adh_tendency",
      "mechanism"
    ],
    "values": {
      "effective_osmolality_increase": [
        "increase",
        "osmoreceptor"
      ],
      "effective_osmolality_decrease": [
        "decrease",
        "osmoreceptor"
      ],
      "effective_circulating_volume_decrease": [
        "increase",
        "reduced_baroreceptor_inhibition"
      ],
      "effective_circulating_volume_increase": [
        "decrease",
        "baroreceptor_inhibition"
      ],
      "nausea": [
        "increase",
        "nonosmotic_signal"
      ]
    }
  },
  "regulation.raas_step": {
    "field": "step",
    "keys": [
      "mediator",
      "product"
    ],
    "values": {
      "angiotensinogen_to_i": [
        "renin",
        "angiotensin_I"
      ],
      "angiotensin_i_to_ii": [
        "ACE",
        "angiotensin_II"
      ],
      "adrenal_response": [
        "angiotensin_II",
        "aldosterone"
      ]
    }
  },
  "regulation.renin_trigger": {
    "field": "trigger",
    "keys": [
      "renin_tendency",
      "pathway"
    ],
    "values": {
      "low_renal_perfusion": [
        "increase",
        "afferent_wall_stretch_decrease"
      ],
      "low_macula_nacl": [
        "increase",
        "macula_densa_signal"
      ],
      "beta_sympathetic": [
        "increase",
        "granular_cell_beta_receptor"
      ],
      "angiotensin_ii_feedback": [
        "decrease",
        "negative_feedback"
      ]
    }
  },
  "regulation.angiotensin": {
    "field": "context",
    "keys": [
      "principal_effect"
    ],
    "values": {
      "proximal_tubule": [
        "Na_reabsorption_increase"
      ],
      "physiologic_lower_concentration": [
        "preferential_efferent_constriction_GFR_preservation"
      ],
      "high_concentration": [
        "afferent_constriction_and_Kf_reduction_possible"
      ],
      "adrenal_cortex": [
        "aldosterone_release"
      ]
    }
  },
  "regulation.aldosterone": {
    "field": "target",
    "keys": [
      "effect"
    ],
    "values": {
      "enac": [
        "increase_apical_Na_entry"
      ],
      "na_k_atpase": [
        "increase_basolateral_Na_export_K_uptake"
      ],
      "metabolic_enzymes": [
        "support_ATP_generation"
      ],
      "distal_potassium": [
        "promote_secretion"
      ]
    }
  },
  "regulation.anp": {
    "field": "target",
    "keys": [
      "effect"
    ],
    "values": {
      "glomerulus": [
        "GFR_increase_tendency"
      ],
      "collecting_duct": [
        "Na_reabsorption_decrease"
      ],
      "renin": [
        "release_inhibition"
      ],
      "aldosterone": [
        "release_inhibition"
      ],
      "adh": [
        "release_inhibition"
      ]
    }
  },
  "regulation.local_mediator": {
    "field": "mediator",
    "keys": [
      "renal_vascular_tendency"
    ],
    "values": {
      "no": [
        "dilation"
      ],
      "pge2": [
        "dilation"
      ],
      "pgi2": [
        "dilation"
      ],
      "bradykinin": [
        "dilation"
      ],
      "adenosine": [
        "afferent_constriction"
      ]
    }
  },
  "regulation.homeostasis": {
    "field": "signal",
    "keys": [
      "principal_response"
    ],
    "values": {
      "plasma_K_increase": [
        "aldosterone_release_increase"
      ],
      "plasma_Ca_decrease": [
        "PTH_release_increase"
      ],
      "pth_increase": [
        "distal_Ca_reabsorption_increase"
      ],
      "sustained_acid_load": [
        "renal_ammoniagenesis_and_acid_excretion_increase"
      ]
    }
  },
  "clearance.marker": {
    "field": "marker",
    "keys": [
      "principal_use",
      "limitation"
    ],
    "values": {
      "inulin": [
        "ideal_GFR_marker",
        "free_filtered_no_tubular_net_transport"
      ],
      "creatinine": [
        "approximate_GFR_marker",
        "tubular_handling_and_production_variation"
      ],
      "pah": [
        "effective_RPF_marker",
        "incomplete_extraction"
      ]
    }
  },
  "micturition.nerve": {
    "field": "nerve",
    "keys": [
      "division",
      "detrusor",
      "outlet"
    ],
    "values": {
      "pelvic": [
        "parasympathetic",
        "contracts",
        "internal_sphincter_relaxation"
      ],
      "hypogastric": [
        "sympathetic",
        "relaxes",
        "internal_outlet_contraction"
      ],
      "pudendal": [
        "somatic",
        "not_primary_target",
        "external_sphincter_contraction"
      ]
    }
  },
  "micturition.phase": {
    "field": "phase",
    "keys": [
      "detrusor",
      "outlet",
      "pelvic_sympathetic_somatic"
    ],
    "values": {
      "storage": [
        "relaxed",
        "closed",
        "pelvic_low_hypogastric_pudendal_active"
      ],
      "voiding": [
        "contracted",
        "open",
        "pelvic_active_hypogastric_pudendal_inhibited"
      ]
    }
  },
  "micturition.reflex_step": {
    "field": "step",
    "keys": [
      "next_signal"
    ],
    "values": {
      "wall_stretch": [
        "pelvic_afferent"
      ],
      "pelvic_afferent": [
        "sacral_and_higher_centers"
      ],
      "sacral_and_higher_centers": [
        "pelvic_efferent_and_outlet_coordination"
      ],
      "pelvic_efferent_and_outlet_coordination": [
        "detrusor_contraction_and_outlet_relaxation"
      ],
      "urethral_flow": [
        "positive_feedback_to_sacral_center"
      ]
    }
  }
}
''')

def checks():
    for rule,spec in LOOKUPS.items():
        f=spec["field"]
        for value,out in spec["values"].items():ev(rule,{f:value},expected=dict(zip(spec["keys"],out)))
        ev(rule,{f:None},"missing_input");ev(rule,{},"missing_input")
        reject(rule,{f:"unknown"});reject(rule,{f:2})
        reject(rule,{f:next(iter(spec["values"])),"unknown":1})
    ns=[None,-1,0,1,125,BIG]
    for vals in [(45000,0,25000,10000),(35000,0,25000,10000),(30000,0,25000,10000),(45000,5000,25000,10000),(BIG,BIG,0,0),(0,0,BIG,BIG),(0,0,0,0),*(tuple(None if j==i else x for j,x in enumerate((45000,0,25000,10000))) for i in range(4)),*(tuple(-1 if j==i else x for j,x in enumerate((45000,0,25000,10000))) for i in range(4))]:
        for guard in TRI:
            data=dict(zip(["same_local_starling_model","capillary_mmmhg","capsular_oncotic_mmmhg","plasma_oncotic_mmmhg","capsular_mmmhg"],(guard,*vals)))
            status="outside_model" if guard is False else "missing_input" if guard is None or None in vals else "invalid_input" if min(vals)<0 else "ok"
            ev("filtration.efp",data,status,dict(effective_mmmhg=vals[0]+vals[1]-vals[2]-vals[3]) if status=="ok" else None)
    exercise("filtration.gfr_kf","mean_efp_kf_model kf_ul_min_mmhg mean_efp_mmmhg",[TRI,[None,-1,0,12500,BIG],[None,-1,0,10000,BIG]],lambda a,b:min(a,b)<0,lambda a,b:frac(a*b,1000000))
    exercise("filtration.ff","same_renal_interval gfr_ml_min rpf_ml_min",[TRI,ns,[None,-1,0,1,125,660,BIG]],lambda g,p:g<0 or p<=0 or g>p,lambda g,p:frac(100*g,p,"percent"))
    exercise("filtration.volume_interval","constant_gfr_model gfr_ml_min duration_min",[TRI,ns,[None,-1,0,1,1440,BIG]],lambda g,t:min(g,t)<0,lambda g,t:dict(filtered_ml=g*t))
    H=[None,-1,0,4500,9999,10000,10001,BIG]
    exercise("filtration.rpf","same_flow_hematocrit_model rbf_ml_min hematocrit_bp",[TRI,[None,-1,0,1200,BIG],H],lambda r,h:r<0 or not 0<=h<10000,lambda r,h:frac(r*(10000-h),10000))
    exercise("tubule.excretion_balance","steady_mass_balance filtered_ug_min reabsorbed_ug_min secreted_ug_min",[TRI,[None,-1,0,100,BIG],[None,-1,0,80,100,BIG],[None,-1,0,20,BIG]],lambda f,r,s:min(f,r,s)<0 or r>f+s,lambda f,r,s:dict(excreted_ug_min=f-r+s))
    exercise("tubule.filtered_load","freely_filterable_solute gfr_ml_min plasma_ug_ml",[TRI,ns,[None,-1,0,1000,BIG]],lambda g,p:min(g,p)<0,lambda g,p:dict(filtered_ug_min=g*p))
    exercise("tubule.glucose_tm","ideal_saturation_no_splay filtered_ug_min tm_ug_min",[TRI,[None,-1,0,100000,375000,400000,BIG],[None,-1,0,375000,BIG]],lambda f,t:min(f,t)<0,lambda f,t:dict(reabsorbed_ug_min=min(f,t),excreted_ug_min=max(f-t,0)))
    exercise("tubule.nkcc2_stoich","ideal_coupled_events events",[TRI,ns],lambda n:n<0,lambda n:dict(sodium_count=n,potassium_count=n,chloride_count=2*n))
    exercise("tubule.ammonium_stoich","ideal_glutamine_metabolism glutamine_units",[TRI,ns],lambda n:n<0,lambda n:dict(ammonium_units=2*n,bicarbonate_units=2*n))
    exercise("tubule.proximal_fraction","constant_fraction_model filtered_ug_min",[TRI,ns],lambda n:n<0,lambda n:dict(minimum_numerator=65*n,maximum_numerator=70*n,denominator=100,unit="microgram_per_min"))
    exercise("clearance.rate","same_concentration_units_interval urine_concentration plasma_concentration urine_flow_ul_min",[TRI,[None,-1,0,125,BIG],[None,-1,0,1,BIG],[None,-1,0,1000,BIG]],lambda u,p,v:u<0 or p<=0 or v<0,lambda u,p,v:frac(u*v,p*1000))
    # Timed collections: check all missing/negative fields, zero denominator, equivalence to steady flow and extremes.
    for vals in [(125,1,1440,1440),(125,1,0,1440),(0,1,1440,1440),(BIG,BIG,BIG,BIG),(125,1,1440,0),(125,0,1440,1440),*(tuple(None if j==i else x for j,x in enumerate((125,1,1440,1440))) for i in range(4)),*(tuple(-1 if j==i else x for j,x in enumerate((125,1,1440,1440))) for i in range(4))]:
        for c in TRI:
            data=dict(zip(["complete_timed_sample","urine_concentration","plasma_concentration","urine_volume_ml","duration_min"],(c,*vals)))
            status="outside_model" if c is False else "missing_input" if c is None or None in vals else "invalid_input" if min(vals[0],vals[2])<0 or vals[1]<=0 or vals[3]<=0 else "ok"
            ev("clearance.timed",data,status,frac(vals[0]*vals[2],vals[1]*vals[3]) if status=="ok" else None)
    exercise("clearance.pah_rpf","known_extraction_model pah_clearance_ml_min extraction_bp",[TRI,[None,-1,0,594,BIG],[None,-1,0,1,9000,10000,10001,BIG]],lambda c,e:c<0 or not 1<=e<=10000,lambda c,e:frac(10000*c,e))
    exercise("clearance.rbf","same_flow_hematocrit_model rpf_ml_min hematocrit_bp",[TRI,[None,-1,0,660,BIG],H],lambda r,h:r<0 or not 0<=h<10000,lambda r,h:frac(10000*r,10000-h))
    exercise("clearance.net_transport","freely_filtered_steady_model clearance_ul_min gfr_ul_min",[TRI,[None,-1,0,50000,125000,BIG],[None,-1,0,125000,BIG]],lambda c,g:min(c,g)<0,lambda c,g:dict(net_transport="net_reabsorption" if c<g else "net_secretion" if c>g else "no_net_transport"))
    exercise("clearance.osm_free_water","same_osmotic_basis urine_osmolality plasma_osmolality urine_flow_ul_min",[TRI,[None,-1,0,150,300,600,BIG],[None,-1,0,300,BIG],[None,-1,0,1000,BIG]],lambda u,p,v:u<0 or p<=0 or v<0,lambda u,p,v:dict(osm_clearance_numerator=u*v,free_water_numerator=(p-u)*v,denominator=1000*p,unit="mL_per_min"))
    exercise("concentration.osm_class","same_osmotic_basis urine_osmolality plasma_osmolality",[TRI,[None,-1,0,150,300,600,BIG],[None,-1,0,300,BIG]],lambda u,p:u<0 or p<=0,lambda u,p:dict(relative_osmolality="hypoosmotic" if u<p else "hyperosmotic" if u>p else "isoosmotic"))
    for g,p in it.product(TRI,TRI):
        status="missing_input" if None in (g,p) else "ok"
        ev("concentration.prerequisites",dict(medullary_gradient_present=g,collecting_water_permeable=p),status,dict(prerequisites_present=g and p) if status=="ok" else None)
    # Reproducible textbook example and sign checks.
    ev("filtration.efp",dict(same_local_starling_model=True,capillary_mmmhg=45000,capsular_oncotic_mmmhg=0,plasma_oncotic_mmmhg=25000,capsular_mmmhg=10000),expected=dict(effective_mmmhg=10000))
    ev("clearance.rate",dict(same_concentration_units_interval=True,urine_concentration=125,plasma_concentration=1,urine_flow_ul_min=1000),expected=frac(125000,1000))
    ev("clearance.pah_rpf",dict(known_extraction_model=True,pah_clearance_ml_min=594,extraction_bp=9000),expected=frac(5940000,9000))
    ev("clearance.rbf",dict(same_flow_hematocrit_model=True,rpf_ml_min=660,hematocrit_bp=4500),expected=frac(6600000,5500))
    for u in (150,300,600):
        ev("clearance.osm_free_water",dict(same_osmotic_basis=True,urine_osmolality=u,plasma_osmolality=300,urine_flow_ul_min=1000),expected=dict(osm_clearance_numerator=u*1000,free_water_numerator=(300-u)*1000,denominator=300000,unit="mL_per_min"))
    for rule,data in [("filtration.efp",{"capillary_mmhg":45}),("filtration.ff",{"gfr_ml_min":"125"}),("tubule.nkcc2_stoich",{"events":1.5}),("clearance.rate",{"plasma_concentration":BIG+1}),("clearance.pah_rpf",{"known_extraction_model":"true"}),("concentration.prerequisites",{"medullary_gradient_present":1}),("tubule.segment_profile",{"segment":"distal"})]:reject(rule,data)
def catalog():
    ch=run("chapter","8")
    assert (ch["structured_entries"],ch["executable_rules"],ch["visual_checked_entries"],ch["pdf_text_aligned_entries"])==(190,53,174,16)
    a=run("audit","8");assert a["pdf_pages"]==[236,264] and a["printed_pages"]==[213,241]
    assert len(a["records"])==599 and len(a["possible_detached_symbol_lines"])==170 and sum(bool(x["candidate_pages"]) for x in a["records"])==326
    c=run("corrections","8");assert len(c["corrections"])==36
    assert {x["equation_number"] for x in c["corrections"] if x["kind"]=="missing_formula"}=={f"8-{i}" for i in range(2,13)}
    es=ch["entries"];ids={e["id"] for e in es}
    assert len(ids)==190 and {e["executable_rule"] for e in es if "executable_rule" in e}==RULES
    assert {e["id"] for e in run("outline","8")["concepts"]}==ids
    assert len({e["source"]["section"] for e in es})==7
    assert run("search","无溶质水清除率")["results"]
    for e in es:
        s=e["source"]
        assert 2957<=s["line_start"]<=s["line_end"]<=3555 and s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
        assert all(213<=p<=241 and p+23==q for p,q in zip(s["printed_pages"],s["pdf_pages"]))
        assert set(e["prerequisites"])<=ids
        if "executable_rule" in e:assert run("get",e["id"])==e and e["status"]=="pdf_visual_checked" and e["formalization"]["proofs"]
if __name__=="__main__":
    checks();catalog()
    print(f"Chapter 8 Rust-to-Lean rule cases passed: {COUNT}")
    print("Chapter coverage, provenance, correction ledger, exact signed arithmetic, strict inputs passed")
