import Std
namespace Sensation

-- Source-linked, bounded educational models; proofs concern these encodings, not empirical medicine.

inductive ReceptorKind where | mechanoreceptor | photoreceptor | chemoreceptor | thermoreceptor | nociceptor deriving DecidableEq, Repr
def generalReceptorStimulus : ReceptorKind → List (String × String)
  | .mechanoreceptor => [("adequate_stimulus", "mechanical_deformation")]
  | .photoreceptor => [("adequate_stimulus", "light")]
  | .chemoreceptor => [("adequate_stimulus", "chemical")]
  | .thermoreceptor => [("adequate_stimulus", "temperature")]
  | .nociceptor => [("adequate_stimulus", "potentially_tissue_damaging_stimulus")]
theorem generalReceptorStimulusMechanoreceptor : generalReceptorStimulus .mechanoreceptor = [("adequate_stimulus", "mechanical_deformation")] := rfl
theorem generalReceptorStimulusPhotoreceptor : generalReceptorStimulus .photoreceptor = [("adequate_stimulus", "light")] := rfl
theorem generalReceptorStimulusChemoreceptor : generalReceptorStimulus .chemoreceptor = [("adequate_stimulus", "chemical")] := rfl
theorem generalReceptorStimulusThermoreceptor : generalReceptorStimulus .thermoreceptor = [("adequate_stimulus", "temperature")] := rfl
theorem generalReceptorStimulusNociceptor : generalReceptorStimulus .nociceptor = [("adequate_stimulus", "potentially_tissue_damaging_stimulus")] := rfl

inductive Transducer where | sensoryEnding | hairCell | photoreceptor deriving DecidableEq, Repr
def generalTransduction : Transducer → List (String × String)
  | .sensoryEnding => [("graded_signal", "receptor_potential"), ("action_potential_site", "afferent_trigger_zone"), ("intervening_synapses", "zero")]
  | .hairCell => [("graded_signal", "receptor_potential"), ("action_potential_site", "afferent_fiber"), ("intervening_synapses", "one")]
  | .photoreceptor => [("graded_signal", "receptor_potential"), ("action_potential_site", "retinal_ganglion_cell"), ("intervening_synapses", "two")]
theorem generalTransductionSensoryEnding : generalTransduction .sensoryEnding = [("graded_signal", "receptor_potential"), ("action_potential_site", "afferent_trigger_zone"), ("intervening_synapses", "zero")] := rfl
theorem generalTransductionHairCell : generalTransduction .hairCell = [("graded_signal", "receptor_potential"), ("action_potential_site", "afferent_fiber"), ("intervening_synapses", "one")] := rfl
theorem generalTransductionPhotoreceptor : generalTransduction .photoreceptor = [("graded_signal", "receptor_potential"), ("action_potential_site", "retinal_ganglion_cell"), ("intervening_synapses", "two")] := rfl

inductive StimulusAttribute where | modality | location | intensity | duration deriving DecidableEq, Repr
def generalEncoding : StimulusAttribute → List (String × String)
  | .modality => [("principal_code", "specific_receptor_and_pathway")]
  | .location => [("principal_code", "receptive_field_and_topography")]
  | .intensity => [("principal_code", "discharge_frequency_and_recruitment")]
  | .duration => [("principal_code", "temporal_discharge_pattern")]
theorem generalEncodingModality : generalEncoding .modality = [("principal_code", "specific_receptor_and_pathway")] := rfl
theorem generalEncodingLocation : generalEncoding .location = [("principal_code", "receptive_field_and_topography")] := rfl
theorem generalEncodingIntensity : generalEncoding .intensity = [("principal_code", "discharge_frequency_and_recruitment")] := rfl
theorem generalEncodingDuration : generalEncoding .duration = [("principal_code", "temporal_discharge_pattern")] := rfl

inductive AdaptationType where | rapid | slow deriving DecidableEq, Repr
def generalAdaptation : AdaptationType → List (String × String)
  | .rapid => [("maintained_stimulus", "transient_discharge"), ("response_emphasis", "change")]
  | .slow => [("maintained_stimulus", "persistent_discharge"), ("response_emphasis", "sustained_stimulus")]
theorem generalAdaptationRapid : generalAdaptation .rapid = [("maintained_stimulus", "transient_discharge"), ("response_emphasis", "change")] := rfl
theorem generalAdaptationSlow : generalAdaptation .slow = [("maintained_stimulus", "persistent_discharge"), ("response_emphasis", "sustained_stimulus")] := rfl

inductive TouchReceptor where | meissner | merkel | pacinian | ruffini deriving DecidableEq, Repr
def somaticTouchReceptor : TouchReceptor → List (String × String)
  | .meissner => [("adaptation", "rapid"), ("receptive_field", "small"), ("main_feature", "dynamic_touch")]
  | .merkel => [("adaptation", "slow"), ("receptive_field", "small"), ("main_feature", "static_detail")]
  | .pacinian => [("adaptation", "rapid"), ("receptive_field", "large"), ("main_feature", "high_frequency_vibration")]
  | .ruffini => [("adaptation", "slow"), ("receptive_field", "large"), ("main_feature", "skin_stretch")]
theorem somaticTouchReceptorMeissner : somaticTouchReceptor .meissner = [("adaptation", "rapid"), ("receptive_field", "small"), ("main_feature", "dynamic_touch")] := rfl
theorem somaticTouchReceptorMerkel : somaticTouchReceptor .merkel = [("adaptation", "slow"), ("receptive_field", "small"), ("main_feature", "static_detail")] := rfl
theorem somaticTouchReceptorPacinian : somaticTouchReceptor .pacinian = [("adaptation", "rapid"), ("receptive_field", "large"), ("main_feature", "high_frequency_vibration")] := rfl
theorem somaticTouchReceptorRuffini : somaticTouchReceptor .ruffini = [("adaptation", "slow"), ("receptive_field", "large"), ("main_feature", "skin_stretch")] := rfl

inductive Proprioceptor where | muscleSpindle | golgiTendon | jointReceptor deriving DecidableEq, Repr
def somaticProprioceptor : Proprioceptor → List (String × String)
  | .muscleSpindle => [("main_signal", "muscle_length_and_change")]
  | .golgiTendon => [("main_signal", "muscle_tension")]
  | .jointReceptor => [("main_signal", "joint_position_and_motion")]
