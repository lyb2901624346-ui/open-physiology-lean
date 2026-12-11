import Neural
import CellCli
import RespirationCli
namespace NeuralCli
open Neural
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def frac (n d : Int) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runNeuralRule : List String → Except String String
 | ["neural.neuron.region",x] => do
   match ← choose x ([("dendrite", .dendrite), ("soma", .soma), ("axon_initial_segment", .axonInitialSegment), ("axon", .axon), ("terminal", .terminal)] : List (String × NeuronRegionCase)) with
   | some v => return ok ((neuronRegion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.neuron.fiber_profile",x] => do
   match ← choose x ([("a_alpha", .aAlpha), ("a_beta", .aBeta), ("a_gamma", .aGamma), ("a_delta", .aDelta), ("b", .b), ("c_dorsal_root", .cDorsalRoot), ("c_sympathetic", .cSympathetic)] : List (String × NeuronFiberProfileCase)) with
   | some v => return ok ((neuronFiberProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.neuron.conduction_factor",x] => do
   match ← choose x ([("larger_diameter", .largerDiameter), ("intact_myelin_vs_unmyelinated", .intactMyelinVsUnmyelinated), ("demyelination", .demyelination)] : List (String × NeuronConductionFactorCase)) with
   | some v => return ok ((neuronConductionFactor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.neuron.axonal_transport",x] => do
   match ← choose x ([("anterograde", .anterograde), ("retrograde", .retrograde)] : List (String × NeuronAxonalTransportCase)) with
   | some v => return ok ((neuronAxonalTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.glia.cell_type",x] => do
   match ← choose x ([("astrocyte", .astrocyte), ("oligodendrocyte", .oligodendrocyte), ("schwann", .schwann), ("microglia", .microglia)] : List (String × GliaCellTypeCase)) with
   | some v => return ok ((gliaCellType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.glia.astrocyte",x] => do
   match ← choose x ([("potassium_buffering", .potassiumBuffering), ("glutamate_recycling", .glutamateRecycling), ("barrier_support", .barrierSupport)] : List (String × GliaAstrocyteCase)) with
   | some v => return ok ((gliaAstrocyte v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.kind",x] => do
   match ← choose x ([("electrical", .electrical), ("chemical", .chemical)] : List (String × SynapseKindCase)) with
   | some v => return ok ((synapseKind v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.delivery",x] => do
   match ← choose x ([("directed", .directed), ("nondirected", .nondirected)] : List (String × SynapseDeliveryCase)) with
   | some v => return ok ((synapseDelivery v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.release_stage",x] => do
   match ← choose x ([("action_potential", .actionPotential), ("presynaptic_depolarization", .presynapticDepolarization), ("voltage_gated_calcium_channel_opening", .voltageGatedCalciumChannelOpening), ("calcium_influx", .calciumInflux), ("vesicle_fusion", .vesicleFusion), ("transmitter_release", .transmitterRelease)] : List (String × SynapseReleaseStageCase)) with
   | some v => return ok ((synapseReleaseStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.vesicle_proteins",x] => do
   match ← choose x ([("synapsin", .synapsin), ("rab", .rab), ("snare", .snare), ("synaptotagmin", .synaptotagmin)] : List (String × SynapseVesicleProteinsCase)) with
   | some v => return ok ((synapseVesicleProteins v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.calcium_effect",x] => do
   match ← choose x ([("increase", .increase), ("decrease", .decrease)] : List (String × SynapseCalciumEffectCase)) with
   | some v => return ok ((synapseCalciumEffect v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.clearance",x] => do
   match ← choose x ([("acetylcholine", .acetylcholine), ("glutamate", .glutamate), ("norepinephrine", .norepinephrine)] : List (String × SynapseClearanceCase)) with
   | some v => return ok ((synapseClearance v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.psp",x] => do
   match ← choose x ([("fast_epsp", .fastEpsp), ("slow_epsp", .slowEpsp), ("fast_ipsp", .fastIpsp), ("slow_ipsp", .slowIpsp)] : List (String × SynapsePspCase)) with
   | some v => return ok ((synapsePsp v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.synapse.nmda",x] => do
   match ← choose x ([("agonists_absent", .agonistsAbsent), ("agonists_present_mg_blocked", .agonistsPresentMgBlocked), ("agonists_present_block_relieved", .agonistsPresentBlockRelieved)] : List (String × SynapseNmdaCase)) with
   | some v => return ok ((synapseNmda v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.plasticity.kind",x] => do
   match ← choose x ([("facilitation", .facilitation), ("depression", .depression), ("post_tetanic_potentiation", .postTetanicPotentiation), ("ltp", .ltp), ("ltd", .ltd)] : List (String × PlasticityKindCase)) with
   | some v => return ok ((plasticityKind v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.plasticity.ca1",x] => do
   match ← choose x ([("strong", .strong), ("moderate_sustained", .moderateSustained)] : List (String × PlasticityCa1Case)) with
   | some v => return ok ((plasticityCa1 v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.plasticity.habituation",x] => do
   match ← choose x ([("habituation", .habituation), ("sensitization", .sensitization)] : List (String × PlasticityHabituationCase)) with
   | some v => return ok ((plasticityHabituation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.transmitter.family",x] => do
   match ← choose x ([("acetylcholine", .acetylcholine), ("dopamine", .dopamine), ("norepinephrine", .norepinephrine), ("serotonin", .serotonin), ("glutamate", .glutamate), ("gaba", .gaba), ("glycine", .glycine), ("substance_p", .substanceP), ("atp", .atp), ("adenosine", .adenosine), ("nitric_oxide", .nitricOxide), ("endocannabinoid", .endocannabinoid)] : List (String × TransmitterFamilyCase)) with
   | some v => return ok ((transmitterFamily v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.transmitter.receptor_kind",x] => do
   match ← choose x ([("ionotropic", .ionotropic), ("metabotropic", .metabotropic)] : List (String × TransmitterReceptorKindCase)) with
   | some v => return ok ((transmitterReceptorKind v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.transmitter.signaling",x] => do
   match ← choose x ([("nicotinic", .nicotinic), ("m1_m3_m5", .m1M3M5), ("m2_m4", .m2M4), ("d1_d5", .d1D5), ("d2_d3_d4", .d2D3D4), ("alpha1", .alpha1), ("alpha2", .alpha2), ("beta1_beta2_beta3", .beta1Beta2Beta3), ("ht1", .ht1), ("ht2", .ht2), ("ht3", .ht3), ("ht4_ht6_ht7", .ht4Ht6Ht7), ("ht5", .ht5), ("a1_a3", .a1A3), ("a2a_a2b", .a2AA2B), ("p2x", .p2X), ("p2y", .p2Y), ("mglur1_mglur5", .mglur1Mglur5), ("mglur2_mglur3", .mglur2Mglur3), ("mglur4_mglur6_mglur7_mglur8", .mglur4Mglur6Mglur7Mglur8), ("ampa_kainate", .ampaKainate), ("nmda", .nmda), ("gabaa", .gabaa), ("gabab", .gabab), ("glycine", .glycine)] : List (String × TransmitterSignalingCase)) with
   | some v => return ok ((transmitterSignaling v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.transmitter.catecholamine",x] => do
   match ← choose x ([("tyrosine", .tyrosine), ("l_dopa", .lDopa), ("dopamine", .dopamine), ("norepinephrine", .norepinephrine)] : List (String × TransmitterCatecholamineCase)) with
   | some v => return ok ((transmitterCatecholamine v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.transmitter.presynaptic",x] => do
   match ← choose x ([("autoreceptor", .autoreceptor), ("heteroreceptor", .heteroreceptor)] : List (String × TransmitterPresynapticCase)) with
   | some v => return ok ((transmitterPresynaptic v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.reflex.circuit",x] => do
   match ← choose x ([("serial", .serial), ("divergence", .divergence), ("convergence", .convergence), ("recurrent", .recurrent)] : List (String × ReflexCircuitCase)) with
   | some v => return ok ((reflexCircuit v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.reflex.inhibition",x] => do
   match ← choose x ([("collateral", .collateral), ("recurrent", .recurrent)] : List (String × ReflexInhibitionCase)) with
   | some v => return ok ((reflexInhibition v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.reflex.presynaptic_modulation",x] => do
   match ← choose x ([("inhibition", .inhibition), ("facilitation", .facilitation)] : List (String × ReflexPresynapticModulationCase)) with
   | some v => return ok ((reflexPresynapticModulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sensory.ascending_route",x] => do
   match ← choose x ([("fine_touch", .fineTouch), ("conscious_proprioception", .consciousProprioception), ("vibration", .vibration), ("pain", .pain), ("temperature", .temperature), ("crude_touch", .crudeTouch)] : List (String × SensoryAscendingRouteCase)) with
   | some v => return ok ((sensoryAscendingRoute v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sensory.hypothetical_hemicord",x] => do
   match ← choose x ([("left", .left), ("right", .right)] : List (String × SensoryHypotheticalHemicordCase)) with
   | some v => return ok ((sensoryHypotheticalHemicord v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sensory.cortex_map",x] => do
   match ← choose x ([("leg_foot", .legFoot), ("trunk_arm", .trunkArm), ("face", .face)] : List (String × SensoryCortexMapCase)) with
   | some v => return ok ((sensoryCortexMap v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sensory.thalamic_projection",x] => do
   match ← choose x ([("specific", .specific), ("nonspecific", .nonspecific)] : List (String × SensoryThalamicProjectionCase)) with
   | some v => return ok ((sensoryThalamicProjection v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.movement_type",x] => do
   match ← choose x ([("reflex", .reflex), ("voluntary", .voluntary), ("rhythmic", .rhythmic)] : List (String × MotorMovementTypeCase)) with
   | some v => return ok ((motorMovementType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.control_level",x] => do
   match ← choose x ([("planning_network", .planningNetwork), ("program_network", .programNetwork), ("execution_network", .executionNetwork)] : List (String × MotorControlLevelCase)) with
   | some v => return ok ((motorControlLevel v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.motor_neuron",x] => do
   match ← choose x ([("alpha", .alpha), ("gamma", .gamma)] : List (String × MotorMotorNeuronCase)) with
   | some v => return ok ((motorMotorNeuron v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.spindle_response",x] => do
   match ← choose x ([("passive_stretch", .passiveStretch), ("gamma_at_fixed_muscle_length", .gammaAtFixedMuscleLength), ("alpha_only_with_spindle_unloading", .alphaOnlyWithSpindleUnloading), ("alpha_gamma_coactivation", .alphaGammaCoactivation)] : List (String × MotorSpindleResponseCase)) with
   | some v => return ok ((motorSpindleResponse v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.stretch_reflex",x] => do
   match ← choose x ([("tendon_reflex", .tendonReflex), ("muscle_tone", .muscleTone)] : List (String × MotorStretchReflexCase)) with
   | some v => return ok ((motorStretchReflex v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.crossed_extensor",x] => do
   match ← choose x ([("left", .left), ("right", .right)] : List (String × MotorCrossedExtensorCase)) with
   | some v => return ok ((motorCrossedExtensor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.reciprocal",x] => do
   match ← choose x ([("homonymous_motor", .homonymousMotor), ("antagonist_motor", .antagonistMotor)] : List (String × MotorReciprocalCase)) with
   | some v => return ok ((motorReciprocal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.spinal_shock",x] => do
   match ← choose x ([("early", .early), ("after_recovery", .afterRecovery)] : List (String × MotorSpinalShockCase)) with
   | some v => return ok ((motorSpinalShock v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.rigidity",x] => do
   match ← choose x ([("alpha", .alpha), ("gamma", .gamma)] : List (String × MotorRigidityCase)) with
   | some v => return ok ((motorRigidity v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.basal_pathway",x] => do
   match ← choose x ([("direct", .direct), ("indirect", .indirect)] : List (String × MotorBasalPathwayCase)) with
   | some v => return ok ((motorBasalPathway v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.basal_dopamine",x] => do
   match ← choose x ([("d1", .d1), ("d2", .d2)] : List (String × MotorBasalDopamineCase)) with
   | some v => return ok ((motorBasalDopamine v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.cerebellar_zone",x] => do
   match ← choose x ([("vestibulocerebellum", .vestibulocerebellum), ("spinocerebellum", .spinocerebellum), ("cerebrocerebellum", .cerebrocerebellum)] : List (String × MotorCerebellarZoneCase)) with
   | some v => return ok ((motorCerebellarZone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.cortical_region",x] => do
   match ← choose x ([("primary_motor", .primaryMotor), ("premotor", .premotor), ("supplementary_motor", .supplementaryMotor)] : List (String × MotorCorticalRegionCase)) with
   | some v => return ok ((motorCorticalRegion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.corticospinal",x] => do
   match ← choose x ([("lateral", .lateral), ("anterior", .anterior)] : List (String × MotorCorticospinalCase)) with
   | some v => return ok ((motorCorticospinal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.motor.ideal_lesion",x] => do
   match ← choose x ([("upper_after_acute_phase", .upperAfterAcutePhase), ("lower", .lower)] : List (String × MotorIdealLesionCase)) with
   | some v => return ok ((motorIdealLesion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.branch",x] => do
   match ← choose x ([("sympathetic", .sympathetic), ("parasympathetic", .parasympathetic)] : List (String × AutonomicBranchCase)) with
   | some v => return ok ((autonomicBranch v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.transmitter",x] => do
   match ← choose x ([("sympathetic_preganglionic", .sympatheticPreganglionic), ("parasympathetic_preganglionic", .parasympatheticPreganglionic), ("parasympathetic_postganglionic", .parasympatheticPostganglionic), ("typical_sympathetic_postganglionic", .typicalSympatheticPostganglionic), ("sweat_gland_thermoregulatory", .sweatGlandThermoregulatory), ("adrenal_medulla_preganglionic", .adrenalMedullaPreganglionic)] : List (String × AutonomicTransmitterCase)) with
   | some v => return ok ((autonomicTransmitter v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.cardiac",x] => do
   match ← choose x ([("sa_muscarinic", .saMuscarinic), ("sa_beta1", .saBeta1), ("av_muscarinic", .avMuscarinic), ("av_beta1", .avBeta1), ("myocardial_beta1", .myocardialBeta1), ("atrial_muscarinic", .atrialMuscarinic)] : List (String × AutonomicCardiacCase)) with
   | some v => return ok ((autonomicCardiac v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.smooth_muscle",x] => do
   match ← choose x ([("vascular_alpha1", .vascularAlpha1), ("vascular_beta2", .vascularBeta2), ("bronchial_muscarinic", .bronchialMuscarinic), ("bronchial_beta2", .bronchialBeta2), ("gi_wall_muscarinic", .giWallMuscarinic), ("gi_sphincter_alpha1", .giSphincterAlpha1), ("bladder_detrusor_muscarinic", .bladderDetrusorMuscarinic), ("bladder_outlet_alpha1", .bladderOutletAlpha1), ("iris_sphincter_muscarinic", .irisSphincterMuscarinic), ("iris_radial_alpha1", .irisRadialAlpha1)] : List (String × AutonomicSmoothMuscleCase)) with
   | some v => return ok ((autonomicSmoothMuscle v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.gland",x] => do
   match ← choose x ([("salivary_parasympathetic", .salivaryParasympathetic), ("salivary_sympathetic", .salivarySympathetic), ("gi_gland_muscarinic", .giGlandMuscarinic), ("thermoregulatory_sweat_muscarinic", .thermoregulatorySweatMuscarinic), ("adrenal_medulla_nicotinic", .adrenalMedullaNicotinic)] : List (String × AutonomicGlandCase)) with
   | some v => return ok ((autonomicGland v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.pupil",x] => do
   match ← choose x ([("parasympathetic", .parasympathetic), ("sympathetic", .sympathetic)] : List (String × AutonomicPupilCase)) with
   | some v => return ok ((autonomicPupil v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.control_level",x] => do
   match ← choose x ([("spinal_cord", .spinalCord), ("brainstem", .brainstem), ("hypothalamus", .hypothalamus), ("limbic_cortex", .limbicCortex)] : List (String × AutonomicControlLevelCase)) with
   | some v => return ok ((autonomicControlLevel v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.autonomic.thirst",x] => do
   match ← choose x ([("reduced_effective_volume", .reducedEffectiveVolume), ("increased_plasma_osmolality", .increasedPlasmaOsmolality)] : List (String × AutonomicThirstCase)) with
   | some v => return ok ((autonomicThirst v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.eeg.band_reference",x] => do
   match ← choose x ([("alpha", .alpha), ("beta", .beta), ("theta", .theta), ("delta", .delta)] : List (String × EegBandReferenceCase)) with
   | some v => return ok ((eegBandReference v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.eeg.alpha_block",x] => do
   match ← choose x ([("relaxed_eyes_closed", .relaxedEyesClosed), ("eyes_open_attention", .eyesOpenAttention)] : List (String × EegAlphaBlockCase)) with
   | some v => return ok ((eegAlphaBlock v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sleep.stage",x] => do
   match ← choose x ([("n1", .n1), ("n2", .n2), ("n3", .n3), ("rem", .rem)] : List (String × SleepStageCase)) with
   | some v => return ok ((sleepStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sleep.nrem_rem",x] => do
   match ← choose x ([("nrem", .nrem), ("rem", .rem)] : List (String × SleepNremRemCase)) with
   | some v => return ok ((sleepNremRem v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.sleep.wake_controller",x] => do
   match ← choose x ([("aras", .aras), ("orexin_neurons", .orexinNeurons), ("locus_coeruleus", .locusCoeruleus), ("tuberomammillary", .tuberomammillary), ("vlpo", .vlpo), ("scn", .scn)] : List (String × SleepWakeControllerCase)) with
   | some v => return ok ((sleepWakeController v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.learning.type",x] => do
   match ← choose x ([("habituation", .habituation), ("sensitization", .sensitization), ("classical_conditioning", .classicalConditioning), ("operant_conditioning", .operantConditioning)] : List (String × LearningTypeCase)) with
   | some v => return ok ((learningType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.memory.type",x] => do
   match ← choose x ([("episodic", .episodic), ("semantic", .semantic), ("procedural", .procedural)] : List (String × MemoryTypeCase)) with
   | some v => return ok ((memoryType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.memory.time_scale",x] => do
   match ← choose x ([("working", .working), ("long_term", .longTerm)] : List (String × MemoryTimeScaleCase)) with
   | some v => return ok ((memoryTimeScale v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.language.region",x] => do
   match ← choose x ([("broca", .broca), ("wernicke", .wernicke), ("angular_gyrus", .angularGyrus), ("posterior_middle_frontal", .posteriorMiddleFrontal)] : List (String × LanguageRegionCase)) with
   | some v => return ok ((languageRegion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.language.ideal_profile",x] => do
   match ← choose x ([("broca", .broca), ("wernicke", .wernicke), ("angular_gyrus", .angularGyrus), ("posterior_middle_frontal", .posteriorMiddleFrontal)] : List (String × LanguageIdealProfileCase)) with
   | some v => return ok ((languageIdealProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["neural.neuron.transit_time",guard,distance_mm,speed_mm_per_s] => do
   match ← parseBoolInput guard, ← parseIntInput distance_mm, ← parseIntInput speed_mm_per_s with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       return frac (transitNumerator a) b "ms"
   | _,_,_ => return statusJson "missing_input"
 | ["neural.synapse.trigger_sum",guard,baseline_uv,first_delta_uv,second_delta_uv,threshold_uv] => do
   match ← parseBoolInput guard, ← parseIntInput baseline_uv, ← parseIntInput first_delta_uv, ← parseIntInput second_delta_uv, ← parseIntInput threshold_uv with
   | some false,_,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c,some d =>
     if False then return statusJson "invalid_input"
     else
       let v := netTrigger a b c
       return ok [("net_uv",toString v),("reaches_threshold",toString (reaches v d))]
   | _,_,_,_,_ => return statusJson "missing_input"
 | ["neural.synapse.chloride_direction",guard,vm_uv,ecl_uv] => do
   match ← parseBoolInput guard, ← parseIntInput vm_uv, ← parseIntInput ecl_uv with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if False then return statusJson "invalid_input"
     else
       let (flow,potential) := chlorideResponse a b
       return ok [("chloride_flow",q flow),("voltage_tendency",q potential)]
   | _,_,_ => return statusJson "missing_input"
 | ["neural.reflex.central_delay",guard,reaction_us,afferent_us,efferent_us,effector_us] => do
   match ← parseBoolInput guard, ← parseIntInput reaction_us, ← parseIntInput afferent_us, ← parseIntInput efferent_us, ← parseIntInput effector_us with
   | some false,_,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c,some d =>
     if a<0 ∨ b<0 ∨ c<0 ∨ d<0 ∨ b+c+d>a then return statusJson "invalid_input"
     else
       return ok [("central_delay_us",toString (centralDelay a b c d))]
   | _,_,_,_,_ => return statusJson "missing_input"
 | ["neural.eeg.band_at_frequency",guard,frequency_millihz] => do
   match ← parseBoolInput guard, ← parseIntInput frequency_millihz with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       return ok [("band",q (eegBand a))]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown neural rule or wrong argument count"
end NeuralCli
