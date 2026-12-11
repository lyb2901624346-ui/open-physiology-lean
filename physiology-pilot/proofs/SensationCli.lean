import Sensation
import CellCli
import RespirationCli
namespace SensationCli
open Sensation
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def frac (n d : Int) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runSensationRule : List String → Except String String
 | ["sensation.general.receptor_stimulus",x] => do
   match ← choose x ([("mechanoreceptor", .mechanoreceptor), ("photoreceptor", .photoreceptor), ("chemoreceptor", .chemoreceptor), ("thermoreceptor", .thermoreceptor), ("nociceptor", .nociceptor)] : List (String × ReceptorKind)) with
   | some v => return ok ((generalReceptorStimulus v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.general.transduction",x] => do
   match ← choose x ([("sensory_ending", .sensoryEnding), ("hair_cell", .hairCell), ("photoreceptor", .photoreceptor)] : List (String × Transducer)) with
   | some v => return ok ((generalTransduction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.general.encoding",x] => do
   match ← choose x ([("modality", .modality), ("location", .location), ("intensity", .intensity), ("duration", .duration)] : List (String × StimulusAttribute)) with
   | some v => return ok ((generalEncoding v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.general.adaptation",x] => do
   match ← choose x ([("rapid", .rapid), ("slow", .slow)] : List (String × AdaptationType)) with
   | some v => return ok ((generalAdaptation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.touch_receptor",x] => do
   match ← choose x ([("meissner", .meissner), ("merkel", .merkel), ("pacinian", .pacinian), ("ruffini", .ruffini)] : List (String × TouchReceptor)) with
   | some v => return ok ((somaticTouchReceptor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.proprioceptor",x] => do
   match ← choose x ([("muscle_spindle", .muscleSpindle), ("golgi_tendon", .golgiTendon), ("joint_receptor", .jointReceptor)] : List (String × Proprioceptor)) with
   | some v => return ok ((somaticProprioceptor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.thermal_sensor",x] => do
   match ← choose x ([("trpv1", .trpv1), ("trpm8", .trpm8)] : List (String × ThermalChannel)) with
   | some v => return ok ((somaticThermalSensor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.pain_fiber",x] => do
   match ← choose x ([("a_delta", .aDelta), ("c", .c)] : List (String × PainFiber)) with
   | some v => return ok ((somaticPainFiber v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.gate",x] => do
   match ← choose x ([("non_noxious_a_beta", .nonNoxiousABeta), ("noxious_a_delta_c", .noxiousADeltaC)] : List (String × GateInput)) with
   | some v => return ok ((somaticGate v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.somatic.descending",x] => do
   match ← choose x ([("on_cell", .onCell), ("off_cell", .offCell)] : List (String × RvmCell)) with
   | some v => return ok ((somaticDescending v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.visceral.pain_type",x] => do
   match ← choose x ([("true_visceral", .trueVisceral), ("parietal", .parietal)] : List (String × PainOrigin)) with
   | some v => return ok ((visceralPainType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.visceral.referred_pain",x] => do
   match ← choose x ([("convergence", .convergence), ("facilitation", .facilitation)] : List (String × ReferredMechanism)) with
   | some v => return ok ((visceralReferredPain v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.optics.accommodation",x] => do
   match ← choose x ([("near", .near), ("far", .far)] : List (String × ObjectDistance)) with
   | some v => return ok ((visionOpticsAccommodation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.optics.refraction",x] => do
   match ← choose x ([("emmetropia", .emmetropia), ("myopia", .myopia), ("hyperopia", .hyperopia), ("astigmatism", .astigmatism), ("presbyopia", .presbyopia)] : List (String × RefractiveState)) with
   | some v => return ok ((visionOpticsRefraction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.pupil.light_reflex",x] => do
   match ← choose x ([("left", .left), ("right", .right)] : List (String × IlluminatedEye)) with
   | some v => return ok ((visionPupilLightReflex v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.aqueous.flow",x] => do
   match ← choose x ([("ciliary_process", .ciliaryProcess), ("posterior_chamber", .posteriorChamber), ("pupil", .pupil), ("anterior_chamber", .anteriorChamber), ("trabecular_meshwork", .trabecularMeshwork), ("schlemm_canal", .schlemmCanal)] : List (String × AqueousSite)) with
   | some v => return ok ((visionAqueousFlow v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.retina.cell",x] => do
   match ← choose x ([("pigment_epithelium", .pigmentEpithelium), ("photoreceptor", .photoreceptor), ("bipolar", .bipolar), ("horizontal", .horizontal), ("amacrine", .amacrine), ("ganglion", .ganglion)] : List (String × RetinalCell)) with
   | some v => return ok ((visionRetinaCell v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.retina.rod_cone",x] => do
   match ← choose x ([("rod", .rod), ("cone", .cone)] : List (String × PhotoreceptorKind)) with
   | some v => return ok ((visionRetinaRodCone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.retina.region",x] => do
   match ← choose x ([("foveal_center", .fovealCenter), ("peripheral", .peripheral), ("optic_disc", .opticDisc)] : List (String × RetinalRegion)) with
   | some v => return ok ((visionRetinaRegion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.phototransduction.state",x] => do
   match ← choose x ([("dark", .dark), ("light", .light)] : List (String × LightState)) with
   | some v => return ok ((visionPhototransductionState v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.phototransduction.step",x] => do
   match ← choose x ([("photon", .photon), ("retinal_11_cis_to_all_trans", .retinal11CisToAllTrans), ("rhodopsin_activation", .rhodopsinActivation), ("transducin_activation", .transducinActivation), ("pde_activation", .pdeActivation), ("cgmp_decrease", .cgmpDecrease), ("cng_channel_closure", .cngChannelClosure), ("hyperpolarization", .hyperpolarization)] : List (String × PhotoStep)) with
   | some v => return ok ((visionPhototransductionStep v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.color.cone_peak",x] => do
   match ← choose x ([("l", .l), ("m", .m), ("s", .s)] : List (String × ConeClass)) with
   | some v => return ok ((visionColorConePeak v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.color.encoding",x] => do
   match ← choose x ([("cone", .cone), ("postreceptor", .postreceptor)] : List (String × ColorLevel)) with
   | some v => return ok ((visionColorEncoding v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.retina.center_surround",x] => do
   match ← choose x ([("on_center_light", .onCenterLight), ("on_surround_light", .onSurroundLight), ("off_center_light", .offCenterLight), ("off_surround_light", .offSurroundLight)] : List (String × CenterSurroundInput)) with
   | some v => return ok ((visionRetinaCenterSurround v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.pathway.retinal_projection",x] => do
   match ← choose x ([("left_nasal", .leftNasal), ("left_temporal", .leftTemporal), ("right_nasal", .rightNasal), ("right_temporal", .rightTemporal)] : List (String × RetinalSide)) with
   | some v => return ok ((visionPathwayRetinalProjection v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.pathway.field_projection",x] => do
   match ← choose x ([("left", .left), ("right", .right)] : List (String × VisualField)) with
   | some v => return ok ((visionPathwayFieldProjection v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.pathway.lesion",x] => do
   match ← choose x ([("left_optic_nerve", .leftOpticNerve), ("right_optic_nerve", .rightOpticNerve), ("midline_chiasm", .midlineChiasm), ("left_optic_tract", .leftOpticTract), ("right_optic_tract", .rightOpticTract)] : List (String × IdealVisualLesion)) with
   | some v => return ok ((visionPathwayLesion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.adaptation",x] => do
   match ← choose x ([("bright_to_dark", .brightToDark), ("dark_to_bright", .darkToBright)] : List (String × LightTransition)) with
   | some v => return ok ((visionAdaptation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.vision.stereopsis",x] => do
   match ← choose x ([("binocular", .binocular), ("monocular", .monocular)] : List (String × DepthCue)) with
   | some v => return ok ((visionStereopsis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.middle.structure",x] => do
   match ← choose x ([("tympanic_membrane", .tympanicMembrane), ("ossicles", .ossicles), ("eustachian_tube", .eustachianTube), ("round_window", .roundWindow)] : List (String × MiddleEarPart)) with
   | some v => return ok ((hearingMiddleStructure v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.conduction.path",x] => do
   match ← choose x ([("air", .air), ("bone", .bone)] : List (String × SoundConduction)) with
   | some v => return ok ((hearingConductionPath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.conduction.impairment",x] => do
   match ← choose x ([("external_or_middle_ear", .externalOrMiddleEar), ("hair_cell_or_auditory_nerve", .hairCellOrAuditoryNerve)] : List (String × IdealAuditorySite)) with
   | some v => return ok ((hearingConductionImpairment v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.chamber",x] => do
   match ← choose x ([("scala_vestibuli", .scalaVestibuli), ("scala_media", .scalaMedia), ("scala_tympani", .scalaTympani)] : List (String × CochlearChamber)) with
   | some v => return ok ((hearingCochleaChamber v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.fluid",x] => do
   match ← choose x ([("endolymph", .endolymph), ("perilymph", .perilymph)] : List (String × CochlearFluid)) with
   | some v => return ok ((hearingCochleaFluid v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.tonotopy",x] => do
   match ← choose x ([("high", .high), ("low", .low)] : List (String × SoundFrequency)) with
   | some v => return ok ((hearingCochleaTonotopy v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.hair_deflection",x] => do
   match ← choose x ([("toward_taller", .towardTaller), ("toward_shorter", .towardShorter)] : List (String × HairDeflection)) with
   | some v => return ok ((hearingCochleaHairDeflection v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.hair_type",x] => do
   match ← choose x ([("inner", .inner), ("outer", .outer)] : List (String × HairCellType)) with
   | some v => return ok ((hearingCochleaHairType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.ohc_voltage",x] => do
   match ← choose x ([("depolarization", .depolarization), ("hyperpolarization", .hyperpolarization)] : List (String × VoltageChange)) with
   | some v => return ok ((hearingCochleaOhcVoltage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.electric.signal",x] => do
   match ← choose x ([("cmp", .cmp), ("cap", .cap)] : List (String × AuditorySignal)) with
   | some v => return ok ((hearingElectricSignal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.hearing.pathway.relay",x] => do
   match ← choose x ([("auditory_nerve", .auditoryNerve), ("cochlear_nuclei", .cochlearNuclei), ("brainstem_pathways", .brainstemPathways), ("inferior_colliculus", .inferiorColliculus), ("medial_geniculate", .medialGeniculate)] : List (String × AuditoryRelay)) with
   | some v => return ok ((hearingPathwayRelay v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.balance.sensor",x] => do
   match ← choose x ([("semicircular_canal", .semicircularCanal), ("utricle", .utricle), ("saccule", .saccule)] : List (String × VestibularSensor)) with
   | some v => return ok ((balanceSensor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.balance.hair_direction",x] => do
   match ← choose x ([("toward_kinocilium", .towardKinocilium), ("away_from_kinocilium", .awayFromKinocilium)] : List (String × VestibularDeflection)) with
   | some v => return ok ((balanceHairDirection v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.balance.angular_phase",x] => do
   match ← choose x ([("start", .start), ("steady_after_adaptation", .steadyAfterAdaptation), ("stop", .stop)] : List (String × RotationPhase)) with
   | some v => return ok ((balanceAngularPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.balance.nystagmus",x] => do
   match ← choose x ([("start_left", .startLeft), ("start_right", .startRight), ("stop_after_left", .stopAfterLeft), ("stop_after_right", .stopAfterRight)] : List (String × IdealRotation)) with
   | some v => return ok ((balanceNystagmus v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.chemical.olfaction_coding",x] => do
   match ← choose x ([("receptor_cell", .receptorCell), ("population", .population)] : List (String × OlfactoryCode)) with
   | some v => return ok ((chemicalOlfactionCoding v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.chemical.taste_modalities",x] => do
   match ← choose x ([("salty", .salty), ("sour", .sour), ("sweet", .sweet), ("bitter", .bitter), ("umami", .umami)] : List (String × TasteKind)) with
   | some v => return ok ((chemicalTasteModalities v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.chemical.taste_gpcr",x] => do
   match ← choose x ([("gpcr_activation", .gpcrActivation), ("plc_activation", .plcActivation), ("ip3_increase", .ip3Increase), ("intracellular_calcium_release", .intracellularCalciumRelease), ("trpm5_activation", .trpm5Activation)] : List (String × TasteGpcrStep)) with
   | some v => return ok ((chemicalTasteGpcr v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.chemical.central_path",x] => do
   match ← choose x ([("olfaction", .olfaction), ("gustation", .gustation)] : List (String × ChemicalSense)) with
   | some v => return ok ((chemicalCentralPath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["sensation.general.threshold",guard,potential_mv,threshold_mv] => do
   match ← parseBoolInput guard, ← parseIntInput potential_mv, ← parseIntInput threshold_mv with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if False then return statusJson "invalid_input"
     else
       return ok [("threshold_reached",toString (thresholdReached a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["sensation.vision.optics.image_size",guard,object_height_um,object_distance_mm] => do
   match ← parseBoolInput guard, ← parseIntInput object_height_um, ← parseIntInput object_distance_mm with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       return frac (imageNumerator a) b "micrometer"
   | _,_,_ => return statusJson "missing_input"
 | ["sensation.vision.optics.acuity",guard,minimum_angle_milliarcmin] => do
   match ← parseBoolInput guard, ← parseIntInput minimum_angle_milliarcmin with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a≤0 then return statusJson "invalid_input"
     else
       return frac acuityNumerator a "decimal_acuity"
   | _,_ => return statusJson "missing_input"
 | ["sensation.hearing.outer.resonance",guard,length_mm,sound_speed_mm_per_s] => do
   match ← parseBoolInput guard, ← parseIntInput length_mm, ← parseIntInput sound_speed_mm_per_s with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a≤0 ∨ b≤0 then return statusJson "invalid_input"
     else
       return frac b (resonanceDenominator a) "Hz"
   | _,_,_ => return statusJson "missing_input"
 | ["sensation.hearing.middle.gain",guard,tympanic_area_milli_mm2,oval_area_milli_mm2,lever_ratio_milli] => do
   match ← parseBoolInput guard, ← parseIntInput tympanic_area_milli_mm2, ← parseIntInput oval_area_milli_mm2, ← parseIntInput lever_ratio_milli with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c =>
     if a≤0 ∨ b≤0 ∨ c≤0 then return statusJson "invalid_input"
     else
       return frac (gainNumerator a c) (1000*b) "pressure_ratio"
   | _,_,_,_ => return statusJson "missing_input"
 | ["sensation.hearing.cochlea.apical_voltage",guard,cell_mv,endolymph_mv] => do
   match ← parseBoolInput guard, ← parseIntInput cell_mv, ← parseIntInput endolymph_mv with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if False then return statusJson "invalid_input"
     else
       return ok [("apical_membrane_mv",toString (apicalVoltage a b))]
   | _,_,_ => return statusJson "missing_input"
 | _ => .error "unknown sensation rule or wrong argument count"
end SensationCli