theorem somaticProprioceptorMuscleSpindle : somaticProprioceptor .muscleSpindle = [("main_signal", "muscle_length_and_change")] := rfl
theorem somaticProprioceptorGolgiTendon : somaticProprioceptor .golgiTendon = [("main_signal", "muscle_tension")] := rfl
theorem somaticProprioceptorJointReceptor : somaticProprioceptor .jointReceptor = [("main_signal", "joint_position_and_motion")] := rfl

inductive ThermalChannel where | trpv1 | trpm8 deriving DecidableEq, Repr
def somaticThermalSensor : ThermalChannel → List (String × String)
  | .trpv1 => [("representative_stimulus", "heat_and_capsaicin")]
  | .trpm8 => [("representative_stimulus", "cooling_and_menthol")]
theorem somaticThermalSensorTrpv1 : somaticThermalSensor .trpv1 = [("representative_stimulus", "heat_and_capsaicin")] := rfl
theorem somaticThermalSensorTrpm8 : somaticThermalSensor .trpm8 = [("representative_stimulus", "cooling_and_menthol")] := rfl

inductive PainFiber where | aDelta | c deriving DecidableEq, Repr
def somaticPainFiber : PainFiber → List (String × String)
  | .aDelta => [("typical_speed", "faster"), ("quality", "sharp"), ("localization", "better_localized")]
  | .c => [("typical_speed", "slower"), ("quality", "dull_or_burning"), ("localization", "less_localized")]
theorem somaticPainFiberADelta : somaticPainFiber .aDelta = [("typical_speed", "faster"), ("quality", "sharp"), ("localization", "better_localized")] := rfl
theorem somaticPainFiberC : somaticPainFiber .c = [("typical_speed", "slower"), ("quality", "dull_or_burning"), ("localization", "less_localized")] := rfl

inductive GateInput where | nonNoxiousABeta | noxiousADeltaC deriving DecidableEq, Repr
def somaticGate : GateInput → List (String × String)
  | .nonNoxiousABeta => [("iin_activity", "increase"), ("transmission_tendency", "inhibit")]
  | .noxiousADeltaC => [("iin_activity", "decrease"), ("transmission_tendency", "facilitate")]
theorem somaticGateNonNoxiousABeta : somaticGate .nonNoxiousABeta = [("iin_activity", "increase"), ("transmission_tendency", "inhibit")] := rfl
theorem somaticGateNoxiousADeltaC : somaticGate .noxiousADeltaC = [("iin_activity", "decrease"), ("transmission_tendency", "facilitate")] := rfl

inductive RvmCell where | onCell | offCell deriving DecidableEq, Repr
def somaticDescending : RvmCell → List (String × String)
  | .onCell => [("nociceptive_transmission", "facilitate")]
  | .offCell => [("nociceptive_transmission", "inhibit")]
theorem somaticDescendingOnCell : somaticDescending .onCell = [("nociceptive_transmission", "facilitate")] := rfl
theorem somaticDescendingOffCell : somaticDescending .offCell = [("nociceptive_transmission", "inhibit")] := rfl

inductive PainOrigin where | trueVisceral | parietal deriving DecidableEq, Repr
def visceralPainType : PainOrigin → List (String × String)
  | .trueVisceral => [("typical_localization", "diffuse")]
  | .parietal => [("typical_localization", "relatively_localized")]
theorem visceralPainTypeTrueVisceral : visceralPainType .trueVisceral = [("typical_localization", "diffuse")] := rfl
theorem visceralPainTypeParietal : visceralPainType .parietal = [("typical_localization", "relatively_localized")] := rfl

inductive ReferredMechanism where | convergence | facilitation deriving DecidableEq, Repr
def visceralReferredPain : ReferredMechanism → List (String × String)
  | .convergence => [("explanation", "shared_central_projection_neuron")]
  | .facilitation => [("explanation", "visceral_input_increases_somatic_pathway_excitability")]
theorem visceralReferredPainConvergence : visceralReferredPain .convergence = [("explanation", "shared_central_projection_neuron")] := rfl
theorem visceralReferredPainFacilitation : visceralReferredPain .facilitation = [("explanation", "visceral_input_increases_somatic_pathway_excitability")] := rfl

inductive ObjectDistance where | near | far deriving DecidableEq, Repr
def visionOpticsAccommodation : ObjectDistance → List (String × String)
  | .near => [("ciliary_muscle", "contracts"), ("zonules", "relax"), ("lens_curvature", "increases")]
  | .far => [("ciliary_muscle", "relaxes"), ("zonules", "tighten"), ("lens_curvature", "decreases")]
theorem visionOpticsAccommodationNear : visionOpticsAccommodation .near = [("ciliary_muscle", "contracts"), ("zonules", "relax"), ("lens_curvature", "increases")] := rfl
theorem visionOpticsAccommodationFar : visionOpticsAccommodation .far = [("ciliary_muscle", "relaxes"), ("zonules", "tighten"), ("lens_curvature", "decreases")] := rfl

inductive RefractiveState where | emmetropia | myopia | hyperopia | astigmatism | presbyopia deriving DecidableEq, Repr
def visionOpticsRefraction : RefractiveState → List (String × String)
  | .emmetropia => [("unaccommodated_focus", "retina"), ("optical_principle", "none")]
  | .myopia => [("unaccommodated_focus", "in_front_of_retina"), ("optical_principle", "diverging_lens")]
  | .hyperopia => [("unaccommodated_focus", "behind_retina"), ("optical_principle", "converging_lens")]
  | .astigmatism => [("unaccommodated_focus", "different_meridional_foci"), ("optical_principle", "meridional_correction")]
  | .presbyopia => [("unaccommodated_focus", "reduced_near_accommodation"), ("optical_principle", "near_addition_principle")]
