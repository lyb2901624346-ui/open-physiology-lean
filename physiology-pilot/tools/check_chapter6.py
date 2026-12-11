#!/usr/bin/env python3
"""Digestive teaching models: exhaustive finite domains, arithmetic boundaries and source links."""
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
def run(*args): return json.loads(subprocess.check_output([str(CLI),*args],text=True))
def ev(rule,data,status="ok",expect=None):
    global COUNT
    r=run("evaluate","digestion."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==6, r
    assert 188<=r["source"]["pdf_page"]<=218 and r["source_review"]=="pdf_visual_checked"
    if expect is not None: assert all(r["result"][k]==v for k,v in expect.items()),(rule,data,expect,r)
    COUNT+=1
    RULES.add("digestion."+rule)
def reject(rule,data):
    p=subprocess.run([str(CLI),"evaluate","digestion."+rule,json.dumps(data)],capture_output=True)
    assert p.returncode!=0,(rule,data,p.stdout)

# Fixed reference fixtures; no runtime dependence on Lean source or catalog output.
LOOKUPS=json.loads('''
{
  "neural.plexus": {
    "field": "plexus",
    "keys": [
      "location",
      "principal_target"
    ],
    "values": {
      "myenteric": [
        "between_circular_longitudinal_muscle",
        "smooth_muscle_activity"
      ],
      "submucosal": [
        "submucosa",
        "gland_and_epithelial_function"
      ]
    }
  },
  "hormone.profile": {
    "field": "hormone",
    "keys": [
      "cell",
      "site",
      "stimulus",
      "principal_effect"
    ],
    "values": {
      "gastrin": [
        "G",
        "antrum_duodenum",
        "protein_products_vagal_signals_distension",
        "acid_pepsinogen_increase_emptying_delay"
      ],
      "cck": [
        "I",
        "upper_small_intestine",
        "protein_products_fatty_acids",
        "pancreatic_enzymes_gallbladder_contraction"
      ],
      "secretin": [
        "S",
        "upper_small_intestine",
        "acid_fatty_acids",
        "bicarbonate_rich_pancreatic_biliary_secretion"
      ],
      "gip": [
        "K",
        "upper_small_intestine",
        "glucose_fatty_acids_amino_acids",
        "insulin_increase_gastric_secretion_inhibition"
      ],
      "motilin": [
        "Mo",
        "small_intestine",
        "vagal_signals_acid_fat",
        "interdigestive_motility"
      ]
    }
  },
  "oral.saliva_control": {
    "field": "nerve",
    "keys": [
      "quantity",
      "consistency"
    ],
    "values": {
      "parasympathetic": [
        "more",
        "watery_low_solids"
      ],
      "sympathetic": [
        "less",
        "viscous_high_solids"
      ]
    }
  },
  "oral.swallow_phase": {
    "field": "phase",
    "keys": [
      "control",
      "event"
    ],
    "values": {
      "oral": [
        "voluntary",
        "tongue_propels_bolus_to_pharynx"
      ],
      "pharyngeal": [
        "reflex",
        "airway_protection_upper_esophageal_sphincter_relaxation"
      ],
      "esophageal": [
        "reflex",
        "peristalsis_lower_esophageal_sphincter_relaxation"
      ]
    }
  },
  "gastric.cell_product": {
    "field": "cell",
    "keys": [
      "product"
    ],
    "values": {
      "parietal": [
        "hydrochloric_acid_intrinsic_factor"
      ],
      "chief": [
        "pepsinogen"
      ],
      "surface_mucous": [
        "mucus_bicarbonate"
      ],
      "g": [
        "gastrin"
      ],
      "ecl": [
        "histamine"
      ],
      "d": [
        "somatostatin"
      ]
    }
  },
  "gastric.acid_transport": {
    "field": "site",
    "keys": [
      "mechanism",
      "direction"
    ],
    "values": {
      "apical_proton_pump": [
        "h_k_atpase",
        "h_to_lumen_k_to_cell"
      ],
      "basolateral_anion_exchanger": [
        "cl_hco3_exchange",
        "hco3_to_blood_cl_to_cell"
      ],
      "apical_chloride_channel": [
        "chloride_channel",
        "cl_to_lumen"
      ],
      "apical_potassium_channel": [
        "potassium_channel",
        "k_to_lumen"
      ]
    }
  },
  "gastric.acid_signaling": {
    "field": "signal",
    "keys": [
      "receptor",
      "principal_pathway",
      "effect"
    ],
    "values": {
      "acetylcholine": [
        "M3",
        "PLC_IP3_Ca_DG_PKC",
        "increase"
      ],
      "gastrin": [
        "CCKB",
        "PLC_IP3_Ca_DG_PKC",
        "increase"
      ],
      "histamine": [
        "H2",
        "Gs_AC_cAMP_PKA",
        "increase"
      ],
      "somatostatin": [
        "SST",
        "inhibitory_signaling",
        "decrease"
      ]
    }
  },
  "gastric.secretion_phase": {
    "field": "phase",
    "keys": [
      "approximate_percent",
      "primary_trigger",
      "regulation"
    ],
    "values": {
      "cephalic": [
        "30",
        "food_sensory_oral_stimuli",
        "vagal_reflex"
      ],
      "gastric": [
        "60",
        "gastric_distension_protein_products",
        "vagal_local_reflex_gastrin"
      ],
      "intestinal": [
        "10",
        "intestinal_mechanical_chemical_stimuli",
        "humoral"
      ]
    }
  },
  "gastric.emptying": {
    "field": "factor",
    "keys": [
      "tendency",
      "mechanism"
    ],
    "values": {
      "gastric_distension_neural": [
        "accelerate",
        "vagovagal_local_reflex"
      ],
      "gastrin": [
        "slow",
        "pyloric_contraction_net_effect"
      ],
      "duodenal_acid": [
        "slow",
        "enterogastric_reflex_hormones"
      ],
      "duodenal_fat": [
        "slow",
        "enterogastric_reflex_hormones"
      ],
      "duodenal_hypertonicity": [
        "slow",
        "enterogastric_reflex"
      ],
      "duodenal_distension": [
        "slow",
        "enterogastric_reflex"
      ]
    }
  },
  "motility.mmc_phase": {
    "field": "phase",
    "keys": [
      "electrical",
      "motility",
      "approximate_duration_min"
    ],
    "values": {
      "i": [
        "slow_waves_only",
        "quiescent",
        "45-60"
      ],
      "ii": [
        "irregular_spikes",
        "irregular_contractions",
        "30-45"
      ],
      "iii": [
        "spike_bursts",
        "regular_high_amplitude_contractions",
        "5-10"
      ],
      "iv": [
        "transition",
        "transition_to_phase_i",
        "about_5"
      ]
    }
  },
  "pancreas.cell_product": {
    "field": "cell",
    "keys": [
      "product"
    ],
    "values": {
      "duct": [
        "bicarbonate_rich_fluid"
      ],
      "acinar": [
        "digestive_enzymes"
      ]
    }
  },
  "pancreas.protease_activation": {
    "field": "zymogen",
    "keys": [
      "principal_activator",
      "active_enzyme"
    ],
    "values": {
      "trypsinogen": [
        "enteropeptidase_or_trypsin",
        "trypsin"
      ],
      "chymotrypsinogen": [
        "trypsin",
        "chymotrypsin"
      ],
      "procarboxypeptidase": [
        "trypsin",
        "carboxypeptidase"
      ]
    }
  },
  "pancreas.secretion_control": {
    "field": "signal",
    "keys": [
      "target",
      "dominant_secretion"
    ],
    "values": {
      "secretin": [
        "duct_cell",
        "water_bicarbonate"
      ],
      "cck": [
        "acinar_cell",
        "enzymes"
      ],
      "vagal": [
        "acinar_cell",
        "enzyme_rich"
      ]
    }
  },
  "enzymes.substrate": {
    "field": "enzyme",
    "keys": [
      "substrate",
      "products"
    ],
    "values": {
      "pancreatic_amylase": [
        "starch",
        "dextrins_maltose"
      ],
      "pancreatic_lipase": [
        "triacylglycerol",
        "fatty_acids_monoacylglycerol_glycerol"
      ],
      "trypsin": [
        "protein",
        "smaller_peptides"
      ],
      "chymotrypsin": [
        "protein",
        "smaller_peptides"
      ],
      "carboxypeptidase": [
        "peptides",
        "terminal_amino_acids"
      ],
      "cholesterol_esterase": [
        "cholesterol_ester",
        "free_cholesterol_fatty_acid"
      ],
      "phospholipase_a2": [
        "phospholipid",
        "lysophospholipid_fatty_acid"
      ]
    }
  },
  "bile.recirculation": {
    "field": "stage",
    "keys": [
      "next_stage"
    ],
    "values": {
      "liver_secretion": [
        "intestinal_lumen"
      ],
      "intestinal_lumen": [
        "ileal_absorption"
      ],
      "ileal_absorption": [
        "portal_blood"
      ],
      "portal_blood": [
        "liver_secretion"
      ]
    }
  },
  "motility.small_intestine": {
    "field": "motion",
    "keys": [
      "principal_function"
    ],
    "values": {
      "tonic": [
        "baseline_tone"
      ],
      "segmentation": [
        "mixing_and_mucosal_contact"
      ],
      "peristalsis": [
        "propulsion"
      ],
      "mmc": [
        "interdigestive_clearance"
      ]
    }
  },
  "motility.colon": {
    "field": "motion",
    "keys": [
      "principal_function"
    ],
    "values": {
      "haustral_shuttling": [
        "local_mixing_water_absorption"
      ],
      "segmental_propulsion": [
        "short_distance_propulsion"
      ],
      "multihaustral_propulsion": [
        "multi_segment_propulsion"
      ],
      "mass_peristalsis": [
        "long_distance_propulsion"
      ]
    }
  },
  "absorption.sugar_transport": {
    "field": "sugar",
    "keys": [
      "apical_transport",
      "basolateral_transport"
    ],
    "values": {
      "glucose": [
        "SGLT1_sodium_coupled",
        "GLUT2_facilitated_diffusion"
      ],
      "galactose": [
        "SGLT1_sodium_coupled",
        "GLUT2_facilitated_diffusion"
      ]
    }
  },
  "absorption.amino_transport": {
    "field": "product",
    "keys": [
      "apical_transport",
      "intracellular_fate",
      "blood_route"
    ],
    "values": {
      "amino_acid": [
        "amino_acid_carrier_secondary_active",
        "amino_acid",
        "facilitated_exit_portal_blood"
      ],
      "dipeptide": [
        "dipeptide_carrier",
        "hydrolysis_to_amino_acids",
        "amino_acids_portal_blood"
      ],
      "tripeptide": [
        "tripeptide_carrier",
        "hydrolysis_to_amino_acids",
        "amino_acids_portal_blood"
      ]
    }
  },
  "absorption.lipid_route": {
    "field": "chain",
    "keys": [
      "intracellular_processing",
      "dominant_route"
    ],
    "values": {
      "short_medium": [
        "largely_no_reesterification",
        "portal_blood"
      ],
      "long": [
        "reesterification_chylomicron_assembly",
        "lymph"
      ]
    }
  },
  "absorption.iron_transport": {
    "field": "site",
    "keys": [
      "transporter",
      "cargo",
      "direction"
    ],
    "values": {
      "apical": [
        "DMT1",
        "Fe2+",
        "lumen_to_enterocyte"
      ],
      "basolateral": [
        "FPN1",
        "Fe2+",
        "enterocyte_to_interstitium"
      ],
      "intracellular_storage": [
        "ferritin",
        "Fe3+",
        "storage"
      ]
    }
  },
  "absorption.calcium_transport": {
    "field": "step",
    "keys": [
      "mechanism",
      "location"
    ],
    "values": {
      "entry": [
        "calcium_channel",
        "apical_membrane"
      ],
      "cytosolic_transfer": [
        "calbindin",
        "cytosol"
      ],
      "exit": [
        "calcium_pump_Na_Ca_exchanger",
        "basolateral_membrane"
      ]
    }
  },
  "absorption.b12": {
    "field": "stage",
    "keys": [
      "event",
      "carrier_or_mechanism"
    ],
    "values": {
      "stomach_release": [
        "food_bound_B12_released",
        "acid_pepsin"
      ],
      "stomach_binding": [
        "B12_binds_R_protein",
        "R_protein"
      ],
      "small_intestine_release": [
        "R_protein_degraded",
        "trypsin"
      ],
      "small_intestine_binding": [
        "B12_binds_intrinsic_factor",
        "intrinsic_factor"
      ],
      "ileal_uptake": [
        "complex_receptor_mediated_uptake",
        "ileal_apical_receptor"
      ]
    }
  },
  "barrier.component": {
    "field": "barrier",
    "keys": [
      "principal_component"
    ],
    "values": {
      "biological": [
        "resident_microbiota"
      ],
      "chemical": [
        "mucus_digestive_secretion_antimicrobial_products"
      ],
      "mechanical": [
        "epithelial_intercellular_junctions"
      ],
      "immune": [
        "gut_associated_lymphoid_tissue_immune_cells"
      ]
    }
  }
}
''')

def checks():
    for rule,spec in LOOKUPS.items():
        f=spec["field"]
        for val,outputs in spec["values"].items():
            ev(rule,{f:val},expect=dict(zip(spec["keys"],outputs)))
        ev(rule,{f:None},"missing_input")
        ev(rule,{},"missing_input")
        reject(rule,{f:"unknown"})
        reject(rule,{f:2})
        reject(rule,{f:next(iter(spec["values"])),"unknown":1})
    # Threshold boundaries, differing orders, missing/guard and signed extremes.
    for c,p,m,e in it.product(TRI,[None,-60,-50,-40,-30,0,BIG],[None,-50,-40,0,-BIG],[None,-40,-30,0,BIG]):
        data=dict(normal_threshold_model=c,peak_mv=p,mechanical_threshold_mv=m,electrical_threshold_mv=e)
        status="outside_model" if c is False else "missing_input" if None in (c,p,m,e) else "invalid_input" if m>=e else "no_evoked_contraction" if p<m else "small_contraction" if p<e else "spike_associated_contraction"
        ev("motility.slow_wave",data,status)
    for r,guard,field,compute in [
        ("gastric.pump_stoich","ideal_exchange","exchange_units",lambda n:dict(h_to_lumen=n,k_to_cell=n)),
        ("absorption.sglt1_stoich","ideal_coupling","transport_units",lambda n:dict(sodium_count=2*n,sugar_count=n))]:
        for c,n in it.product(TRI,[None,-1,0,1,10,BIG]):
            status="outside_model" if c is False else "missing_input" if None in (c,n) else "invalid_input" if n<0 else "ok"
            ev(r,{guard:c,field:n},status,compute(n) if status=="ok" else None)
        reject(r,{guard:"true",field:10})
        reject(r,{guard:True,field:BIG+1})
        reject(r,{guard:True,field:0.5})
    for c,i,s,e in it.product(TRI,[None,-1,0,1500,BIG],[None,-1,0,7000,BIG],[None,-1,0,500,9000,BIG]):
        status="outside_model" if c is False else "missing_input" if None in (c,i,s,e) else "invalid_input" if min(i,s,e)<0 or e>i+s else "ok"
        ev("absorption.water_balance",dict(steady_interval_model=c,intake_ml=i,secretion_ml=s,ileal_outflow_ml=e),status,dict(net_absorbed_ml=i+s-e) if status=="ok" else None)
    ev("absorption.water_balance",dict(steady_interval_model=True,intake_ml=1500,secretion_ml=7000,ileal_outflow_ml=500),expect=dict(net_absorbed_ml=8000))
    reject("motility.slow_wave",{"peak_mv":"-50"})
    reject("absorption.sugar_transport",{"sugar":"fructose"})
def catalog():
    ch=run("chapter","6")
    assert (ch["structured_entries"],ch["executable_rules"],ch["visual_checked_entries"],ch["pdf_text_aligned_entries"])==(140,28,67,73)
    a=run("audit","6")
    assert a["pdf_pages"]==[188,218] and a["printed_pages"]==[165,195]
    assert len(a["records"])==449 and len(a["possible_detached_symbol_lines"])==78
    assert sum(bool(x["candidate_pages"]) for x in a["records"])==267
    c=run("corrections","6");assert len(c["corrections"])==17
    es=ch["entries"];ids={e["id"] for e in es}
    assert len(ids)==140 and {e["executable_rule"] for e in es if "executable_rule" in e}==RULES
    assert {e["id"] for e in run("outline","6")["concepts"]}==ids
    assert len({e["source"]["section"] for e in es})==8
    assert run("search","餐后碱潮")["results"]
    for e in es:
        s=e["source"]
        assert 2307<=s["line_start"]<=s["line_end"]<=2755 and s["sha256"]==a["txt_sha256"] and s["pdf_sha256"]==a["pdf_sha256"]
        assert all(165<=p<=195 and p+23==q for p,q in zip(s["printed_pages"],s["pdf_pages"]))
        assert set(e["prerequisites"])<=ids
        if "executable_rule" in e:
            assert run("get",e["id"])==e and e["status"]=="pdf_visual_checked" and e["formalization"]["proofs"]
if __name__=="__main__":
    checks();catalog()
    print(f"Chapter 6 Rust-to-Lean rule cases passed: {COUNT}")
    print("Source alignment, correction ledger, chapter coverage, strict inputs passed")
