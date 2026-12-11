#!/usr/bin/env python3
"""Chapter 9: independent expected values, exhaustive finite lookup domains, exact arithmetic, source and schema checks."""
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
    r=run("evaluate","sensation."+rule,json.dumps(data))
    assert r["result"]["status"]==status,(rule,data,r)
    assert r["implementation"]=="lean" and r["source"]["chapter"]==9
    assert 265<=r["source"]["pdf_page"]<=302 and r["source_review"]=="pdf_visual_checked"
    if expected is not None: assert all(r["result"][k]==v for k,v in expected.items()),(rule,data,expected,r)
    COUNT+=1;RULES.add("sensation."+rule)
def reject(rule,data):
    global REJECTED
    REJECTED+=1
    p=subprocess.run([str(CLI),"evaluate","sensation."+rule,json.dumps(data)],capture_output=True)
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
  "general.receptor_stimulus": {
    "field": "kind",
    "keys": [
      "adequate_stimulus"
    ],
    "values": {
      "mechanoreceptor": [
        "mechanical_deformation"
      ],
      "photoreceptor": [
        "light"
      ],
      "chemoreceptor": [
        "chemical"
      ],
      "thermoreceptor": [
        "temperature"
      ],
      "nociceptor": [
        "potentially_tissue_damaging_stimulus"
      ]
    }
  },
  "general.transduction": {
    "field": "kind",
    "keys": [
      "graded_signal",
      "action_potential_site",
      "intervening_synapses"
    ],
    "values": {
      "sensory_ending": [
        "receptor_potential",
        "afferent_trigger_zone",
        "zero"
      ],
      "hair_cell": [
        "receptor_potential",
        "afferent_fiber",
        "one"
      ],
      "photoreceptor": [
        "receptor_potential",
        "retinal_ganglion_cell",
        "two"
      ]
    }
  },
  "general.encoding": {
    "field": "attribute",
    "keys": [
      "principal_code"
    ],
    "values": {
      "modality": [
        "specific_receptor_and_pathway"
      ],
      "location": [
        "receptive_field_and_topography"
      ],
      "intensity": [
        "discharge_frequency_and_recruitment"
      ],
      "duration": [
        "temporal_discharge_pattern"
      ]
    }
  },
  "general.adaptation": {
    "field": "kind",
    "keys": [
      "maintained_stimulus",
      "response_emphasis"
    ],
    "values": {
      "rapid": [
        "transient_discharge",
        "change"
      ],
      "slow": [
        "persistent_discharge",
        "sustained_stimulus"
      ]
    }
  },
  "somatic.touch_receptor": {
    "field": "kind",
    "keys": [
      "adaptation",
      "receptive_field",
      "main_feature"
    ],
    "values": {
      "meissner": [
        "rapid",
        "small",
        "dynamic_touch"
      ],
      "merkel": [
        "slow",
        "small",
        "static_detail"
      ],
      "pacinian": [
        "rapid",
        "large",
        "high_frequency_vibration"
      ],
      "ruffini": [
        "slow",
        "large",
        "skin_stretch"
      ]
    }
  },
  "somatic.proprioceptor": {
    "field": "kind",
    "keys": [
      "main_signal"
    ],
    "values": {
      "muscle_spindle": [
        "muscle_length_and_change"
      ],
      "golgi_tendon": [
        "muscle_tension"
      ],
      "joint_receptor": [
        "joint_position_and_motion"
      ]
    }
  },
  "somatic.thermal_sensor": {
    "field": "channel",
    "keys": [
      "representative_stimulus"
    ],
    "values": {
      "trpv1": [
        "heat_and_capsaicin"
      ],
      "trpm8": [
        "cooling_and_menthol"
      ]
    }
  },
  "somatic.pain_fiber": {
    "field": "fiber",
    "keys": [
      "typical_speed",
      "quality",
      "localization"
    ],
    "values": {
      "a_delta": [
        "faster",
        "sharp",
        "better_localized"
      ],
      "c": [
        "slower",
        "dull_or_burning",
        "less_localized"
      ]
    }
  },
  "somatic.gate": {
    "field": "input",
    "keys": [
      "iin_activity",
      "transmission_tendency"
    ],
    "values": {
      "non_noxious_a_beta": [
        "increase",
        "inhibit"
      ],
      "noxious_a_delta_c": [
        "decrease",
        "facilitate"
      ]
    }
  },
  "somatic.descending": {
    "field": "cell",
    "keys": [
      "nociceptive_transmission"
    ],
    "values": {
      "on_cell": [
        "facilitate"
      ],
      "off_cell": [
        "inhibit"
      ]
    }
  },
  "visceral.pain_type": {
    "field": "origin",
    "keys": [
      "typical_localization"
    ],
    "values": {
      "true_visceral": [
        "diffuse"
      ],
      "parietal": [
        "relatively_localized"
      ]
    }
  },
  "visceral.referred_pain": {
    "field": "mechanism",
    "keys": [
      "explanation"
    ],
    "values": {
      "convergence": [
        "shared_central_projection_neuron"
      ],
      "facilitation": [
        "visceral_input_increases_somatic_pathway_excitability"
      ]
    }
  },
  "vision.optics.accommodation": {
    "field": "distance",
    "keys": [
      "ciliary_muscle",
      "zonules",
      "lens_curvature"
    ],
    "values": {
      "near": [
        "contracts",
        "relax",
        "increases"
      ],
      "far": [
        "relaxes",
        "tighten",
        "decreases"
      ]
    }
  },
  "vision.optics.refraction": {
    "field": "state",
    "keys": [
      "unaccommodated_focus",
      "optical_principle"
    ],
    "values": {
      "emmetropia": [
        "retina",
        "none"
      ],
      "myopia": [
        "in_front_of_retina",
        "diverging_lens"
      ],
      "hyperopia": [
        "behind_retina",
        "converging_lens"
      ],
      "astigmatism": [
        "different_meridional_foci",
        "meridional_correction"
      ],
      "presbyopia": [
        "reduced_near_accommodation",
        "near_addition_principle"
      ]
    }
  },
  "vision.pupil.light_reflex": {
    "field": "eye",
    "keys": [
      "left_pupil",
      "right_pupil"
    ],
    "values": {
      "left": [
        "constriction",
        "constriction"
      ],
      "right": [
        "constriction",
        "constriction"
      ]
    }
  },
  "vision.aqueous.flow": {
    "field": "site",
    "keys": [
      "next_site"
    ],
    "values": {
      "ciliary_process": [
        "posterior_chamber"
      ],
      "posterior_chamber": [
        "pupil"
      ],
      "pupil": [
        "anterior_chamber"
      ],
      "anterior_chamber": [
        "trabecular_meshwork"
      ],
      "trabecular_meshwork": [
        "schlemm_canal"
      ],
      "schlemm_canal": [
        "episcleral_venous_drainage"
      ]
    }
  },
  "vision.retina.cell": {
    "field": "cell",
    "keys": [
      "main_role"
    ],
    "values": {
      "pigment_epithelium": [
        "photoreceptor_support_and_visual_cycle"
      ],
      "photoreceptor": [
        "light_transduction"
      ],
      "bipolar": [
        "vertical_signal_relay"
      ],
      "horizontal": [
        "lateral_interaction"
      ],
      "amacrine": [
        "inner_retinal_modulation"
      ],
      "ganglion": [
        "action_potential_output"
      ]
    }
  },
  "vision.retina.rod_cone": {
    "field": "kind",
    "keys": [
      "light_sensitivity",
      "acuity",
      "color_role"
    ],
    "values": {
      "rod": [
        "higher",
        "lower",
        "scotopic_achromatic"
      ],
      "cone": [
        "lower",
        "higher",
        "photopic_color"
      ]
    }
  },
  "vision.retina.region": {
    "field": "region",
    "keys": [
      "photoreceptor_pattern"
    ],
    "values": {
      "foveal_center": [
        "cones"
      ],
      "peripheral": [
        "rod_rich"
      ],
      "optic_disc": [
        "no_photoreceptors"
      ]
    }
  },
  "vision.phototransduction.state": {
    "field": "state",
    "keys": [
      "cgmp",
      "cng_channel",
      "dark_current",
      "potential",
      "glutamate_release"
    ],
    "values": {
      "dark": [
        "higher",
        "open",
        "present",
        "relatively_depolarized",
        "higher"
      ],
      "light": [
        "lower",
        "closes",
        "decreases",
        "hyperpolarizes",
        "decreases"
      ]
    }
  },
  "vision.phototransduction.step": {
    "field": "step",
    "keys": [
      "next_event"
    ],
    "values": {
      "photon": [
        "retinal_11_cis_to_all_trans"
      ],
      "retinal_11_cis_to_all_trans": [
        "rhodopsin_activation"
      ],
      "rhodopsin_activation": [
        "transducin_activation"
      ],
      "transducin_activation": [
        "pde_activation"
      ],
      "pde_activation": [
        "cgmp_decrease"
      ],
      "cgmp_decrease": [
        "cng_channel_closure"
      ],
      "cng_channel_closure": [
        "hyperpolarization"
      ],
      "hyperpolarization": [
        "glutamate_release_decrease"
      ]
    }
  },
  "vision.color.cone_peak": {
    "field": "kind",
    "keys": [
      "approx_peak_nm"
    ],
    "values": {
      "l": [
        "564"
      ],
      "m": [
        "534"
      ],
      "s": [
        "420"
      ]
    }
  },
  "vision.color.encoding": {
    "field": "level",
    "keys": [
      "principle"
    ],
    "values": {
      "cone": [
        "trichromatic_comparison"
      ],
      "postreceptor": [
        "opponent_processing"
      ]
    }
  },
  "vision.retina.center_surround": {
    "field": "input",
    "keys": [
      "discharge_change"
    ],
    "values": {
      "on_center_light": [
        "increase"
      ],
      "on_surround_light": [
        "decrease"
      ],
      "off_center_light": [
        "decrease"
      ],
      "off_surround_light": [
        "increase"
      ]
    }
  },
  "vision.pathway.retinal_projection": {
    "field": "region",
    "keys": [
      "crossing",
      "tract_side"
    ],
    "values": {
      "left_nasal": [
        "crosses",
        "right"
      ],
      "left_temporal": [
        "stays",
        "left"
      ],
      "right_nasal": [
        "crosses",
        "left"
      ],
      "right_temporal": [
        "stays",
        "right"
      ]
    }
  },
  "vision.pathway.field_projection": {
    "field": "field",
    "keys": [
      "principal_tract_side",
      "cortex_side"
    ],
    "values": {
      "left": [
        "right",
        "right"
      ],
      "right": [
        "left",
        "left"
      ]
    }
  },
  "vision.pathway.lesion": {
    "field": "lesion",
    "keys": [
      "ideal_field_defect"
    ],
    "values": {
      "left_optic_nerve": [
        "left_monocular_loss"
      ],
      "right_optic_nerve": [
        "right_monocular_loss"
      ],
      "midline_chiasm": [
        "bitemporal_hemianopia"
      ],
      "left_optic_tract": [
        "right_homonymous_hemianopia"
      ],
      "right_optic_tract": [
        "left_homonymous_hemianopia"
      ]
    }
  },
  "vision.adaptation": {
    "field": "transition",
    "keys": [
      "time_course",
      "principal_mechanism"
    ],
    "values": {
      "bright_to_dark": [
        "slower_cone_then_rod",
        "photopigment_regeneration_and_neural_adjustment"
      ],
      "dark_to_bright": [
        "rapid",
        "photopigment_bleaching_and_neural_adjustment"
      ]
    }
  },
  "vision.stereopsis": {
    "field": "cue",
    "keys": [
      "basis"
    ],
    "values": {
      "binocular": [
        "retinal_disparity"
      ],
      "monocular": [
        "perspective_and_other_monocular_cues"
      ]
    }
  },
  "hearing.middle.structure": {
    "field": "part",
    "keys": [
      "main_function"
    ],
    "values": {
      "tympanic_membrane": [
        "air_pressure_to_mechanical_vibration"
      ],
      "ossicles": [
        "mechanical_transmission_and_impedance_matching"
      ],
      "eustachian_tube": [
        "pressure_equalization"
      ],
      "round_window": [
        "permits_cochlear_fluid_displacement"
      ]
    }
  },
  "hearing.conduction.path": {
    "field": "route",
    "keys": [
      "path"
    ],
    "values": {
      "air": [
        "ear_canal_tympanum_ossicles_oval_window_cochlea"
      ],
      "bone": [
        "skull_cochlear_bone_cochlear_fluid"
      ]
    }
  },
  "hearing.conduction.impairment": {
    "field": "site",
    "keys": [
      "mechanistic_class"
    ],
    "values": {
      "external_or_middle_ear": [
        "conductive"
      ],
      "hair_cell_or_auditory_nerve": [
        "sensorineural"
      ]
    }
  },
  "hearing.cochlea.chamber": {
    "field": "chamber",
    "keys": [
      "fluid"
    ],
    "values": {
      "scala_vestibuli": [
        "perilymph"
      ],
      "scala_media": [
        "endolymph"
      ],
      "scala_tympani": [
        "perilymph"
      ]
    }
  },
  "hearing.cochlea.fluid": {
    "field": "fluid",
    "keys": [
      "potassium",
      "sodium"
    ],
    "values": {
      "endolymph": [
        "high",
        "low"
      ],
      "perilymph": [
        "low",
        "high"
      ]
    }
  },
  "hearing.cochlea.tonotopy": {
    "field": "frequency",
    "keys": [
      "peak_displacement_region"
    ],
    "values": {
      "high": [
        "base"
      ],
      "low": [
        "apex"
      ]
    }
  },
  "hearing.cochlea.hair_deflection": {
    "field": "direction",
    "keys": [
      "mech_channel",
      "potassium_influx",
      "potential",
      "release"
    ],
    "values": {
      "toward_taller": [
        "increases_opening",
        "increases",
        "depolarizes",
        "increases"
      ],
      "toward_shorter": [
        "decreases_opening",
        "decreases",
        "hyperpolarizes",
        "decreases"
      ]
    }
  },
  "hearing.cochlea.hair_type": {
    "field": "kind",
    "keys": [
      "primary_role"
    ],
    "values": {
      "inner": [
        "afferent_sound_encoding"
      ],
      "outer": [
        "cochlear_amplification_via_electromotility"
      ]
    }
  },
  "hearing.cochlea.ohc_voltage": {
    "field": "change",
    "keys": [
      "outer_hair_cell_length"
    ],
    "values": {
      "depolarization": [
        "shortens"
      ],
      "hyperpolarization": [
        "lengthens"
      ]
    }
  },
  "hearing.electric.signal": {
    "field": "signal",
    "keys": [
      "origin",
      "polarity_follows_sound_phase"
    ],
    "values": {
      "cmp": [
        "summed_hair_cell_receptor_potentials",
        "yes"
      ],
      "cap": [
        "summed_auditory_nerve_action_potentials",
        "no"
      ]
    }
  },
  "hearing.pathway.relay": {
    "field": "stage",
    "keys": [
      "next_major_relay"
    ],
    "values": {
      "auditory_nerve": [
        "ipsilateral_cochlear_nuclei"
      ],
      "cochlear_nuclei": [
        "bilateral_brainstem_pathways"
      ],
      "brainstem_pathways": [
        "inferior_colliculus"
      ],
      "inferior_colliculus": [
        "medial_geniculate"
      ],
      "medial_geniculate": [
        "auditory_cortex"
      ]
    }
  },
  "balance.sensor": {
    "field": "sensor",
    "keys": [
      "main_signal"
    ],
    "values": {
      "semicircular_canal": [
        "angular_acceleration"
      ],
      "utricle": [
        "mainly_horizontal_linear_acceleration_and_tilt"
      ],
      "saccule": [
        "mainly_vertical_linear_acceleration_and_tilt"
      ]
    }
  },
  "balance.hair_direction": {
    "field": "direction",
    "keys": [
      "potential",
      "afferent_rate"
    ],
    "values": {
      "toward_kinocilium": [
        "depolarizes",
        "increases"
      ],
      "away_from_kinocilium": [
        "hyperpolarizes",
        "decreases"
      ]
    }
  },
  "balance.angular_phase": {
    "field": "phase",
    "keys": [
      "cupula_response"
    ],
    "values": {
      "start": [
        "transient_deflection"
      ],
      "steady_after_adaptation": [
        "returns_toward_baseline"
      ],
      "stop": [
        "opposite_transient_deflection"
      ]
    }
  },
  "balance.nystagmus": {
    "field": "phase",
    "keys": [
      "fast_phase",
      "slow_phase"
    ],
    "values": {
      "start_left": [
        "left",
        "right"
      ],
      "start_right": [
        "right",
        "left"
      ],
      "stop_after_left": [
        "right",
        "left"
      ],
      "stop_after_right": [
        "left",
        "right"
      ]
    }
  },
  "chemical.olfaction_coding": {
    "field": "level",
    "keys": [
      "coding_principle"
    ],
    "values": {
      "receptor_cell": [
        "typically_one_receptor_type_multiple_odorants"
      ],
      "population": [
        "combinatorial_response_pattern"
      ]
    }
  },
  "chemical.taste_modalities": {
    "field": "taste",
    "keys": [
      "representative_receptor_or_signal"
    ],
    "values": {
      "salty": [
        "sodium_related_channel"
      ],
      "sour": [
        "proton_related_transduction"
      ],
      "sweet": [
        "t1r2_t1r3"
      ],
      "bitter": [
        "t2r_family"
      ],
      "umami": [
        "t1r1_t1r3"
      ]
    }
  },
  "chemical.taste_gpcr": {
    "field": "step",
    "keys": [
      "next_major_event"
    ],
    "values": {
      "gpcr_activation": [
        "plc_activation"
      ],
      "plc_activation": [
        "ip3_increase"
      ],
      "ip3_increase": [
        "intracellular_calcium_release"
      ],
      "intracellular_calcium_release": [
        "trpm5_activation"
      ],
      "trpm5_activation": [
        "depolarization"
      ]
    }
  },
  "chemical.central_path": {
    "field": "sense",
    "keys": [
      "principal_route"
    ],
    "values": {
      "olfaction": [
        "olfactory_bulb_primary_olfactory_cortex"
      ],
      "gustation": [
        "nucleus_of_solitary_tract_thalamus_gustatory_cortex"
      ]
    }
  }
}
''')

def main():
    chapter=run("chapter","9")
    entries=chapter["entries"]
    assert chapter["structured_entries"]==138 and chapter["executable_rules"]==54
    assert len({e["id"] for e in entries})==138
    byid={e["id"]:e for e in entries}
    assert len({e["source"]["section"] for e in entries})==6
    assert all(all(p in byid for p in e["prerequisites"]) for e in entries)
    for e in entries:
        s=e["source"]
        assert 3556<=s["line_start"]<=s["line_end"]<=3992
        assert s["printed_pages"]==[p-23 for p in s["pdf_pages"]]
        assert all(265<=p<=302 for p in s["pdf_pages"])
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
    signed=[None,-BIG-1,-150,-80,-70,-60,-50,0,80,BIG]
    exercise("general.threshold","trigger_zone_model potential_mv threshold_mv",[TRI,signed,signed],lambda v,t:False,lambda v,t:dict(threshold_reached=v>=t))
    exercise("vision.optics.image_size","reduced_eye_geometry object_height_um object_distance_mm",[TRI,[None,-1,0,1,1500,BIG],[None,-1,0,1,5000,BIG]],lambda h,d:h<0 or d<=0,lambda h,d:frac(15*h,d,"micrometer"))
    exercise("vision.optics.acuity","reciprocal_angle_model minimum_angle_milliarcmin",[TRI,[None,-1,0,1,500,1000,2000,BIG]],lambda a:a<=0,lambda a:frac(1000,a,"decimal_acuity"))
    exercise("hearing.outer.resonance","ideal_closed_tube length_mm sound_speed_mm_per_s",[TRI,[None,-1,0,1,25,BIG],[None,-1,0,1,340000,BIG]],lambda l,v:min(l,v)<=0,lambda l,v:frac(v,4*l,"Hz"))
    exercise("hearing.middle.gain","ideal_area_lever_model tympanic_area_milli_mm2 oval_area_milli_mm2 lever_ratio_milli",[TRI,[None,-1,0,1,55000,BIG],[None,-1,0,1,3200,BIG],[None,-1,0,1,1300,BIG]],lambda a,b,l:min(a,b,l)<=0,lambda a,b,l:frac(a*l,1000*b,"pressure_ratio"))
    exercise("hearing.cochlea.apical_voltage","same_perilymph_reference cell_mv endolymph_mv",[TRI,signed,signed],lambda a,b:False,lambda a,b:dict(apical_membrane_mv=a-b))
    # Representative textbook calculation, independently cross-multiplied.
    ev("vision.optics.image_size",{"reduced_eye_geometry":True,"object_height_um":1500,"object_distance_mm":5000},expected=frac(22500,5000,"micrometer"))
    ev("hearing.middle.gain",{"ideal_area_lever_model":True,"tympanic_area_milli_mm2":55000,"oval_area_milli_mm2":3200,"lever_ratio_milli":1300},expected=frac(71500000,3200000,"pressure_ratio"))
    ev("hearing.cochlea.apical_voltage",{"same_perilymph_reference":True,"cell_mv":-70,"endolymph_mv":80},expected={"apical_membrane_mv":-150})
    for rule,field in [("general.threshold","potential_mv"),("vision.optics.image_size","object_height_um"),("vision.optics.acuity","minimum_angle_milliarcmin"),("hearing.outer.resonance","length_mm"),("hearing.middle.gain","lever_ratio_milli"),("hearing.cochlea.apical_voltage","cell_mv")]:
        for bad in ["1",1.5,True,BIG+1,-BIG-2]:
            reject(rule,{field:bad})
        reject(rule,{"wrong_field":3})
        ev(rule,{},status="missing_input")
    assert RULES=={e["id"] for e in entries if e.get("executable_rule")}
    assert run("outline","9")["structured_entries"]==138
    assert run("audit","9")["source_line_range"]==[3556,3992]
    assert len(run("corrections","9")["corrections"])==13
    subprocess.check_call(["python",str(ROOT/"tools/generate_sensation_catalog.py"),"--check"])
    print(f"Chapter 9: {COUNT} rule cases, {REJECTED} rejected malformed inputs, {len(RULES)} rules, 138 source-linked concepts.")

if __name__=="__main__": main()