theorem visionOpticsRefractionEmmetropia : visionOpticsRefraction .emmetropia = [("unaccommodated_focus", "retina"), ("optical_principle", "none")] := rfl
theorem visionOpticsRefractionMyopia : visionOpticsRefraction .myopia = [("unaccommodated_focus", "in_front_of_retina"), ("optical_principle", "diverging_lens")] := rfl
theorem visionOpticsRefractionHyperopia : visionOpticsRefraction .hyperopia = [("unaccommodated_focus", "behind_retina"), ("optical_principle", "converging_lens")] := rfl
theorem visionOpticsRefractionAstigmatism : visionOpticsRefraction .astigmatism = [("unaccommodated_focus", "different_meridional_foci"), ("optical_principle", "meridional_correction")] := rfl
theorem visionOpticsRefractionPresbyopia : visionOpticsRefraction .presbyopia = [("unaccommodated_focus", "reduced_near_accommodation"), ("optical_principle", "near_addition_principle")] := rfl

inductive IlluminatedEye where | left | right deriving DecidableEq, Repr
def visionPupilLightReflex : IlluminatedEye → List (String × String)
  | .left => [("left_pupil", "constriction"), ("right_pupil", "constriction")]
  | .right => [("left_pupil", "constriction"), ("right_pupil", "constriction")]
theorem visionPupilLightReflexLeft : visionPupilLightReflex .left = [("left_pupil", "constriction"), ("right_pupil", "constriction")] := rfl
theorem visionPupilLightReflexRight : visionPupilLightReflex .right = [("left_pupil", "constriction"), ("right_pupil", "constriction")] := rfl

inductive AqueousSite where | ciliaryProcess | posteriorChamber | pupil | anteriorChamber | trabecularMeshwork | schlemmCanal deriving DecidableEq, Repr
def visionAqueousFlow : AqueousSite → List (String × String)
  | .ciliaryProcess => [("next_site", "posterior_chamber")]
  | .posteriorChamber => [("next_site", "pupil")]
  | .pupil => [("next_site", "anterior_chamber")]
  | .anteriorChamber => [("next_site", "trabecular_meshwork")]
  | .trabecularMeshwork => [("next_site", "schlemm_canal")]
  | .schlemmCanal => [("next_site", "episcleral_venous_drainage")]
theorem visionAqueousFlowCiliaryProcess : visionAqueousFlow .ciliaryProcess = [("next_site", "posterior_chamber")] := rfl
theorem visionAqueousFlowPosteriorChamber : visionAqueousFlow .posteriorChamber = [("next_site", "pupil")] := rfl
theorem visionAqueousFlowPupil : visionAqueousFlow .pupil = [("next_site", "anterior_chamber")] := rfl
theorem visionAqueousFlowAnteriorChamber : visionAqueousFlow .anteriorChamber = [("next_site", "trabecular_meshwork")] := rfl
theorem visionAqueousFlowTrabecularMeshwork : visionAqueousFlow .trabecularMeshwork = [("next_site", "schlemm_canal")] := rfl
theorem visionAqueousFlowSchlemmCanal : visionAqueousFlow .schlemmCanal = [("next_site", "episcleral_venous_drainage")] := rfl

inductive RetinalCell where | pigmentEpithelium | photoreceptor | bipolar | horizontal | amacrine | ganglion deriving DecidableEq, Repr
def visionRetinaCell : RetinalCell → List (String × String)
  | .pigmentEpithelium => [("main_role", "photoreceptor_support_and_visual_cycle")]
  | .photoreceptor => [("main_role", "light_transduction")]
  | .bipolar => [("main_role", "vertical_signal_relay")]
  | .horizontal => [("main_role", "lateral_interaction")]
  | .amacrine => [("main_role", "inner_retinal_modulation")]
  | .ganglion => [("main_role", "action_potential_output")]
theorem visionRetinaCellPigmentEpithelium : visionRetinaCell .pigmentEpithelium = [("main_role", "photoreceptor_support_and_visual_cycle")] := rfl
theorem visionRetinaCellPhotoreceptor : visionRetinaCell .photoreceptor = [("main_role", "light_transduction")] := rfl
theorem visionRetinaCellBipolar : visionRetinaCell .bipolar = [("main_role", "vertical_signal_relay")] := rfl
theorem visionRetinaCellHorizontal : visionRetinaCell .horizontal = [("main_role", "lateral_interaction")] := rfl
theorem visionRetinaCellAmacrine : visionRetinaCell .amacrine = [("main_role", "inner_retinal_modulation")] := rfl
theorem visionRetinaCellGanglion : visionRetinaCell .ganglion = [("main_role", "action_potential_output")] := rfl

inductive PhotoreceptorKind where | rod | cone deriving DecidableEq, Repr
def visionRetinaRodCone : PhotoreceptorKind → List (String × String)
  | .rod => [("light_sensitivity", "higher"), ("acuity", "lower"), ("color_role", "scotopic_achromatic")]
  | .cone => [("light_sensitivity", "lower"), ("acuity", "higher"), ("color_role", "photopic_color")]
theorem visionRetinaRodConeRod : visionRetinaRodCone .rod = [("light_sensitivity", "higher"), ("acuity", "lower"), ("color_role", "scotopic_achromatic")] := rfl
theorem visionRetinaRodConeCone : visionRetinaRodCone .cone = [("light_sensitivity", "lower"), ("acuity", "higher"), ("color_role", "photopic_color")] := rfl

inductive RetinalRegion where | fovealCenter | peripheral | opticDisc deriving DecidableEq, Repr
def visionRetinaRegion : RetinalRegion → List (String × String)
  | .fovealCenter => [("photoreceptor_pattern", "cones")]
  | .peripheral => [("photoreceptor_pattern", "rod_rich")]
  | .opticDisc => [("photoreceptor_pattern", "no_photoreceptors")]
theorem visionRetinaRegionFovealCenter : visionRetinaRegion .fovealCenter = [("photoreceptor_pattern", "cones")] := rfl
theorem visionRetinaRegionPeripheral : visionRetinaRegion .peripheral = [("photoreceptor_pattern", "rod_rich")] := rfl
theorem visionRetinaRegionOpticDisc : visionRetinaRegion .opticDisc = [("photoreceptor_pattern", "no_photoreceptors")] := rfl

inductive LightState where | dark | light deriving DecidableEq, Repr
def visionPhototransductionState : LightState → List (String × String)
  | .dark => [("cgmp", "higher"), ("cng_channel", "open"), ("dark_current", "present"), ("potential", "relatively_depolarized"), ("glutamate_release", "higher")]
  | .light => [("cgmp", "lower"), ("cng_channel", "closes"), ("dark_current", "decreases"), ("potential", "hyperpolarizes"), ("glutamate_release", "decreases")]
