#!/usr/bin/env python3
"""Chapter 10: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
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
    r=run("evaluate","neural."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==10
    assert 303<=r["source"]["pdf_page"]<=359 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("neural."+rule)
def reject(rule,data):
    global REJECTED
    REJECTED+=1
    p=subprocess.run([str(CLI),"evaluate","neural."+rule,json.dumps(data)],capture_output=True)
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
  "neuron.region": {
    "field": "region",
    "keys": [
      "principal_role"
    ],
    "values": {
      "dendrite": [
        "receives_inputs"
      ],
      "soma": [
        "integrates_and_supports_cell"
      ],
      "axon_initial_segment": [
        "action_potential_trigger"
      ],
      "axon": [
        "conducts_action_potentials"
      ],
      "terminal": [
        "transmits_to_target"
      ]
    }
  },
  "neuron.fiber_profile": {
    "field": "fiber",
    "keys": [
      "myelin",
      "lloyd_hunt",
      "function",
      "speed_min_m_per_s",
      "speed_max_m_per_s"
    ],
    "values": {
      "a_alpha": [
        "myelinated",
        "Ia_Ib",
        "proprioception_and_somatic_motor",
        "70",
        "120"
      ],
      "a_beta": [
        "myelinated",
        "II",
        "touch_pressure",
        "30",
        "70"
      ],
      "a_gamma": [
        "myelinated",
        "not_listed",
        "intrafusal_motor",
        "15",
        "30"
      ],
      "a_delta": [
        "myelinated",
        "III",
        "pain_temperature_touch",
        "12",
        "30"
      ],
      "b": [
        "myelinated",
        "not_listed",
        "autonomic_preganglionic",
        "3",
        "15"
      ],
      "c_dorsal_root": [
        "unmyelinated",
        "IV",
        "pain_temperature_touch",
        "0.6",
        "2.0"
      ],
      "c_sympathetic": [
        "unmyelinated",
        "not_listed",
        "sympathetic_postganglionic",
        "0.7",
        "2.3"
      ]
    }
  },
  "neuron.conduction_factor": {
    "field": "factor",
    "keys": [
      "tendency"
    ],
    "values": {
      "larger_diameter": [
        "faster"
      ],
      "intact_myelin_vs_unmyelinated": [
        "faster"
      ],
      "demyelination": [
        "slower_or_blocked"
      ]
    }
  },
  "neuron.axonal_transport": {
    "field": "direction",
    "keys": [
      "motor",
      "destination"
    ],
    "values": {
      "anterograde": [
        "kinesin",
        "axon_terminal"
      ],
      "retrograde": [
        "cytoplasmic_dynein",
        "soma"
      ]
    }
  },
  "glia.cell_type": {
    "field": "cell",
    "keys": [
      "location",
      "core_role"
    ],
    "values": {
      "astrocyte": [
        "cns",
        "homeostasis_and_support"
      ],
      "oligodendrocyte": [
        "cns",
        "myelination"
      ],
      "schwann": [
        "pns",
        "myelination_and_regeneration_support"
      ],
      "microglia": [
        "cns",
        "immune_surveillance"
      ]
    }
  },
  "glia.astrocyte": {
    "field": "task",
    "keys": [
      "mechanism"
    ],
    "values": {
      "potassium_buffering": [
        "uptake_and_spatial_redistribution"
      ],
      "glutamate_recycling": [
        "uptake_glutamine_synthesis"
      ],
      "barrier_support": [
        "perivascular_endfeet"
      ]
    }
  },
  "synapse.kind": {
    "field": "kind",
    "keys": [
      "medium",
      "structure",
      "typical_direction",
      "delay"
    ],
    "values": {
      "electrical": [
        "ionic_current",
        "gap_junction",
        "often_bidirectional",
        "very_short"
      ],
      "chemical": [
        "transmitter",
        "synaptic_cleft_and_receptor",
        "usually_unidirectional",
        "synaptic_delay"
      ]
    }
  },
  "synapse.delivery": {
    "field": "kind",
    "keys": [
      "organization"
    ],
    "values": {
      "directed": [
        "specialized_pre_and_postsynaptic_contact"
      ],
      "nondirected": [
        "diffusion_to_receptor_bearing_targets"
      ]
    }
  },
  "synapse.release_stage": {
    "field": "stage",
    "keys": [
      "next_event"
    ],
    "values": {
      "action_potential": [
        "presynaptic_depolarization"
      ],
      "presynaptic_depolarization": [
        "voltage_gated_calcium_channel_opening"
      ],
      "voltage_gated_calcium_channel_opening": [
        "calcium_influx"
      ],
      "calcium_influx": [
        "vesicle_fusion"
      ],
      "vesicle_fusion": [
        "transmitter_release"
      ],
      "transmitter_release": [
        "postsynaptic_receptor_binding"
      ]
    }
  },
  "synapse.vesicle_proteins": {
    "field": "protein",
    "keys": [
      "role"
    ],
    "values": {
      "synapsin": [
        "reserve_pool_tethering_and_mobilization"
      ],
      "rab": [
        "vesicle_targeting_and_docking"
      ],
      "snare": [
        "membrane_fusion"
      ],
      "synaptotagmin": [
        "calcium_sensor"
      ]
    }
  },
  "synapse.calcium_effect": {
    "field": "calcium_influx",
    "keys": [
      "release_tendency"
    ],
    "values": {
      "increase": [
        "increase"
      ],
      "decrease": [
        "decrease"
      ]
    }
  },
  "synapse.clearance": {
    "field": "transmitter",
    "keys": [
      "principal_clearance"
    ],
    "values": {
      "acetylcholine": [
        "acetylcholinesterase_hydrolysis"
      ],
      "glutamate": [
        "transporter_uptake"
      ],
      "norepinephrine": [
        "transporter_reuptake_and_metabolism"
      ]
    }
  },
  "synapse.psp": {
    "field": "kind",
    "keys": [
      "typical_mechanism"
    ],
    "values": {
      "fast_epsp": [
        "increased_cation_conductance"
      ],
      "slow_epsp": [
        "often_reduced_potassium_conductance"
      ],
      "fast_ipsp": [
        "often_increased_chloride_conductance"
      ],
      "slow_ipsp": [
        "often_increased_potassium_conductance"
      ]
    }
  },
  "synapse.nmda": {
    "field": "state",
    "keys": [
      "current_tendency"
    ],
    "values": {
      "agonists_absent": [
        "no_ligand_gated_activation"
      ],
      "agonists_present_mg_blocked": [
        "limited_by_magnesium"
      ],
      "agonists_present_block_relieved": [
        "conductance_permitted"
      ]
    }
  },
  "plasticity.kind": {
    "field": "kind",
    "keys": [
      "efficiency"
    ],
    "values": {
      "facilitation": [
        "increase"
      ],
      "depression": [
        "decrease"
      ],
      "post_tetanic_potentiation": [
        "increase"
      ],
      "ltp": [
        "longer_lasting_increase"
      ],
      "ltd": [
        "longer_lasting_decrease"
      ]
    }
  },
  "plasticity.ca1": {
    "field": "calcium_pattern",
    "keys": [
      "dominant_pathway",
      "ampa_tendency",
      "plasticity"
    ],
    "values": {
      "strong": [
        "kinase_camkii",
        "increase",
        "ltp"
      ],
      "moderate_sustained": [
        "phosphatase",
        "decrease",
        "ltd"
      ]
    }
  },
  "plasticity.habituation": {
    "field": "kind",
    "keys": [
      "representative_synaptic_change"
    ],
    "values": {
      "habituation": [
        "depression"
      ],
      "sensitization": [
        "facilitation"
      ]
    }
  },
  "transmitter.family": {
    "field": "transmitter",
    "keys": [
      "family"
    ],
    "values": {
      "acetylcholine": [
        "choline"
      ],
      "dopamine": [
        "monoamine"
      ],
      "norepinephrine": [
        "monoamine"
      ],
      "serotonin": [
        "monoamine"
      ],
      "glutamate": [
        "amino_acid"
      ],
      "gaba": [
        "amino_acid"
      ],
      "glycine": [
        "amino_acid"
      ],
      "substance_p": [
        "peptide"
      ],
      "atp": [
        "purine"
      ],
      "adenosine": [
        "purine"
      ],
      "nitric_oxide": [
        "gas"
      ],
      "endocannabinoid": [
        "lipid"
      ]
    }
  },
  "transmitter.receptor_kind": {
    "field": "kind",
    "keys": [
      "mechanism",
      "typical_time_course"
    ],
    "values": {
      "ionotropic": [
        "ligand_gated_channel",
        "fast"
      ],
      "metabotropic": [
        "intracellular_signaling",
        "often_slower"
      ]
    }
  },
  "transmitter.signaling": {
    "field": "receptor",
    "keys": [
      "transmitter",
      "kind",
      "canonical_signal"
    ],
    "values": {
      "nicotinic": [
        "acetylcholine",
        "ionotropic",
        "cation_conductance"
      ],
      "m1_m3_m5": [
        "acetylcholine",
        "metabotropic",
        "ip3_dag_increase"
      ],
      "m2_m4": [
        "acetylcholine",
        "metabotropic",
        "camp_decrease"
      ],
      "d1_d5": [
        "dopamine",
        "metabotropic",
        "camp_increase"
      ],
      "d2_d3_d4": [
        "dopamine",
        "metabotropic",
        "camp_decrease"
      ],
      "alpha1": [
        "norepinephrine_epinephrine",
        "metabotropic",
        "ip3_dag_increase"
      ],
      "alpha2": [
        "norepinephrine_epinephrine",
        "metabotropic",
        "camp_decrease"
      ],
      "beta1_beta2_beta3": [
        "norepinephrine_epinephrine",
        "metabotropic",
        "camp_increase"
      ],
      "ht1": [
        "serotonin",
        "metabotropic",
        "camp_decrease"
      ],
      "ht2": [
        "serotonin",
        "metabotropic",
        "ip3_dag_increase"
      ],
      "ht3": [
        "serotonin",
        "ionotropic",
        "cation_conductance"
      ],
      "ht4_ht6_ht7": [
        "serotonin",
        "metabotropic",
        "camp_increase"
      ],
      "ht5": [
        "serotonin",
        "metabotropic",
        "camp_decrease"
      ],
      "a1_a3": [
        "adenosine",
        "metabotropic",
        "camp_decrease"
      ],
      "a2a_a2b": [
        "adenosine",
        "metabotropic",
        "camp_increase"
      ],
      "p2x": [
        "atp",
        "ionotropic",
        "cation_conductance"
      ],
      "p2y": [
        "atp_related_nucleotides",
        "metabotropic",
        "subtype_dependent"
      ],
      "mglur1_mglur5": [
        "glutamate",
        "metabotropic",
        "ip3_dag_increase"
      ],
      "mglur2_mglur3": [
        "glutamate",
        "metabotropic",
        "camp_decrease"
      ],
      "mglur4_mglur6_mglur7_mglur8": [
        "glutamate",
        "metabotropic",
        "camp_decrease"
      ],
      "ampa_kainate": [
        "glutamate",
        "ionotropic",
        "cation_conductance"
      ],
      "nmda": [
        "glutamate",
        "ionotropic",
        "cation_conductance_with_calcium"
      ],
      "gabaa": [
        "gaba",
        "ionotropic",
        "anion_conductance"
      ],
      "gabab": [
        "gaba",
        "metabotropic",
        "gi_o_related_signaling"
      ],
      "glycine": [
        "glycine",
        "ionotropic",
        "anion_conductance"
      ]
    }
  },
  "transmitter.catecholamine": {
    "field": "substrate",
    "keys": [
      "product",
      "enzyme"
    ],
    "values": {
      "tyrosine": [
        "l_dopa",
        "tyrosine_hydroxylase"
      ],
      "l_dopa": [
        "dopamine",
        "dopa_decarboxylase"
      ],
      "dopamine": [
        "norepinephrine",
        "dopamine_beta_hydroxylase"
      ],
      "norepinephrine": [
        "epinephrine",
        "pnmt"
      ]
    }
  },
  "transmitter.presynaptic": {
    "field": "kind",
    "keys": [
      "signal_source"
    ],
    "values": {
      "autoreceptor": [
        "same_terminal_transmitter"
      ],
      "heteroreceptor": [
        "other_neuron_transmitter"
      ]
    }
  },
  "reflex.circuit": {
    "field": "kind",
    "keys": [
      "topology"
    ],
    "values": {
      "serial": [
        "one_to_one_relay"
      ],
      "divergence": [
        "one_to_many"
      ],
      "convergence": [
        "many_to_one"
      ],
      "recurrent": [
        "feedback_loop"
      ]
    }
  },
  "reflex.inhibition": {
    "field": "kind",
    "keys": [
      "organization"
    ],
    "values": {
      "collateral": [
        "inhibitory_interneuron_limits_neighbor_pathway"
      ],
      "recurrent": [
        "output_collateral_recruits_inhibitory_feedback"
      ]
    }
  },
  "reflex.presynaptic_modulation": {
    "field": "kind",
    "keys": [
      "presynaptic_release"
    ],
    "values": {
      "inhibition": [
        "decreases"
      ],
      "facilitation": [
        "increases"
      ]
    }
  },
  "sensory.ascending_route": {
    "field": "modality",
    "keys": [
      "pathway",
      "crossing"
    ],
    "values": {
      "fine_touch": [
        "dorsal_column_medial_lemniscus",
        "medulla"
      ],
      "conscious_proprioception": [
        "dorsal_column_medial_lemniscus",
        "medulla"
      ],
      "vibration": [
        "dorsal_column_medial_lemniscus",
        "medulla"
      ],
      "pain": [
        "anterolateral_system",
        "spinal_cord"
      ],
      "temperature": [
        "anterolateral_system",
        "spinal_cord"
      ],
      "crude_touch": [
        "anterolateral_system",
        "spinal_cord"
      ]
    }
  },
  "sensory.hypothetical_hemicord": {
    "field": "side",
    "keys": [
      "dorsal_column_below",
      "anterolateral_below"
    ],
    "values": {
      "left": [
        "left",
        "right"
      ],
      "right": [
        "right",
        "left"
      ]
    }
  },
  "sensory.cortex_map": {
    "field": "body_region",
    "keys": [
      "representative_s1_location"
    ],
    "values": {
      "leg_foot": [
        "medial"
      ],
      "trunk_arm": [
        "intermediate"
      ],
      "face": [
        "lateral"
      ]
    }
  },
  "sensory.thalamic_projection": {
    "field": "kind",
    "keys": [
      "cortical_pattern",
      "major_role"
    ],
    "values": {
      "specific": [
        "localized",
        "sensory_content"
      ],
      "nonspecific": [
        "diffuse",
        "arousal_and_modulation"
      ]
    }
  },
  "motor.movement_type": {
    "field": "kind",
    "keys": [
      "principal_feature"
    ],
    "values": {
      "reflex": [
        "stimulus_linked_response"
      ],
      "voluntary": [
        "goal_directed"
      ],
      "rhythmic": [
        "repeating_pattern"
      ]
    }
  },
  "motor.control_level": {
    "field": "level",
    "keys": [
      "principal_system"
    ],
    "values": {
      "planning_network": [
        "cortical_association_basal_ganglia_cerebellum"
      ],
      "program_network": [
        "motor_cortex_and_brainstem_coordination"
      ],
      "execution_network": [
        "brainstem_spinal_motor_circuits"
      ]
    }
  },
  "motor.motor_neuron": {
    "field": "kind",
    "keys": [
      "target",
      "role"
    ],
    "values": {
      "alpha": [
        "extrafusal",
        "force_production"
      ],
      "gamma": [
        "intrafusal",
        "spindle_sensitivity"
      ]
    }
  },
  "motor.spindle_response": {
    "field": "condition",
    "keys": [
      "ia_tendency"
    ],
    "values": {
      "passive_stretch": [
        "increase"
      ],
      "gamma_at_fixed_muscle_length": [
        "increase"
      ],
      "alpha_only_with_spindle_unloading": [
        "decrease"
      ],
      "alpha_gamma_coactivation": [
        "maintains_sensitivity"
      ]
    }
  },
  "motor.stretch_reflex": {
    "field": "kind",
    "keys": [
      "stimulus",
      "contraction"
    ],
    "values": {
      "tendon_reflex": [
        "rapid_stretch",
        "brief"
      ],
      "muscle_tone": [
        "sustained_stretch",
        "sustained"
      ]
    }
  },
  "motor.crossed_extensor": {
    "field": "stimulated_side",
    "keys": [
      "ipsilateral_action",
      "contralateral_action"
    ],
    "values": {
      "left": [
        "flexion",
        "extension"
      ],
      "right": [
        "flexion",
        "extension"
      ]
    }
  },
  "motor.reciprocal": {
    "field": "target",
    "keys": [
      "effect",
      "route"
    ],
    "values": {
      "homonymous_motor": [
        "excitation",
        "monosynaptic"
      ],
      "antagonist_motor": [
        "inhibition",
        "inhibitory_interneuron"
      ]
    }
  },
  "motor.spinal_shock": {
    "field": "phase",
    "keys": [
      "spinal_reflex_tendency"
    ],
    "values": {
      "early": [
        "suppressed"
      ],
      "after_recovery": [
        "can_return_or_be_exaggerated"
      ]
    }
  },
  "motor.rigidity": {
    "field": "kind",
    "keys": [
      "principal_route"
    ],
    "values": {
      "alpha": [
        "direct_alpha_motor_facilitation"
      ],
      "gamma": [
        "gamma_spindle_ia_alpha_loop"
      ]
    }
  },
  "motor.basal_pathway": {
    "field": "path",
    "keys": [
      "output_nucleus_inhibition_of_thalamus",
      "motor_tendency"
    ],
    "values": {
      "direct": [
        "decrease",
        "facilitate"
      ],
      "indirect": [
        "increase",
        "suppress"
      ]
    }
  },
  "motor.basal_dopamine": {
    "field": "receptor",
    "keys": [
      "pathway",
      "pathway_activity",
      "motor_tendency"
    ],
    "values": {
      "d1": [
        "direct",
        "increase",
        "facilitate"
      ],
      "d2": [
        "indirect",
        "decrease",
        "facilitate"
      ]
    }
  },
  "motor.cerebellar_zone": {
    "field": "zone",
    "keys": [
      "principal_role"
    ],
    "values": {
      "vestibulocerebellum": [
        "balance_and_eye_movements"
      ],
      "spinocerebellum": [
        "posture_and_ongoing_movement"
      ],
      "cerebrocerebellum": [
        "planning_and_skilled_coordination"
      ]
    }
  },
  "motor.cortical_region": {
    "field": "region",
    "keys": [
      "principal_role"
    ],
    "values": {
      "primary_motor": [
        "movement_execution"
      ],
      "premotor": [
        "movement_preparation"
      ],
      "supplementary_motor": [
        "sequencing_and_bilateral_coordination"
      ]
    }
  },
  "motor.corticospinal": {
    "field": "tract",
    "keys": [
      "principal_role"
    ],
    "values": {
      "lateral": [
        "distal_skilled_movement"
      ],
      "anterior": [
        "axial_proximal_control"
      ]
    }
  },
  "motor.ideal_lesion": {
    "field": "site",
    "keys": [
      "typical_reflex",
      "tone"
    ],
    "values": {
      "upper_after_acute_phase": [
        "increased",
        "increased"
      ],
      "lower": [
        "decreased",
        "decreased"
      ]
    }
  },
  "autonomic.branch": {
    "field": "branch",
    "keys": [
      "origin",
      "ganglion_location",
      "preganglionic",
      "postganglionic"
    ],
    "values": {
      "sympathetic": [
        "thoracolumbar",
        "near_spinal_cord",
        "usually_short",
        "usually_long"
      ],
      "parasympathetic": [
        "craniosacral",
        "near_or_in_target",
        "usually_long",
        "usually_short"
      ]
    }
  },
  "autonomic.transmitter": {
    "field": "site",
    "keys": [
      "transmitter",
      "target_receptor_family"
    ],
    "values": {
      "sympathetic_preganglionic": [
        "acetylcholine",
        "nicotinic_neuronal"
      ],
      "parasympathetic_preganglionic": [
        "acetylcholine",
        "nicotinic_neuronal"
      ],
      "parasympathetic_postganglionic": [
        "acetylcholine",
        "muscarinic"
      ],
      "typical_sympathetic_postganglionic": [
        "norepinephrine",
        "adrenergic"
      ],
      "sweat_gland_thermoregulatory": [
        "acetylcholine",
        "muscarinic"
      ],
      "adrenal_medulla_preganglionic": [
        "acetylcholine",
        "nicotinic_neuronal"
      ]
    }
  },
  "autonomic.cardiac": {
    "field": "target",
    "keys": [
      "receptor",
      "effect"
    ],
    "values": {
      "sa_muscarinic": [
        "m2",
        "rate_decrease"
      ],
      "sa_beta1": [
        "beta1",
        "rate_increase"
      ],
      "av_muscarinic": [
        "m2",
        "conduction_decrease"
      ],
      "av_beta1": [
        "beta1",
        "conduction_increase"
      ],
      "myocardial_beta1": [
        "beta1",
        "contractility_increase"
      ],
      "atrial_muscarinic": [
        "m2",
        "contractility_decrease"
      ]
    }
  },
  "autonomic.smooth_muscle": {
    "field": "target",
    "keys": [
      "response"
    ],
    "values": {
      "vascular_alpha1": [
        "contraction"
      ],
      "vascular_beta2": [
        "relaxation"
      ],
      "bronchial_muscarinic": [
        "contraction"
      ],
      "bronchial_beta2": [
        "relaxation"
      ],
      "gi_wall_muscarinic": [
        "contraction"
      ],
      "gi_sphincter_alpha1": [
        "contraction"
      ],
      "bladder_detrusor_muscarinic": [
        "contraction"
      ],
      "bladder_outlet_alpha1": [
        "contraction"
      ],
      "iris_sphincter_muscarinic": [
        "contraction"
      ],
      "iris_radial_alpha1": [
        "contraction"
      ]
    }
  },
  "autonomic.gland": {
    "field": "target",
    "keys": [
      "effect"
    ],
    "values": {
      "salivary_parasympathetic": [
        "watery_secretion"
      ],
      "salivary_sympathetic": [
        "protein_rich_secretion"
      ],
      "gi_gland_muscarinic": [
        "secretion_increase"
      ],
      "thermoregulatory_sweat_muscarinic": [
        "sweating_increase"
      ],
      "adrenal_medulla_nicotinic": [
        "catecholamine_release"
      ]
    }
  },
  "autonomic.pupil": {
    "field": "target",
    "keys": [
      "muscle",
      "pupil"
    ],
    "values": {
      "parasympathetic": [
        "sphincter_contraction",
        "constriction"
      ],
      "sympathetic": [
        "radial_contraction",
        "dilation"
      ]
    }
  },
  "autonomic.control_level": {
    "field": "level",
    "keys": [
      "representative_role"
    ],
    "values": {
      "spinal_cord": [
        "basic_visceral_reflexes"
      ],
      "brainstem": [
        "cardiorespiratory_and_visceral_integration"
      ],
      "hypothalamus": [
        "homeostatic_and_endocrine_integration"
      ],
      "limbic_cortex": [
        "context_and_emotion_linked_regulation"
      ]
    }
  },
  "autonomic.thirst": {
    "field": "stimulus",
    "keys": [
      "kind",
      "signal"
    ],
    "values": {
      "reduced_effective_volume": [
        "volumetric",
        "volume_signals_and_angii"
      ],
      "increased_plasma_osmolality": [
        "osmotic",
        "osmoreceptor_signaling"
      ]
    }
  },
  "eeg.band_reference": {
    "field": "band",
    "keys": [
      "min_hz",
      "max_hz",
      "typical_context"
    ],
    "values": {
      "alpha": [
        "8",
        "13",
        "relaxed_awake_eyes_closed"
      ],
      "beta": [
        "14",
        "30",
        "active_awake"
      ],
      "theta": [
        "4",
        "7",
        "drowsiness_or_childhood"
      ],
      "delta": [
        "0.5",
        "3",
        "deep_nrem"
      ]
    }
  },
  "eeg.alpha_block": {
    "field": "state",
    "keys": [
      "alpha_tendency"
    ],
    "values": {
      "relaxed_eyes_closed": [
        "prominent"
      ],
      "eyes_open_attention": [
        "reduced"
      ]
    }
  },
  "sleep.stage": {
    "field": "stage",
    "keys": [
      "eeg_feature",
      "muscle_tone"
    ],
    "values": {
      "n1": [
        "low_amplitude_mixed_theta",
        "reduced"
      ],
      "n2": [
        "sleep_spindles_and_k_complexes",
        "reduced"
      ],
      "n3": [
        "high_amplitude_slow_waves",
        "reduced"
      ],
      "rem": [
        "low_amplitude_mixed_frequency",
        "markedly_reduced"
      ]
    }
  },
  "sleep.nrem_rem": {
    "field": "state",
    "keys": [
      "brain_eeg",
      "eyes",
      "skeletal_tone"
    ],
    "values": {
      "nrem": [
        "more_synchronized_with_depth",
        "no_characteristic_rapid_movements",
        "reduced"
      ],
      "rem": [
        "desynchronized",
        "rapid_movements",
        "marked_atonia"
      ]
    }
  },
  "sleep.wake_controller": {
    "field": "node",
    "keys": [
      "representative_role"
    ],
    "values": {
      "aras": [
        "arousal"
      ],
      "orexin_neurons": [
        "stabilize_wakefulness"
      ],
      "locus_coeruleus": [
        "arousal_modulation"
      ],
      "tuberomammillary": [
        "histaminergic_arousal"
      ],
      "vlpo": [
        "promote_nrem_via_inhibition"
      ],
      "scn": [
        "circadian_timing"
      ]
    }
  },
  "learning.type": {
    "field": "kind",
    "keys": [
      "category",
      "association"
    ],
    "values": {
      "habituation": [
        "nonassociative",
        "reduced_response"
      ],
      "sensitization": [
        "nonassociative",
        "enhanced_response"
      ],
      "classical_conditioning": [
        "associative",
        "stimulus_stimulus"
      ],
      "operant_conditioning": [
        "associative",
        "behavior_consequence"
      ]
    }
  },
  "memory.type": {
    "field": "kind",
    "keys": [
      "class",
      "representative_network"
    ],
    "values": {
      "episodic": [
        "declarative",
        "medial_temporal_hippocampal"
      ],
      "semantic": [
        "declarative",
        "medial_temporal_and_neocortical"
      ],
      "procedural": [
        "nondeclarative",
        "striatal_cerebellar"
      ]
    }
  },
  "memory.time_scale": {
    "field": "kind",
    "keys": [
      "principal_feature"
    ],
    "values": {
      "working": [
        "temporary_active_maintenance_and_manipulation"
      ],
      "long_term": [
        "durable_storage_after_consolidation"
      ]
    }
  },
  "language.region": {
    "field": "region",
    "keys": [
      "representative_function"
    ],
    "values": {
      "broca": [
        "speech_production_and_language_organization"
      ],
      "wernicke": [
        "comprehension_and_language_processing"
      ],
      "angular_gyrus": [
        "written_language_processing"
      ],
      "posterior_middle_frontal": [
        "writing_related_processing"
      ]
    }
  },
  "language.ideal_profile": {
    "field": "region",
    "keys": [
      "ideal_function_affected"
    ],
    "values": {
      "broca": [
        "speech_production"
      ],
      "wernicke": [
        "spoken_language_comprehension"
      ],
      "angular_gyrus": [
        "reading"
      ],
      "posterior_middle_frontal": [
        "writing"
      ]
    }
  }
}
''')

def main():
    chapter=run("chapter","10")
    entries=chapter["entries"]
    assert chapter["structured_entries"]==209 and chapter["executable_rules"]==67
    byid={e["id"]:e for e in entries}; assert len(byid)==209
    assert len({e["source"]["section"] for e in entries})==6
    assert all(all(p in byid for p in e["prerequisites"]) for e in entries)
    for e in entries:
        s=e["source"]
        assert 3993<=s["line_start"]<=s["line_end"]<=4677
        assert s["printed_pages"]==[p-23 for p in s["pdf_pages"]]
        assert all(303<=p<=359 for p in s["pdf_pages"])
        if "executable_rule" in e:
            assert e["status"]=="pdf_visual_checked" and s["visual_checked_pdf_pages"]
            assert set(s["visual_checked_pdf_pages"])<=set(s["pdf_pages"])
    for rule,case in LOOKUPS.items():
        field=case["field"]
        for key,val in case["values"].items():
            ev(rule,{field:key},expected=dict(zip(case["keys"],val)))
        ev(rule,{},"missing_input")
        ev(rule,{field:None},"missing_input")
        for bad in ["invalid_case",True,5,[],{}]:
            reject(rule,{field:bad})
        reject(rule,{field:next(iter(case["values"])),"unexpected":1})
    # Exact expected calculations implemented independently in Python.
    exercise("neuron.transit_time","constant_speed_path distance_mm speed_mm_per_s",[TRI,[None,-1,0,1,1000,BIG],[None,-1,0,1,100000,BIG]],lambda d,s:d<0 or s<=0,lambda d,s:frac(1000*d,s,"ms"))
    exercise("synapse.trigger_sum","linear_trigger_zone_model baseline_uv first_delta_uv second_delta_uv threshold_uv",[TRI,[None,-70000,0,BIG],[None,-10000,0,15000],[None,-10000,0,15000],[None,-55000,0,BIG]],lambda a,b,c,d:False,lambda a,b,c,d:dict(net_uv=a+b+c,reaches_threshold=a+b+c>=d))
    signed=[None,-BIG-1,-75000,-65000,-50000,0,BIG]
    exercise("synapse.chloride_direction","passive_chloride_only vm_uv ecl_uv",[TRI,signed,signed],lambda a,b:False,lambda a,b:dict(chloride_flow="outward" if a<b else "inward" if a>b else "no_net_passive_flux",voltage_tendency="depolarizing" if a<b else "hyperpolarizing" if a>b else "no_driving_voltage"))
    exercise("reflex.central_delay","complete_additive_delay_model reaction_us afferent_us efferent_us effector_us",[TRI,[None,-1,0,22000,BIG],[None,-1,0,9000,BIG],[None,-1,0,10000],[None,-1,0,2300]],lambda a,b,c,d:min(a,b,c,d)<0 or b+c+d>a,lambda a,b,c,d:dict(central_delay_us=a-b-c-d))
    def band(f):
        for lo,hi,n in [(500,3000,"delta"),(4000,7000,"theta"),(8000,13000,"alpha"),(14000,30000,"beta")]:
            if lo<=f<=hi:return dict(band=n)
        return dict(band="unlisted")
    frequencies=[None,-1,0,1,499,500,501,2999,3000,3001,3500,3999,4000,4001,6999,7000,7001,7999,8000,8001,12999,13000,13001,13999,14000,14001,29999,30000,30001,BIG]
    exercise("eeg.band_at_frequency","printed_frequency_ranges frequency_millihz",[TRI,frequencies],lambda f:f<0,band)
    ev("synapse.trigger_sum",{"linear_trigger_zone_model":True,"baseline_uv":-70000,"first_delta_uv":12000,"second_delta_uv":3000,"threshold_uv":-55000},expected={"net_uv":-55000,"reaches_threshold":True})
    ev("synapse.trigger_sum",{"linear_trigger_zone_model":True,"baseline_uv":BIG,"first_delta_uv":BIG,"second_delta_uv":BIG,"threshold_uv":BIG},expected={"net_uv":3*BIG,"reaches_threshold":True})
    ev("synapse.trigger_sum",{"linear_trigger_zone_model":True,"baseline_uv":-BIG-1,"first_delta_uv":-BIG-1,"second_delta_uv":-BIG-1,"threshold_uv":-BIG-1},expected={"net_uv":3*(-BIG-1),"reaches_threshold":False})
    ev("reflex.central_delay",{"complete_additive_delay_model":True,"reaction_us":22000,"afferent_us":9000,"efferent_us":10000,"effector_us":2300},expected={"central_delay_us":700})
    for rule,field in [("neuron.transit_time","speed_mm_per_s"),("synapse.trigger_sum","first_delta_uv"),("synapse.chloride_direction","vm_uv"),("reflex.central_delay","reaction_us"),("eeg.band_at_frequency","frequency_millihz")]:
        for bad in ["1",1.5,True,BIG+1,-BIG-2]:
            reject(rule,{field:bad})
        reject(rule,{"wrong_field":3})
        ev(rule,{},status="missing_input")
    assert RULES=={e["id"] for e in entries if e.get("executable_rule")}
    assert run("outline","10")["structured_entries"]==209
    assert run("audit","10")["source_line_range"]==[3993,4677]
    assert len(run("corrections","10")["corrections"])==18
    subprocess.check_call(["python",str(ROOT/"tools/generate_neural_catalog.py"),"--check"])
    print(f"Chapter 10: {COUNT} rule cases, {REJECTED} rejected malformed inputs, {len(RULES)} rules, {len(entries)} source-linked concepts.")

if __name__=="__main__":main()