theorem visionPhototransductionStateDark : visionPhototransductionState .dark = [("cgmp", "higher"), ("cng_channel", "open"), ("dark_current", "present"), ("potential", "relatively_depolarized"), ("glutamate_release", "higher")] := rfl
theorem visionPhototransductionStateLight : visionPhototransductionState .light = [("cgmp", "lower"), ("cng_channel", "closes"), ("dark_current", "decreases"), ("potential", "hyperpolarizes"), ("glutamate_release", "decreases")] := rfl

inductive PhotoStep where | photon | retinal11CisToAllTrans | rhodopsinActivation | transducinActivation | pdeActivation | cgmpDecrease | cngChannelClosure | hyperpolarization deriving DecidableEq, Repr
def visionPhototransductionStep : PhotoStep → List (String × String)
  | .photon => [("next_event", "retinal_11_cis_to_all_trans")]
  | .retinal11CisToAllTrans => [("next_event", "rhodopsin_activation")]
  | .rhodopsinActivation => [("next_event", "transducin_activation")]
  | .transducinActivation => [("next_event", "pde_activation")]
  | .pdeActivation => [("next_event", "cgmp_decrease")]
  | .cgmpDecrease => [("next_event", "cng_channel_closure")]
  | .cngChannelClosure => [("next_event", "hyperpolarization")]
  | .hyperpolarization => [("next_event", "glutamate_release_decrease")]
theorem visionPhototransductionStepPhoton : visionPhototransductionStep .photon = [("next_event", "retinal_11_cis_to_all_trans")] := rfl
theorem visionPhototransductionStepRetinal11CisToAllTrans : visionPhototransductionStep .retinal11CisToAllTrans = [("next_event", "rhodopsin_activation")] := rfl
theorem visionPhototransductionStepRhodopsinActivation : visionPhototransductionStep .rhodopsinActivation = [("next_event", "transducin_activation")] := rfl
theorem visionPhototransductionStepTransducinActivation : visionPhototransductionStep .transducinActivation = [("next_event", "pde_activation")] := rfl
theorem visionPhototransductionStepPdeActivation : visionPhototransductionStep .pdeActivation = [("next_event", "cgmp_decrease")] := rfl
theorem visionPhototransductionStepCgmpDecrease : visionPhototransductionStep .cgmpDecrease = [("next_event", "cng_channel_closure")] := rfl
theorem visionPhototransductionStepCngChannelClosure : visionPhototransductionStep .cngChannelClosure = [("next_event", "hyperpolarization")] := rfl
theorem visionPhototransductionStepHyperpolarization : visionPhototransductionStep .hyperpolarization = [("next_event", "glutamate_release_decrease")] := rfl

inductive ConeClass where | l | m | s deriving DecidableEq, Repr
def visionColorConePeak : ConeClass → List (String × String)
  | .l => [("approx_peak_nm", "564")]
  | .m => [("approx_peak_nm", "534")]
  | .s => [("approx_peak_nm", "420")]
theorem visionColorConePeakL : visionColorConePeak .l = [("approx_peak_nm", "564")] := rfl
theorem visionColorConePeakM : visionColorConePeak .m = [("approx_peak_nm", "534")] := rfl
theorem visionColorConePeakS : visionColorConePeak .s = [("approx_peak_nm", "420")] := rfl

inductive ColorLevel where | cone | postreceptor deriving DecidableEq, Repr
def visionColorEncoding : ColorLevel → List (String × String)
  | .cone => [("principle", "trichromatic_comparison")]
  | .postreceptor => [("principle", "opponent_processing")]
theorem visionColorEncodingCone : visionColorEncoding .cone = [("principle", "trichromatic_comparison")] := rfl
theorem visionColorEncodingPostreceptor : visionColorEncoding .postreceptor = [("principle", "opponent_processing")] := rfl

inductive CenterSurroundInput where | onCenterLight | onSurroundLight | offCenterLight | offSurroundLight deriving DecidableEq, Repr
def visionRetinaCenterSurround : CenterSurroundInput → List (String × String)
  | .onCenterLight => [("discharge_change", "increase")]
  | .onSurroundLight => [("discharge_change", "decrease")]
  | .offCenterLight => [("discharge_change", "decrease")]
  | .offSurroundLight => [("discharge_change", "increase")]
theorem visionRetinaCenterSurroundOnCenterLight : visionRetinaCenterSurround .onCenterLight = [("discharge_change", "increase")] := rfl
theorem visionRetinaCenterSurroundOnSurroundLight : visionRetinaCenterSurround .onSurroundLight = [("discharge_change", "decrease")] := rfl
theorem visionRetinaCenterSurroundOffCenterLight : visionRetinaCenterSurround .offCenterLight = [("discharge_change", "decrease")] := rfl
theorem visionRetinaCenterSurroundOffSurroundLight : visionRetinaCenterSurround .offSurroundLight = [("discharge_change", "increase")] := rfl

inductive RetinalSide where | leftNasal | leftTemporal | rightNasal | rightTemporal deriving DecidableEq, Repr
def visionPathwayRetinalProjection : RetinalSide → List (String × String)
  | .leftNasal => [("crossing", "crosses"), ("tract_side", "right")]
  | .leftTemporal => [("crossing", "stays"), ("tract_side", "left")]
  | .rightNasal => [("crossing", "crosses"), ("tract_side", "left")]
  | .rightTemporal => [("crossing", "stays"), ("tract_side", "right")]
theorem visionPathwayRetinalProjectionLeftNasal : visionPathwayRetinalProjection .leftNasal = [("crossing", "crosses"), ("tract_side", "right")] := rfl
theorem visionPathwayRetinalProjectionLeftTemporal : visionPathwayRetinalProjection .leftTemporal = [("crossing", "stays"), ("tract_side", "left")] := rfl
theorem visionPathwayRetinalProjectionRightNasal : visionPathwayRetinalProjection .rightNasal = [("crossing", "crosses"), ("tract_side", "left")] := rfl
theorem visionPathwayRetinalProjectionRightTemporal : visionPathwayRetinalProjection .rightTemporal = [("crossing", "stays"), ("tract_side", "right")] := rfl

inductive VisualField where | left | right deriving DecidableEq, Repr
def visionPathwayFieldProjection : VisualField → List (String × String)
  | .left => [("principal_tract_side", "right"), ("cortex_side", "right")]
  | .right => [("principal_tract_side", "left"), ("cortex_side", "left")]
theorem visionPathwayFieldProjectionLeft : visionPathwayFieldProjection .left = [("principal_tract_side", "right"), ("cortex_side", "right")] := rfl
theorem visionPathwayFieldProjectionRight : visionPathwayFieldProjection .right = [("principal_tract_side", "left"), ("cortex_side", "left")] := rfl

inductive IdealVisualLesion where | leftOpticNerve | rightOpticNerve | midlineChiasm | leftOpticTract | rightOpticTract deriving DecidableEq, Repr
def visionPathwayLesion : IdealVisualLesion → List (String × String)
  | .leftOpticNerve => [("ideal_field_defect", "left_monocular_loss")]
  | .rightOpticNerve => [("ideal_field_defect", "right_monocular_loss")]
  | .midlineChiasm => [("ideal_field_defect", "bitemporal_hemianopia")]
  | .leftOpticTract => [("ideal_field_defect", "right_homonymous_hemianopia")]
  | .rightOpticTract => [("ideal_field_defect", "left_homonymous_hemianopia")]
theorem visionPathwayLesionLeftOpticNerve : visionPathwayLesion .leftOpticNerve = [("ideal_field_defect", "left_monocular_loss")] := rfl
theorem visionPathwayLesionRightOpticNerve : visionPathwayLesion .rightOpticNerve = [("ideal_field_defect", "right_monocular_loss")] := rfl
theorem visionPathwayLesionMidlineChiasm : visionPathwayLesion .midlineChiasm = [("ideal_field_defect", "bitemporal_hemianopia")] := rfl
theorem visionPathwayLesionLeftOpticTract : visionPathwayLesion .leftOpticTract = [("ideal_field_defect", "right_homonymous_hemianopia")] := rfl
theorem visionPathwayLesionRightOpticTract : visionPathwayLesion .rightOpticTract = [("ideal_field_defect", "left_homonymous_hemianopia")] := rfl

inductive LightTransition where | brightToDark | darkToBright deriving DecidableEq, Repr
def visionAdaptation : LightTransition → List (String × String)
  | .brightToDark => [("time_course", "slower_cone_then_rod"), ("principal_mechanism", "photopigment_regeneration_and_neural_adjustment")]
  | .darkToBright => [("time_course", "rapid"), ("principal_mechanism", "photopigment_bleaching_and_neural_adjustment")]
theorem visionAdaptationBrightToDark : visionAdaptation .brightToDark = [("time_course", "slower_cone_then_rod"), ("principal_mechanism", "photopigment_regeneration_and_neural_adjustment")] := rfl
theorem visionAdaptationDarkToBright : visionAdaptation .darkToBright = [("time_course", "rapid"), ("principal_mechanism", "photopigment_bleaching_and_neural_adjustment")] := rfl

inductive DepthCue where | binocular | monocular deriving DecidableEq, Repr
def visionStereopsis : DepthCue → List (String × String)
  | .binocular => [("basis", "retinal_disparity")]
  | .monocular => [("basis", "perspective_and_other_monocular_cues")]
theorem visionStereopsisBinocular : visionStereopsis .binocular = [("basis", "retinal_disparity")] := rfl
theorem visionStereopsisMonocular : visionStereopsis .monocular = [("basis", "perspective_and_other_monocular_cues")] := rfl

inductive MiddleEarPart where | tympanicMembrane | ossicles | eustachianTube | roundWindow deriving DecidableEq, Repr
def hearingMiddleStructure : MiddleEarPart → List (String × String)
  | .tympanicMembrane => [("main_function", "air_pressure_to_mechanical_vibration")]
  | .ossicles => [("main_function", "mechanical_transmission_and_impedance_matching")]
  | .eustachianTube => [("main_function", "pressure_equalization")]
  | .roundWindow => [("main_function", "permits_cochlear_fluid_displacement")]
theorem hearingMiddleStructureTympanicMembrane : hearingMiddleStructure .tympanicMembrane = [("main_function", "air_pressure_to_mechanical_vibration")] := rfl
theorem hearingMiddleStructureOssicles : hearingMiddleStructure .ossicles = [("main_function", "mechanical_transmission_and_impedance_matching")] := rfl
theorem hearingMiddleStructureEustachianTube : hearingMiddleStructure .eustachianTube = [("main_function", "pressure_equalization")] := rfl
theorem hearingMiddleStructureRoundWindow : hearingMiddleStructure .roundWindow = [("main_function", "permits_cochlear_fluid_displacement")] := rfl

inductive SoundConduction where | air | bone deriving DecidableEq, Repr
def hearingConductionPath : SoundConduction → List (String × String)
  | .air => [("path", "ear_canal_tympanum_ossicles_oval_window_cochlea")]
  | .bone => [("path", "skull_cochlear_bone_cochlear_fluid")]
theorem hearingConductionPathAir : hearingConductionPath .air = [("path", "ear_canal_tympanum_ossicles_oval_window_cochlea")] := rfl
theorem hearingConductionPathBone : hearingConductionPath .bone = [("path", "skull_cochlear_bone_cochlear_fluid")] := rfl

inductive IdealAuditorySite where | externalOrMiddleEar | hairCellOrAuditoryNerve deriving DecidableEq, Repr
def hearingConductionImpairment : IdealAuditorySite → List (String × String)
  | .externalOrMiddleEar => [("mechanistic_class", "conductive")]
  | .hairCellOrAuditoryNerve => [("mechanistic_class", "sensorineural")]
theorem hearingConductionImpairmentExternalOrMiddleEar : hearingConductionImpairment .externalOrMiddleEar = [("mechanistic_class", "conductive")] := rfl
theorem hearingConductionImpairmentHairCellOrAuditoryNerve : hearingConductionImpairment .hairCellOrAuditoryNerve = [("mechanistic_class", "sensorineural")] := rfl

inductive CochlearChamber where | scalaVestibuli | scalaMedia | scalaTympani deriving DecidableEq, Repr
def hearingCochleaChamber : CochlearChamber → List (String × String)
  | .scalaVestibuli => [("fluid", "perilymph")]
  | .scalaMedia => [("fluid", "endolymph")]
  | .scalaTympani => [("fluid", "perilymph")]
theorem hearingCochleaChamberScalaVestibuli : hearingCochleaChamber .scalaVestibuli = [("fluid", "perilymph")] := rfl
theorem hearingCochleaChamberScalaMedia : hearingCochleaChamber .scalaMedia = [("fluid", "endolymph")] := rfl
theorem hearingCochleaChamberScalaTympani : hearingCochleaChamber .scalaTympani = [("fluid", "perilymph")] := rfl

inductive CochlearFluid where | endolymph | perilymph deriving DecidableEq, Repr
def hearingCochleaFluid : CochlearFluid → List (String × String)
  | .endolymph => [("potassium", "high"), ("sodium", "low")]
  | .perilymph => [("potassium", "low"), ("sodium", "high")]
theorem hearingCochleaFluidEndolymph : hearingCochleaFluid .endolymph = [("potassium", "high"), ("sodium", "low")] := rfl
theorem hearingCochleaFluidPerilymph : hearingCochleaFluid .perilymph = [("potassium", "low"), ("sodium", "high")] := rfl

inductive SoundFrequency where | high | low deriving DecidableEq, Repr
def hearingCochleaTonotopy : SoundFrequency → List (String × String)
  | .high => [("peak_displacement_region", "base")]
  | .low => [("peak_displacement_region", "apex")]
theorem hearingCochleaTonotopyHigh : hearingCochleaTonotopy .high = [("peak_displacement_region", "base")] := rfl
theorem hearingCochleaTonotopyLow : hearingCochleaTonotopy .low = [("peak_displacement_region", "apex")] := rfl

inductive HairDeflection where | towardTaller | towardShorter deriving DecidableEq, Repr
def hearingCochleaHairDeflection : HairDeflection → List (String × String)
  | .towardTaller => [("mech_channel", "increases_opening"), ("potassium_influx", "increases"), ("potential", "depolarizes"), ("release", "increases")]
  | .towardShorter => [("mech_channel", "decreases_opening"), ("potassium_influx", "decreases"), ("potential", "hyperpolarizes"), ("release", "decreases")]
theorem hearingCochleaHairDeflectionTowardTaller : hearingCochleaHairDeflection .towardTaller = [("mech_channel", "increases_opening"), ("potassium_influx", "increases"), ("potential", "depolarizes"), ("release", "increases")] := rfl
theorem hearingCochleaHairDeflectionTowardShorter : hearingCochleaHairDeflection .towardShorter = [("mech_channel", "decreases_opening"), ("potassium_influx", "decreases"), ("potential", "hyperpolarizes"), ("release", "decreases")] := rfl

inductive HairCellType where | inner | outer deriving DecidableEq, Repr
def hearingCochleaHairType : HairCellType → List (String × String)
  | .inner => [("primary_role", "afferent_sound_encoding")]
  | .outer => [("primary_role", "cochlear_amplification_via_electromotility")]
theorem hearingCochleaHairTypeInner : hearingCochleaHairType .inner = [("primary_role", "afferent_sound_encoding")] := rfl
theorem hearingCochleaHairTypeOuter : hearingCochleaHairType .outer = [("primary_role", "cochlear_amplification_via_electromotility")] := rfl

inductive VoltageChange where | depolarization | hyperpolarization deriving DecidableEq, Repr
def hearingCochleaOhcVoltage : VoltageChange → List (String × String)
  | .depolarization => [("outer_hair_cell_length", "shortens")]
  | .hyperpolarization => [("outer_hair_cell_length", "lengthens")]
theorem hearingCochleaOhcVoltageDepolarization : hearingCochleaOhcVoltage .depolarization = [("outer_hair_cell_length", "shortens")] := rfl
theorem hearingCochleaOhcVoltageHyperpolarization : hearingCochleaOhcVoltage .hyperpolarization = [("outer_hair_cell_length", "lengthens")] := rfl

inductive AuditorySignal where | cmp | cap deriving DecidableEq, Repr
def hearingElectricSignal : AuditorySignal → List (String × String)
  | .cmp => [("origin", "summed_hair_cell_receptor_potentials"), ("polarity_follows_sound_phase", "yes")]
  | .cap => [("origin", "summed_auditory_nerve_action_potentials"), ("polarity_follows_sound_phase", "no")]
theorem hearingElectricSignalCmp : hearingElectricSignal .cmp = [("origin", "summed_hair_cell_receptor_potentials"), ("polarity_follows_sound_phase", "yes")] := rfl
theorem hearingElectricSignalCap : hearingElectricSignal .cap = [("origin", "summed_auditory_nerve_action_potentials"), ("polarity_follows_sound_phase", "no")] := rfl

inductive AuditoryRelay where | auditoryNerve | cochlearNuclei | brainstemPathways | inferiorColliculus | medialGeniculate deriving DecidableEq, Repr
def hearingPathwayRelay : AuditoryRelay → List (String × String)
  | .auditoryNerve => [("next_major_relay", "ipsilateral_cochlear_nuclei")]
  | .cochlearNuclei => [("next_major_relay", "bilateral_brainstem_pathways")]
  | .brainstemPathways => [("next_major_relay", "inferior_colliculus")]
  | .inferiorColliculus => [("next_major_relay", "medial_geniculate")]
  | .medialGeniculate => [("next_major_relay", "auditory_cortex")]
theorem hearingPathwayRelayAuditoryNerve : hearingPathwayRelay .auditoryNerve = [("next_major_relay", "ipsilateral_cochlear_nuclei")] := rfl
theorem hearingPathwayRelayCochlearNuclei : hearingPathwayRelay .cochlearNuclei = [("next_major_relay", "bilateral_brainstem_pathways")] := rfl
theorem hearingPathwayRelayBrainstemPathways : hearingPathwayRelay .brainstemPathways = [("next_major_relay", "inferior_colliculus")] := rfl
theorem hearingPathwayRelayInferiorColliculus : hearingPathwayRelay .inferiorColliculus = [("next_major_relay", "medial_geniculate")] := rfl
theorem hearingPathwayRelayMedialGeniculate : hearingPathwayRelay .medialGeniculate = [("next_major_relay", "auditory_cortex")] := rfl

inductive VestibularSensor where | semicircularCanal | utricle | saccule deriving DecidableEq, Repr
def balanceSensor : VestibularSensor → List (String × String)
  | .semicircularCanal => [("main_signal", "angular_acceleration")]
  | .utricle => [("main_signal", "mainly_horizontal_linear_acceleration_and_tilt")]
  | .saccule => [("main_signal", "mainly_vertical_linear_acceleration_and_tilt")]
theorem balanceSensorSemicircularCanal : balanceSensor .semicircularCanal = [("main_signal", "angular_acceleration")] := rfl
theorem balanceSensorUtricle : balanceSensor .utricle = [("main_signal", "mainly_horizontal_linear_acceleration_and_tilt")] := rfl
theorem balanceSensorSaccule : balanceSensor .saccule = [("main_signal", "mainly_vertical_linear_acceleration_and_tilt")] := rfl

inductive VestibularDeflection where | towardKinocilium | awayFromKinocilium deriving DecidableEq, Repr
def balanceHairDirection : VestibularDeflection → List (String × String)
  | .towardKinocilium => [("potential", "depolarizes"), ("afferent_rate", "increases")]
  | .awayFromKinocilium => [("potential", "hyperpolarizes"), ("afferent_rate", "decreases")]
theorem balanceHairDirectionTowardKinocilium : balanceHairDirection .towardKinocilium = [("potential", "depolarizes"), ("afferent_rate", "increases")] := rfl
theorem balanceHairDirectionAwayFromKinocilium : balanceHairDirection .awayFromKinocilium = [("potential", "hyperpolarizes"), ("afferent_rate", "decreases")] := rfl

inductive RotationPhase where | start | steadyAfterAdaptation | stop deriving DecidableEq, Repr
def balanceAngularPhase : RotationPhase → List (String × String)
  | .start => [("cupula_response", "transient_deflection")]
  | .steadyAfterAdaptation => [("cupula_response", "returns_toward_baseline")]
  | .stop => [("cupula_response", "opposite_transient_deflection")]
theorem balanceAngularPhaseStart : balanceAngularPhase .start = [("cupula_response", "transient_deflection")] := rfl
theorem balanceAngularPhaseSteadyAfterAdaptation : balanceAngularPhase .steadyAfterAdaptation = [("cupula_response", "returns_toward_baseline")] := rfl
theorem balanceAngularPhaseStop : balanceAngularPhase .stop = [("cupula_response", "opposite_transient_deflection")] := rfl

inductive IdealRotation where | startLeft | startRight | stopAfterLeft | stopAfterRight deriving DecidableEq, Repr
def balanceNystagmus : IdealRotation → List (String × String)
  | .startLeft => [("fast_phase", "left"), ("slow_phase", "right")]
  | .startRight => [("fast_phase", "right"), ("slow_phase", "left")]
  | .stopAfterLeft => [("fast_phase", "right"), ("slow_phase", "left")]
  | .stopAfterRight => [("fast_phase", "left"), ("slow_phase", "right")]
theorem balanceNystagmusStartLeft : balanceNystagmus .startLeft = [("fast_phase", "left"), ("slow_phase", "right")] := rfl
theorem balanceNystagmusStartRight : balanceNystagmus .startRight = [("fast_phase", "right"), ("slow_phase", "left")] := rfl
theorem balanceNystagmusStopAfterLeft : balanceNystagmus .stopAfterLeft = [("fast_phase", "right"), ("slow_phase", "left")] := rfl
theorem balanceNystagmusStopAfterRight : balanceNystagmus .stopAfterRight = [("fast_phase", "left"), ("slow_phase", "right")] := rfl

inductive OlfactoryCode where | receptorCell | population deriving DecidableEq, Repr
def chemicalOlfactionCoding : OlfactoryCode → List (String × String)
  | .receptorCell => [("coding_principle", "typically_one_receptor_type_multiple_odorants")]
  | .population => [("coding_principle", "combinatorial_response_pattern")]
theorem chemicalOlfactionCodingReceptorCell : chemicalOlfactionCoding .receptorCell = [("coding_principle", "typically_one_receptor_type_multiple_odorants")] := rfl
theorem chemicalOlfactionCodingPopulation : chemicalOlfactionCoding .population = [("coding_principle", "combinatorial_response_pattern")] := rfl

inductive TasteKind where | salty | sour | sweet | bitter | umami deriving DecidableEq, Repr
def chemicalTasteModalities : TasteKind → List (String × String)
  | .salty => [("representative_receptor_or_signal", "sodium_related_channel")]
  | .sour => [("representative_receptor_or_signal", "proton_related_transduction")]
  | .sweet => [("representative_receptor_or_signal", "t1r2_t1r3")]
  | .bitter => [("representative_receptor_or_signal", "t2r_family")]
  | .umami => [("representative_receptor_or_signal", "t1r1_t1r3")]
theorem chemicalTasteModalitiesSalty : chemicalTasteModalities .salty = [("representative_receptor_or_signal", "sodium_related_channel")] := rfl
theorem chemicalTasteModalitiesSour : chemicalTasteModalities .sour = [("representative_receptor_or_signal", "proton_related_transduction")] := rfl
theorem chemicalTasteModalitiesSweet : chemicalTasteModalities .sweet = [("representative_receptor_or_signal", "t1r2_t1r3")] := rfl
theorem chemicalTasteModalitiesBitter : chemicalTasteModalities .bitter = [("representative_receptor_or_signal", "t2r_family")] := rfl
theorem chemicalTasteModalitiesUmami : chemicalTasteModalities .umami = [("representative_receptor_or_signal", "t1r1_t1r3")] := rfl

inductive TasteGpcrStep where | gpcrActivation | plcActivation | ip3Increase | intracellularCalciumRelease | trpm5Activation deriving DecidableEq, Repr
def chemicalTasteGpcr : TasteGpcrStep → List (String × String)
  | .gpcrActivation => [("next_major_event", "plc_activation")]
  | .plcActivation => [("next_major_event", "ip3_increase")]
  | .ip3Increase => [("next_major_event", "intracellular_calcium_release")]
  | .intracellularCalciumRelease => [("next_major_event", "trpm5_activation")]
  | .trpm5Activation => [("next_major_event", "depolarization")]
theorem chemicalTasteGpcrGpcrActivation : chemicalTasteGpcr .gpcrActivation = [("next_major_event", "plc_activation")] := rfl
theorem chemicalTasteGpcrPlcActivation : chemicalTasteGpcr .plcActivation = [("next_major_event", "ip3_increase")] := rfl
theorem chemicalTasteGpcrIp3Increase : chemicalTasteGpcr .ip3Increase = [("next_major_event", "intracellular_calcium_release")] := rfl
theorem chemicalTasteGpcrIntracellularCalciumRelease : chemicalTasteGpcr .intracellularCalciumRelease = [("next_major_event", "trpm5_activation")] := rfl
theorem chemicalTasteGpcrTrpm5Activation : chemicalTasteGpcr .trpm5Activation = [("next_major_event", "depolarization")] := rfl

inductive ChemicalSense where | olfaction | gustation deriving DecidableEq, Repr
def chemicalCentralPath : ChemicalSense → List (String × String)
  | .olfaction => [("principal_route", "olfactory_bulb_primary_olfactory_cortex")]
  | .gustation => [("principal_route", "nucleus_of_solitary_tract_thalamus_gustatory_cortex")]
theorem chemicalCentralPathOlfaction : chemicalCentralPath .olfaction = [("principal_route", "olfactory_bulb_primary_olfactory_cortex")] := rfl
theorem chemicalCentralPathGustation : chemicalCentralPath .gustation = [("principal_route", "nucleus_of_solitary_tract_thalamus_gustatory_cortex")] := rfl

def thresholdReached (v t : Int) : Bool := decide (t ≤ v)
theorem thresholdAt (t : Int) : thresholdReached t t = true := by simp [thresholdReached]
theorem thresholdBelow (v t : Int) (h : v<t) : thresholdReached v t=false := by simp [thresholdReached, show ¬ t≤v by omega]
theorem thresholdMonotonic (v w t : Int) (h : v≤w) (ht : thresholdReached v t=true) : thresholdReached w t=true := by
  simp [thresholdReached] at *
  omega

def imageNumerator (h : Int) := 15*h
theorem imageZero : imageNumerator 0=0 := rfl
theorem imageExample : imageNumerator 1500=22500 := rfl
theorem imageAdditive (a b : Int) : imageNumerator (a+b)=imageNumerator a+imageNumerator b := by simp [imageNumerator, Int.mul_add]
theorem imageDenomPositive (d : Int) (hd : 0<d) : 0<d := hd

def acuityNumerator : Int := 1000
theorem acuityExample : acuityNumerator=1000 := rfl
theorem acuityPositive : 0<acuityNumerator := by decide
-- Cross multiplication expresses reciprocal ordering for positive denominators.
theorem acuityOrder (a b : Int) (h2 : a<b) : acuityNumerator*a < acuityNumerator*b := by
  unfold acuityNumerator
  omega

def resonanceDenominator (l : Int) := 4*l
theorem resonanceExample : resonanceDenominator 25=100 := rfl
theorem resonancePositive (l : Int) (h : 0<l) : 0<resonanceDenominator l := by unfold resonanceDenominator; omega
theorem resonanceDouble (l : Int) : resonanceDenominator (2*l)=2*resonanceDenominator l := by unfold resonanceDenominator; omega

def gainNumerator (a l : Int) := a*l
theorem gainExample : gainNumerator 55000 1300=71500000 := rfl
theorem gainPositive (a l : Int) (ha : 0<a) (hl : 0<l) : 0<gainNumerator a l := Int.mul_pos ha hl
theorem gainDenomPositive (a : Int) (ha : 0<a) : 0<1000*a := by omega
theorem gainAreaLinearity (a b l : Int) : gainNumerator (a+b) l=gainNumerator a l+gainNumerator b l := by simp [gainNumerator, Int.add_mul]

def apicalVoltage (cell endolymph : Int) := cell-endolymph
theorem apicalExample : apicalVoltage (-70) 80 = -150 := rfl
theorem apicalEqual (a : Int) : apicalVoltage a a=0 := by simp [apicalVoltage]
theorem apicalReferenceInvariant (a b shift : Int) : apicalVoltage (a+shift) (b+shift)=apicalVoltage a b := by unfold apicalVoltage; omega


-- Cross-rule consistency: these theorems concern the actual returned model fields.
def fieldValue (key : String) (fields : List (String × String)) : Option String :=
  (fields.find? (fun p => p.1 == key)).map Prod.snd

theorem consensualPupil (eye : IlluminatedEye) :
    fieldValue "left_pupil" (visionPupilLightReflex eye) =
    fieldValue "right_pupil" (visionPupilLightReflex eye) := by cases eye <;> decide

theorem leftHemifieldConvergence :
    fieldValue "tract_side" (visionPathwayRetinalProjection .leftNasal) =
      fieldValue "principal_tract_side" (visionPathwayFieldProjection .left) ∧
    fieldValue "tract_side" (visionPathwayRetinalProjection .rightTemporal) =
      fieldValue "principal_tract_side" (visionPathwayFieldProjection .left) := by decide

theorem rightHemifieldConvergence :
    fieldValue "tract_side" (visionPathwayRetinalProjection .rightNasal) =
      fieldValue "principal_tract_side" (visionPathwayFieldProjection .right) ∧
    fieldValue "tract_side" (visionPathwayRetinalProjection .leftTemporal) =
      fieldValue "principal_tract_side" (visionPathwayFieldProjection .right) := by decide

theorem nystagmusPhasesOppose (p : IdealRotation) :
    fieldValue "fast_phase" (balanceNystagmus p) ≠
      fieldValue "slow_phase" (balanceNystagmus p) := by cases p <;> decide

theorem nystagmusStopReverses :
    fieldValue "fast_phase" (balanceNystagmus .startLeft) =
      fieldValue "slow_phase" (balanceNystagmus .stopAfterLeft) ∧
    fieldValue "fast_phase" (balanceNystagmus .startRight) =
      fieldValue "slow_phase" (balanceNystagmus .stopAfterRight) := by decide

end Sensation
