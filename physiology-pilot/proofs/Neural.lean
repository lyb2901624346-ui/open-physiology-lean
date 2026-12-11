import Std
namespace Neural

-- Source-linked educational models: theorems validate the encodings, not empirical medical claims.

inductive NeuronRegionCase where | dendrite | soma | axonInitialSegment | axon | terminal deriving DecidableEq, Repr
def neuronRegion : NeuronRegionCase → List (String × String)
  | .dendrite => [("principal_role", "receives_inputs")]
  | .soma => [("principal_role", "integrates_and_supports_cell")]
  | .axonInitialSegment => [("principal_role", "action_potential_trigger")]
  | .axon => [("principal_role", "conducts_action_potentials")]
  | .terminal => [("principal_role", "transmits_to_target")]
theorem neuronRegionDendrite : neuronRegion .dendrite = [("principal_role", "receives_inputs")] := rfl
theorem neuronRegionSoma : neuronRegion .soma = [("principal_role", "integrates_and_supports_cell")] := rfl
theorem neuronRegionAxonInitialSegment : neuronRegion .axonInitialSegment = [("principal_role", "action_potential_trigger")] := rfl
theorem neuronRegionAxon : neuronRegion .axon = [("principal_role", "conducts_action_potentials")] := rfl
theorem neuronRegionTerminal : neuronRegion .terminal = [("principal_role", "transmits_to_target")] := rfl

inductive NeuronFiberProfileCase where | aAlpha | aBeta | aGamma | aDelta | b | cDorsalRoot | cSympathetic deriving DecidableEq, Repr
def neuronFiberProfile : NeuronFiberProfileCase → List (String × String)
  | .aAlpha => [("myelin", "myelinated"), ("lloyd_hunt", "Ia_Ib"), ("function", "proprioception_and_somatic_motor"), ("speed_min_m_per_s", "70"), ("speed_max_m_per_s", "120")]
  | .aBeta => [("myelin", "myelinated"), ("lloyd_hunt", "II"), ("function", "touch_pressure"), ("speed_min_m_per_s", "30"), ("speed_max_m_per_s", "70")]
  | .aGamma => [("myelin", "myelinated"), ("lloyd_hunt", "not_listed"), ("function", "intrafusal_motor"), ("speed_min_m_per_s", "15"), ("speed_max_m_per_s", "30")]
  | .aDelta => [("myelin", "myelinated"), ("lloyd_hunt", "III"), ("function", "pain_temperature_touch"), ("speed_min_m_per_s", "12"), ("speed_max_m_per_s", "30")]
  | .b => [("myelin", "myelinated"), ("lloyd_hunt", "not_listed"), ("function", "autonomic_preganglionic"), ("speed_min_m_per_s", "3"), ("speed_max_m_per_s", "15")]
  | .cDorsalRoot => [("myelin", "unmyelinated"), ("lloyd_hunt", "IV"), ("function", "pain_temperature_touch"), ("speed_min_m_per_s", "0.6"), ("speed_max_m_per_s", "2.0")]
  | .cSympathetic => [("myelin", "unmyelinated"), ("lloyd_hunt", "not_listed"), ("function", "sympathetic_postganglionic"), ("speed_min_m_per_s", "0.7"), ("speed_max_m_per_s", "2.3")]
theorem neuronFiberProfileAAlpha : neuronFiberProfile .aAlpha = [("myelin", "myelinated"), ("lloyd_hunt", "Ia_Ib"), ("function", "proprioception_and_somatic_motor"), ("speed_min_m_per_s", "70"), ("speed_max_m_per_s", "120")] := rfl
theorem neuronFiberProfileABeta : neuronFiberProfile .aBeta = [("myelin", "myelinated"), ("lloyd_hunt", "II"), ("function", "touch_pressure"), ("speed_min_m_per_s", "30"), ("speed_max_m_per_s", "70")] := rfl
theorem neuronFiberProfileAGamma : neuronFiberProfile .aGamma = [("myelin", "myelinated"), ("lloyd_hunt", "not_listed"), ("function", "intrafusal_motor"), ("speed_min_m_per_s", "15"), ("speed_max_m_per_s", "30")] := rfl
theorem neuronFiberProfileADelta : neuronFiberProfile .aDelta = [("myelin", "myelinated"), ("lloyd_hunt", "III"), ("function", "pain_temperature_touch"), ("speed_min_m_per_s", "12"), ("speed_max_m_per_s", "30")] := rfl
theorem neuronFiberProfileB : neuronFiberProfile .b = [("myelin", "myelinated"), ("lloyd_hunt", "not_listed"), ("function", "autonomic_preganglionic"), ("speed_min_m_per_s", "3"), ("speed_max_m_per_s", "15")] := rfl
theorem neuronFiberProfileCDorsalRoot : neuronFiberProfile .cDorsalRoot = [("myelin", "unmyelinated"), ("lloyd_hunt", "IV"), ("function", "pain_temperature_touch"), ("speed_min_m_per_s", "0.6"), ("speed_max_m_per_s", "2.0")] := rfl
theorem neuronFiberProfileCSympathetic : neuronFiberProfile .cSympathetic = [("myelin", "unmyelinated"), ("lloyd_hunt", "not_listed"), ("function", "sympathetic_postganglionic"), ("speed_min_m_per_s", "0.7"), ("speed_max_m_per_s", "2.3")] := rfl

inductive NeuronConductionFactorCase where | largerDiameter | intactMyelinVsUnmyelinated | demyelination deriving DecidableEq, Repr
def neuronConductionFactor : NeuronConductionFactorCase → List (String × String)
  | .largerDiameter => [("tendency", "faster")]
  | .intactMyelinVsUnmyelinated => [("tendency", "faster")]
  | .demyelination => [("tendency", "slower_or_blocked")]
theorem neuronConductionFactorLargerDiameter : neuronConductionFactor .largerDiameter = [("tendency", "faster")] := rfl
theorem neuronConductionFactorIntactMyelinVsUnmyelinated : neuronConductionFactor .intactMyelinVsUnmyelinated = [("tendency", "faster")] := rfl
theorem neuronConductionFactorDemyelination : neuronConductionFactor .demyelination = [("tendency", "slower_or_blocked")] := rfl

inductive NeuronAxonalTransportCase where | anterograde | retrograde deriving DecidableEq, Repr
def neuronAxonalTransport : NeuronAxonalTransportCase → List (String × String)
  | .anterograde => [("motor", "kinesin"), ("destination", "axon_terminal")]
  | .retrograde => [("motor", "cytoplasmic_dynein"), ("destination", "soma")]
theorem neuronAxonalTransportAnterograde : neuronAxonalTransport .anterograde = [("motor", "kinesin"), ("destination", "axon_terminal")] := rfl
theorem neuronAxonalTransportRetrograde : neuronAxonalTransport .retrograde = [("motor", "cytoplasmic_dynein"), ("destination", "soma")] := rfl

inductive GliaCellTypeCase where | astrocyte | oligodendrocyte | schwann | microglia deriving DecidableEq, Repr
def gliaCellType : GliaCellTypeCase → List (String × String)
  | .astrocyte => [("location", "cns"), ("core_role", "homeostasis_and_support")]
  | .oligodendrocyte => [("location", "cns"), ("core_role", "myelination")]
  | .schwann => [("location", "pns"), ("core_role", "myelination_and_regeneration_support")]
  | .microglia => [("location", "cns"), ("core_role", "immune_surveillance")]
theorem gliaCellTypeAstrocyte : gliaCellType .astrocyte = [("location", "cns"), ("core_role", "homeostasis_and_support")] := rfl
theorem gliaCellTypeOligodendrocyte : gliaCellType .oligodendrocyte = [("location", "cns"), ("core_role", "myelination")] := rfl
theorem gliaCellTypeSchwann : gliaCellType .schwann = [("location", "pns"), ("core_role", "myelination_and_regeneration_support")] := rfl
theorem gliaCellTypeMicroglia : gliaCellType .microglia = [("location", "cns"), ("core_role", "immune_surveillance")] := rfl

inductive GliaAstrocyteCase where | potassiumBuffering | glutamateRecycling | barrierSupport deriving DecidableEq, Repr
def gliaAstrocyte : GliaAstrocyteCase → List (String × String)
  | .potassiumBuffering => [("mechanism", "uptake_and_spatial_redistribution")]
  | .glutamateRecycling => [("mechanism", "uptake_glutamine_synthesis")]
  | .barrierSupport => [("mechanism", "perivascular_endfeet")]
theorem gliaAstrocytePotassiumBuffering : gliaAstrocyte .potassiumBuffering = [("mechanism", "uptake_and_spatial_redistribution")] := rfl
theorem gliaAstrocyteGlutamateRecycling : gliaAstrocyte .glutamateRecycling = [("mechanism", "uptake_glutamine_synthesis")] := rfl
theorem gliaAstrocyteBarrierSupport : gliaAstrocyte .barrierSupport = [("mechanism", "perivascular_endfeet")] := rfl

inductive SynapseKindCase where | electrical | chemical deriving DecidableEq, Repr
def synapseKind : SynapseKindCase → List (String × String)
  | .electrical => [("medium", "ionic_current"), ("structure", "gap_junction"), ("typical_direction", "often_bidirectional"), ("delay", "very_short")]
  | .chemical => [("medium", "transmitter"), ("structure", "synaptic_cleft_and_receptor"), ("typical_direction", "usually_unidirectional"), ("delay", "synaptic_delay")]
theorem synapseKindElectrical : synapseKind .electrical = [("medium", "ionic_current"), ("structure", "gap_junction"), ("typical_direction", "often_bidirectional"), ("delay", "very_short")] := rfl
theorem synapseKindChemical : synapseKind .chemical = [("medium", "transmitter"), ("structure", "synaptic_cleft_and_receptor"), ("typical_direction", "usually_unidirectional"), ("delay", "synaptic_delay")] := rfl

inductive SynapseDeliveryCase where | directed | nondirected deriving DecidableEq, Repr
def synapseDelivery : SynapseDeliveryCase → List (String × String)
  | .directed => [("organization", "specialized_pre_and_postsynaptic_contact")]
  | .nondirected => [("organization", "diffusion_to_receptor_bearing_targets")]
theorem synapseDeliveryDirected : synapseDelivery .directed = [("organization", "specialized_pre_and_postsynaptic_contact")] := rfl
theorem synapseDeliveryNondirected : synapseDelivery .nondirected = [("organization", "diffusion_to_receptor_bearing_targets")] := rfl

inductive SynapseReleaseStageCase where | actionPotential | presynapticDepolarization | voltageGatedCalciumChannelOpening | calciumInflux | vesicleFusion | transmitterRelease deriving DecidableEq, Repr
def synapseReleaseStage : SynapseReleaseStageCase → List (String × String)
  | .actionPotential => [("next_event", "presynaptic_depolarization")]
  | .presynapticDepolarization => [("next_event", "voltage_gated_calcium_channel_opening")]
  | .voltageGatedCalciumChannelOpening => [("next_event", "calcium_influx")]
  | .calciumInflux => [("next_event", "vesicle_fusion")]
  | .vesicleFusion => [("next_event", "transmitter_release")]
  | .transmitterRelease => [("next_event", "postsynaptic_receptor_binding")]
theorem synapseReleaseStageActionPotential : synapseReleaseStage .actionPotential = [("next_event", "presynaptic_depolarization")] := rfl
theorem synapseReleaseStagePresynapticDepolarization : synapseReleaseStage .presynapticDepolarization = [("next_event", "voltage_gated_calcium_channel_opening")] := rfl
theorem synapseReleaseStageVoltageGatedCalciumChannelOpening : synapseReleaseStage .voltageGatedCalciumChannelOpening = [("next_event", "calcium_influx")] := rfl
theorem synapseReleaseStageCalciumInflux : synapseReleaseStage .calciumInflux = [("next_event", "vesicle_fusion")] := rfl
theorem synapseReleaseStageVesicleFusion : synapseReleaseStage .vesicleFusion = [("next_event", "transmitter_release")] := rfl
theorem synapseReleaseStageTransmitterRelease : synapseReleaseStage .transmitterRelease = [("next_event", "postsynaptic_receptor_binding")] := rfl

inductive SynapseVesicleProteinsCase where | synapsin | rab | snare | synaptotagmin deriving DecidableEq, Repr
def synapseVesicleProteins : SynapseVesicleProteinsCase → List (String × String)
  | .synapsin => [("role", "reserve_pool_tethering_and_mobilization")]
  | .rab => [("role", "vesicle_targeting_and_docking")]
  | .snare => [("role", "membrane_fusion")]
  | .synaptotagmin => [("role", "calcium_sensor")]
theorem synapseVesicleProteinsSynapsin : synapseVesicleProteins .synapsin = [("role", "reserve_pool_tethering_and_mobilization")] := rfl
theorem synapseVesicleProteinsRab : synapseVesicleProteins .rab = [("role", "vesicle_targeting_and_docking")] := rfl
theorem synapseVesicleProteinsSnare : synapseVesicleProteins .snare = [("role", "membrane_fusion")] := rfl
theorem synapseVesicleProteinsSynaptotagmin : synapseVesicleProteins .synaptotagmin = [("role", "calcium_sensor")] := rfl

inductive SynapseCalciumEffectCase where | increase | decrease deriving DecidableEq, Repr
def synapseCalciumEffect : SynapseCalciumEffectCase → List (String × String)
  | .increase => [("release_tendency", "increase")]
  | .decrease => [("release_tendency", "decrease")]
theorem synapseCalciumEffectIncrease : synapseCalciumEffect .increase = [("release_tendency", "increase")] := rfl
theorem synapseCalciumEffectDecrease : synapseCalciumEffect .decrease = [("release_tendency", "decrease")] := rfl

inductive SynapseClearanceCase where | acetylcholine | glutamate | norepinephrine deriving DecidableEq, Repr
def synapseClearance : SynapseClearanceCase → List (String × String)
  | .acetylcholine => [("principal_clearance", "acetylcholinesterase_hydrolysis")]
  | .glutamate => [("principal_clearance", "transporter_uptake")]
  | .norepinephrine => [("principal_clearance", "transporter_reuptake_and_metabolism")]
theorem synapseClearanceAcetylcholine : synapseClearance .acetylcholine = [("principal_clearance", "acetylcholinesterase_hydrolysis")] := rfl
theorem synapseClearanceGlutamate : synapseClearance .glutamate = [("principal_clearance", "transporter_uptake")] := rfl
theorem synapseClearanceNorepinephrine : synapseClearance .norepinephrine = [("principal_clearance", "transporter_reuptake_and_metabolism")] := rfl

inductive SynapsePspCase where | fastEpsp | slowEpsp | fastIpsp | slowIpsp deriving DecidableEq, Repr
def synapsePsp : SynapsePspCase → List (String × String)
  | .fastEpsp => [("typical_mechanism", "increased_cation_conductance")]
  | .slowEpsp => [("typical_mechanism", "often_reduced_potassium_conductance")]
  | .fastIpsp => [("typical_mechanism", "often_increased_chloride_conductance")]
  | .slowIpsp => [("typical_mechanism", "often_increased_potassium_conductance")]
theorem synapsePspFastEpsp : synapsePsp .fastEpsp = [("typical_mechanism", "increased_cation_conductance")] := rfl
theorem synapsePspSlowEpsp : synapsePsp .slowEpsp = [("typical_mechanism", "often_reduced_potassium_conductance")] := rfl
theorem synapsePspFastIpsp : synapsePsp .fastIpsp = [("typical_mechanism", "often_increased_chloride_conductance")] := rfl
theorem synapsePspSlowIpsp : synapsePsp .slowIpsp = [("typical_mechanism", "often_increased_potassium_conductance")] := rfl

inductive SynapseNmdaCase where | agonistsAbsent | agonistsPresentMgBlocked | agonistsPresentBlockRelieved deriving DecidableEq, Repr
def synapseNmda : SynapseNmdaCase → List (String × String)
  | .agonistsAbsent => [("current_tendency", "no_ligand_gated_activation")]
  | .agonistsPresentMgBlocked => [("current_tendency", "limited_by_magnesium")]
  | .agonistsPresentBlockRelieved => [("current_tendency", "conductance_permitted")]
theorem synapseNmdaAgonistsAbsent : synapseNmda .agonistsAbsent = [("current_tendency", "no_ligand_gated_activation")] := rfl
theorem synapseNmdaAgonistsPresentMgBlocked : synapseNmda .agonistsPresentMgBlocked = [("current_tendency", "limited_by_magnesium")] := rfl
theorem synapseNmdaAgonistsPresentBlockRelieved : synapseNmda .agonistsPresentBlockRelieved = [("current_tendency", "conductance_permitted")] := rfl

inductive PlasticityKindCase where | facilitation | depression | postTetanicPotentiation | ltp | ltd deriving DecidableEq, Repr
def plasticityKind : PlasticityKindCase → List (String × String)
  | .facilitation => [("efficiency", "increase")]
  | .depression => [("efficiency", "decrease")]
  | .postTetanicPotentiation => [("efficiency", "increase")]
  | .ltp => [("efficiency", "longer_lasting_increase")]
  | .ltd => [("efficiency", "longer_lasting_decrease")]
theorem plasticityKindFacilitation : plasticityKind .facilitation = [("efficiency", "increase")] := rfl
theorem plasticityKindDepression : plasticityKind .depression = [("efficiency", "decrease")] := rfl
theorem plasticityKindPostTetanicPotentiation : plasticityKind .postTetanicPotentiation = [("efficiency", "increase")] := rfl
theorem plasticityKindLtp : plasticityKind .ltp = [("efficiency", "longer_lasting_increase")] := rfl
theorem plasticityKindLtd : plasticityKind .ltd = [("efficiency", "longer_lasting_decrease")] := rfl

inductive PlasticityCa1Case where | strong | moderateSustained deriving DecidableEq, Repr
def plasticityCa1 : PlasticityCa1Case → List (String × String)
  | .strong => [("dominant_pathway", "kinase_camkii"), ("ampa_tendency", "increase"), ("plasticity", "ltp")]
  | .moderateSustained => [("dominant_pathway", "phosphatase"), ("ampa_tendency", "decrease"), ("plasticity", "ltd")]
theorem plasticityCa1Strong : plasticityCa1 .strong = [("dominant_pathway", "kinase_camkii"), ("ampa_tendency", "increase"), ("plasticity", "ltp")] := rfl
theorem plasticityCa1ModerateSustained : plasticityCa1 .moderateSustained = [("dominant_pathway", "phosphatase"), ("ampa_tendency", "decrease"), ("plasticity", "ltd")] := rfl

inductive PlasticityHabituationCase where | habituation | sensitization deriving DecidableEq, Repr
def plasticityHabituation : PlasticityHabituationCase → List (String × String)
  | .habituation => [("representative_synaptic_change", "depression")]
  | .sensitization => [("representative_synaptic_change", "facilitation")]
theorem plasticityHabituationHabituation : plasticityHabituation .habituation = [("representative_synaptic_change", "depression")] := rfl
theorem plasticityHabituationSensitization : plasticityHabituation .sensitization = [("representative_synaptic_change", "facilitation")] := rfl

inductive TransmitterFamilyCase where | acetylcholine | dopamine | norepinephrine | serotonin | glutamate | gaba | glycine | substanceP | atp | adenosine | nitricOxide | endocannabinoid deriving DecidableEq, Repr
def transmitterFamily : TransmitterFamilyCase → List (String × String)
  | .acetylcholine => [("family", "choline")]
  | .dopamine => [("family", "monoamine")]
  | .norepinephrine => [("family", "monoamine")]
  | .serotonin => [("family", "monoamine")]
  | .glutamate => [("family", "amino_acid")]
  | .gaba => [("family", "amino_acid")]
  | .glycine => [("family", "amino_acid")]
  | .substanceP => [("family", "peptide")]
  | .atp => [("family", "purine")]
  | .adenosine => [("family", "purine")]
  | .nitricOxide => [("family", "gas")]
  | .endocannabinoid => [("family", "lipid")]
theorem transmitterFamilyAcetylcholine : transmitterFamily .acetylcholine = [("family", "choline")] := rfl
theorem transmitterFamilyDopamine : transmitterFamily .dopamine = [("family", "monoamine")] := rfl
theorem transmitterFamilyNorepinephrine : transmitterFamily .norepinephrine = [("family", "monoamine")] := rfl
theorem transmitterFamilySerotonin : transmitterFamily .serotonin = [("family", "monoamine")] := rfl
theorem transmitterFamilyGlutamate : transmitterFamily .glutamate = [("family", "amino_acid")] := rfl
theorem transmitterFamilyGaba : transmitterFamily .gaba = [("family", "amino_acid")] := rfl
theorem transmitterFamilyGlycine : transmitterFamily .glycine = [("family", "amino_acid")] := rfl
theorem transmitterFamilySubstanceP : transmitterFamily .substanceP = [("family", "peptide")] := rfl
theorem transmitterFamilyAtp : transmitterFamily .atp = [("family", "purine")] := rfl
theorem transmitterFamilyAdenosine : transmitterFamily .adenosine = [("family", "purine")] := rfl
theorem transmitterFamilyNitricOxide : transmitterFamily .nitricOxide = [("family", "gas")] := rfl
theorem transmitterFamilyEndocannabinoid : transmitterFamily .endocannabinoid = [("family", "lipid")] := rfl

inductive TransmitterReceptorKindCase where | ionotropic | metabotropic deriving DecidableEq, Repr
def transmitterReceptorKind : TransmitterReceptorKindCase → List (String × String)
  | .ionotropic => [("mechanism", "ligand_gated_channel"), ("typical_time_course", "fast")]
  | .metabotropic => [("mechanism", "intracellular_signaling"), ("typical_time_course", "often_slower")]
theorem transmitterReceptorKindIonotropic : transmitterReceptorKind .ionotropic = [("mechanism", "ligand_gated_channel"), ("typical_time_course", "fast")] := rfl
theorem transmitterReceptorKindMetabotropic : transmitterReceptorKind .metabotropic = [("mechanism", "intracellular_signaling"), ("typical_time_course", "often_slower")] := rfl

inductive TransmitterSignalingCase where | nicotinic | m1M3M5 | m2M4 | d1D5 | d2D3D4 | alpha1 | alpha2 | beta1Beta2Beta3 | ht1 | ht2 | ht3 | ht4Ht6Ht7 | ht5 | a1A3 | a2AA2B | p2X | p2Y | mglur1Mglur5 | mglur2Mglur3 | mglur4Mglur6Mglur7Mglur8 | ampaKainate | nmda | gabaa | gabab | glycine deriving DecidableEq, Repr
def transmitterSignaling : TransmitterSignalingCase → List (String × String)
  | .nicotinic => [("transmitter", "acetylcholine"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")]
  | .m1M3M5 => [("transmitter", "acetylcholine"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")]
  | .m2M4 => [("transmitter", "acetylcholine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .d1D5 => [("transmitter", "dopamine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")]
  | .d2D3D4 => [("transmitter", "dopamine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .alpha1 => [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")]
  | .alpha2 => [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .beta1Beta2Beta3 => [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")]
  | .ht1 => [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .ht2 => [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")]
  | .ht3 => [("transmitter", "serotonin"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")]
  | .ht4Ht6Ht7 => [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")]
  | .ht5 => [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .a1A3 => [("transmitter", "adenosine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .a2AA2B => [("transmitter", "adenosine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")]
  | .p2X => [("transmitter", "atp"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")]
  | .p2Y => [("transmitter", "atp_related_nucleotides"), ("kind", "metabotropic"), ("canonical_signal", "subtype_dependent")]
  | .mglur1Mglur5 => [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")]
  | .mglur2Mglur3 => [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .mglur4Mglur6Mglur7Mglur8 => [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")]
  | .ampaKainate => [("transmitter", "glutamate"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")]
  | .nmda => [("transmitter", "glutamate"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance_with_calcium")]
  | .gabaa => [("transmitter", "gaba"), ("kind", "ionotropic"), ("canonical_signal", "anion_conductance")]
  | .gabab => [("transmitter", "gaba"), ("kind", "metabotropic"), ("canonical_signal", "gi_o_related_signaling")]
  | .glycine => [("transmitter", "glycine"), ("kind", "ionotropic"), ("canonical_signal", "anion_conductance")]
theorem transmitterSignalingNicotinic : transmitterSignaling .nicotinic = [("transmitter", "acetylcholine"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")] := rfl
theorem transmitterSignalingM1M3M5 : transmitterSignaling .m1M3M5 = [("transmitter", "acetylcholine"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")] := rfl
theorem transmitterSignalingM2M4 : transmitterSignaling .m2M4 = [("transmitter", "acetylcholine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingD1D5 : transmitterSignaling .d1D5 = [("transmitter", "dopamine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")] := rfl
theorem transmitterSignalingD2D3D4 : transmitterSignaling .d2D3D4 = [("transmitter", "dopamine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingAlpha1 : transmitterSignaling .alpha1 = [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")] := rfl
theorem transmitterSignalingAlpha2 : transmitterSignaling .alpha2 = [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingBeta1Beta2Beta3 : transmitterSignaling .beta1Beta2Beta3 = [("transmitter", "norepinephrine_epinephrine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")] := rfl
theorem transmitterSignalingHt1 : transmitterSignaling .ht1 = [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingHt2 : transmitterSignaling .ht2 = [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")] := rfl
theorem transmitterSignalingHt3 : transmitterSignaling .ht3 = [("transmitter", "serotonin"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")] := rfl
theorem transmitterSignalingHt4Ht6Ht7 : transmitterSignaling .ht4Ht6Ht7 = [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")] := rfl
theorem transmitterSignalingHt5 : transmitterSignaling .ht5 = [("transmitter", "serotonin"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingA1A3 : transmitterSignaling .a1A3 = [("transmitter", "adenosine"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingA2AA2B : transmitterSignaling .a2AA2B = [("transmitter", "adenosine"), ("kind", "metabotropic"), ("canonical_signal", "camp_increase")] := rfl
theorem transmitterSignalingP2X : transmitterSignaling .p2X = [("transmitter", "atp"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")] := rfl
theorem transmitterSignalingP2Y : transmitterSignaling .p2Y = [("transmitter", "atp_related_nucleotides"), ("kind", "metabotropic"), ("canonical_signal", "subtype_dependent")] := rfl
theorem transmitterSignalingMglur1Mglur5 : transmitterSignaling .mglur1Mglur5 = [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "ip3_dag_increase")] := rfl
theorem transmitterSignalingMglur2Mglur3 : transmitterSignaling .mglur2Mglur3 = [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingMglur4Mglur6Mglur7Mglur8 : transmitterSignaling .mglur4Mglur6Mglur7Mglur8 = [("transmitter", "glutamate"), ("kind", "metabotropic"), ("canonical_signal", "camp_decrease")] := rfl
theorem transmitterSignalingAmpaKainate : transmitterSignaling .ampaKainate = [("transmitter", "glutamate"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance")] := rfl
theorem transmitterSignalingNmda : transmitterSignaling .nmda = [("transmitter", "glutamate"), ("kind", "ionotropic"), ("canonical_signal", "cation_conductance_with_calcium")] := rfl
theorem transmitterSignalingGabaa : transmitterSignaling .gabaa = [("transmitter", "gaba"), ("kind", "ionotropic"), ("canonical_signal", "anion_conductance")] := rfl
theorem transmitterSignalingGabab : transmitterSignaling .gabab = [("transmitter", "gaba"), ("kind", "metabotropic"), ("canonical_signal", "gi_o_related_signaling")] := rfl
theorem transmitterSignalingGlycine : transmitterSignaling .glycine = [("transmitter", "glycine"), ("kind", "ionotropic"), ("canonical_signal", "anion_conductance")] := rfl

inductive TransmitterCatecholamineCase where | tyrosine | lDopa | dopamine | norepinephrine deriving DecidableEq, Repr
def transmitterCatecholamine : TransmitterCatecholamineCase → List (String × String)
  | .tyrosine => [("product", "l_dopa"), ("enzyme", "tyrosine_hydroxylase")]
  | .lDopa => [("product", "dopamine"), ("enzyme", "dopa_decarboxylase")]
  | .dopamine => [("product", "norepinephrine"), ("enzyme", "dopamine_beta_hydroxylase")]
  | .norepinephrine => [("product", "epinephrine"), ("enzyme", "pnmt")]
theorem transmitterCatecholamineTyrosine : transmitterCatecholamine .tyrosine = [("product", "l_dopa"), ("enzyme", "tyrosine_hydroxylase")] := rfl
theorem transmitterCatecholamineLDopa : transmitterCatecholamine .lDopa = [("product", "dopamine"), ("enzyme", "dopa_decarboxylase")] := rfl
theorem transmitterCatecholamineDopamine : transmitterCatecholamine .dopamine = [("product", "norepinephrine"), ("enzyme", "dopamine_beta_hydroxylase")] := rfl
theorem transmitterCatecholamineNorepinephrine : transmitterCatecholamine .norepinephrine = [("product", "epinephrine"), ("enzyme", "pnmt")] := rfl

inductive TransmitterPresynapticCase where | autoreceptor | heteroreceptor deriving DecidableEq, Repr
def transmitterPresynaptic : TransmitterPresynapticCase → List (String × String)
  | .autoreceptor => [("signal_source", "same_terminal_transmitter")]
  | .heteroreceptor => [("signal_source", "other_neuron_transmitter")]
theorem transmitterPresynapticAutoreceptor : transmitterPresynaptic .autoreceptor = [("signal_source", "same_terminal_transmitter")] := rfl
theorem transmitterPresynapticHeteroreceptor : transmitterPresynaptic .heteroreceptor = [("signal_source", "other_neuron_transmitter")] := rfl

inductive ReflexCircuitCase where | serial | divergence | convergence | recurrent deriving DecidableEq, Repr
def reflexCircuit : ReflexCircuitCase → List (String × String)
  | .serial => [("topology", "one_to_one_relay")]
  | .divergence => [("topology", "one_to_many")]
  | .convergence => [("topology", "many_to_one")]
  | .recurrent => [("topology", "feedback_loop")]
theorem reflexCircuitSerial : reflexCircuit .serial = [("topology", "one_to_one_relay")] := rfl
theorem reflexCircuitDivergence : reflexCircuit .divergence = [("topology", "one_to_many")] := rfl
theorem reflexCircuitConvergence : reflexCircuit .convergence = [("topology", "many_to_one")] := rfl
theorem reflexCircuitRecurrent : reflexCircuit .recurrent = [("topology", "feedback_loop")] := rfl

inductive ReflexInhibitionCase where | collateral | recurrent deriving DecidableEq, Repr
def reflexInhibition : ReflexInhibitionCase → List (String × String)
  | .collateral => [("organization", "inhibitory_interneuron_limits_neighbor_pathway")]
  | .recurrent => [("organization", "output_collateral_recruits_inhibitory_feedback")]
theorem reflexInhibitionCollateral : reflexInhibition .collateral = [("organization", "inhibitory_interneuron_limits_neighbor_pathway")] := rfl
theorem reflexInhibitionRecurrent : reflexInhibition .recurrent = [("organization", "output_collateral_recruits_inhibitory_feedback")] := rfl

inductive ReflexPresynapticModulationCase where | inhibition | facilitation deriving DecidableEq, Repr
def reflexPresynapticModulation : ReflexPresynapticModulationCase → List (String × String)
  | .inhibition => [("presynaptic_release", "decreases")]
  | .facilitation => [("presynaptic_release", "increases")]
theorem reflexPresynapticModulationInhibition : reflexPresynapticModulation .inhibition = [("presynaptic_release", "decreases")] := rfl
theorem reflexPresynapticModulationFacilitation : reflexPresynapticModulation .facilitation = [("presynaptic_release", "increases")] := rfl

inductive SensoryAscendingRouteCase where | fineTouch | consciousProprioception | vibration | pain | temperature | crudeTouch deriving DecidableEq, Repr
def sensoryAscendingRoute : SensoryAscendingRouteCase → List (String × String)
  | .fineTouch => [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")]
  | .consciousProprioception => [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")]
  | .vibration => [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")]
  | .pain => [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")]
  | .temperature => [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")]
  | .crudeTouch => [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")]
theorem sensoryAscendingRouteFineTouch : sensoryAscendingRoute .fineTouch = [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")] := rfl
theorem sensoryAscendingRouteConsciousProprioception : sensoryAscendingRoute .consciousProprioception = [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")] := rfl
theorem sensoryAscendingRouteVibration : sensoryAscendingRoute .vibration = [("pathway", "dorsal_column_medial_lemniscus"), ("crossing", "medulla")] := rfl
theorem sensoryAscendingRoutePain : sensoryAscendingRoute .pain = [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")] := rfl
theorem sensoryAscendingRouteTemperature : sensoryAscendingRoute .temperature = [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")] := rfl
theorem sensoryAscendingRouteCrudeTouch : sensoryAscendingRoute .crudeTouch = [("pathway", "anterolateral_system"), ("crossing", "spinal_cord")] := rfl

inductive SensoryHypotheticalHemicordCase where | left | right deriving DecidableEq, Repr
def sensoryHypotheticalHemicord : SensoryHypotheticalHemicordCase → List (String × String)
  | .left => [("dorsal_column_below", "left"), ("anterolateral_below", "right")]
  | .right => [("dorsal_column_below", "right"), ("anterolateral_below", "left")]
theorem sensoryHypotheticalHemicordLeft : sensoryHypotheticalHemicord .left = [("dorsal_column_below", "left"), ("anterolateral_below", "right")] := rfl
theorem sensoryHypotheticalHemicordRight : sensoryHypotheticalHemicord .right = [("dorsal_column_below", "right"), ("anterolateral_below", "left")] := rfl

inductive SensoryCortexMapCase where | legFoot | trunkArm | face deriving DecidableEq, Repr
def sensoryCortexMap : SensoryCortexMapCase → List (String × String)
  | .legFoot => [("representative_s1_location", "medial")]
  | .trunkArm => [("representative_s1_location", "intermediate")]
  | .face => [("representative_s1_location", "lateral")]
theorem sensoryCortexMapLegFoot : sensoryCortexMap .legFoot = [("representative_s1_location", "medial")] := rfl
theorem sensoryCortexMapTrunkArm : sensoryCortexMap .trunkArm = [("representative_s1_location", "intermediate")] := rfl
theorem sensoryCortexMapFace : sensoryCortexMap .face = [("representative_s1_location", "lateral")] := rfl

inductive SensoryThalamicProjectionCase where | specific | nonspecific deriving DecidableEq, Repr
def sensoryThalamicProjection : SensoryThalamicProjectionCase → List (String × String)
  | .specific => [("cortical_pattern", "localized"), ("major_role", "sensory_content")]
  | .nonspecific => [("cortical_pattern", "diffuse"), ("major_role", "arousal_and_modulation")]
theorem sensoryThalamicProjectionSpecific : sensoryThalamicProjection .specific = [("cortical_pattern", "localized"), ("major_role", "sensory_content")] := rfl
theorem sensoryThalamicProjectionNonspecific : sensoryThalamicProjection .nonspecific = [("cortical_pattern", "diffuse"), ("major_role", "arousal_and_modulation")] := rfl

inductive MotorMovementTypeCase where | reflex | voluntary | rhythmic deriving DecidableEq, Repr
def motorMovementType : MotorMovementTypeCase → List (String × String)
  | .reflex => [("principal_feature", "stimulus_linked_response")]
  | .voluntary => [("principal_feature", "goal_directed")]
  | .rhythmic => [("principal_feature", "repeating_pattern")]
theorem motorMovementTypeReflex : motorMovementType .reflex = [("principal_feature", "stimulus_linked_response")] := rfl
theorem motorMovementTypeVoluntary : motorMovementType .voluntary = [("principal_feature", "goal_directed")] := rfl
theorem motorMovementTypeRhythmic : motorMovementType .rhythmic = [("principal_feature", "repeating_pattern")] := rfl

inductive MotorControlLevelCase where | planningNetwork | programNetwork | executionNetwork deriving DecidableEq, Repr
def motorControlLevel : MotorControlLevelCase → List (String × String)
  | .planningNetwork => [("principal_system", "cortical_association_basal_ganglia_cerebellum")]
  | .programNetwork => [("principal_system", "motor_cortex_and_brainstem_coordination")]
  | .executionNetwork => [("principal_system", "brainstem_spinal_motor_circuits")]
theorem motorControlLevelPlanningNetwork : motorControlLevel .planningNetwork = [("principal_system", "cortical_association_basal_ganglia_cerebellum")] := rfl
theorem motorControlLevelProgramNetwork : motorControlLevel .programNetwork = [("principal_system", "motor_cortex_and_brainstem_coordination")] := rfl
theorem motorControlLevelExecutionNetwork : motorControlLevel .executionNetwork = [("principal_system", "brainstem_spinal_motor_circuits")] := rfl

inductive MotorMotorNeuronCase where | alpha | gamma deriving DecidableEq, Repr
def motorMotorNeuron : MotorMotorNeuronCase → List (String × String)
  | .alpha => [("target", "extrafusal"), ("role", "force_production")]
  | .gamma => [("target", "intrafusal"), ("role", "spindle_sensitivity")]
theorem motorMotorNeuronAlpha : motorMotorNeuron .alpha = [("target", "extrafusal"), ("role", "force_production")] := rfl
theorem motorMotorNeuronGamma : motorMotorNeuron .gamma = [("target", "intrafusal"), ("role", "spindle_sensitivity")] := rfl

inductive MotorSpindleResponseCase where | passiveStretch | gammaAtFixedMuscleLength | alphaOnlyWithSpindleUnloading | alphaGammaCoactivation deriving DecidableEq, Repr
def motorSpindleResponse : MotorSpindleResponseCase → List (String × String)
  | .passiveStretch => [("ia_tendency", "increase")]
  | .gammaAtFixedMuscleLength => [("ia_tendency", "increase")]
  | .alphaOnlyWithSpindleUnloading => [("ia_tendency", "decrease")]
  | .alphaGammaCoactivation => [("ia_tendency", "maintains_sensitivity")]
theorem motorSpindleResponsePassiveStretch : motorSpindleResponse .passiveStretch = [("ia_tendency", "increase")] := rfl
theorem motorSpindleResponseGammaAtFixedMuscleLength : motorSpindleResponse .gammaAtFixedMuscleLength = [("ia_tendency", "increase")] := rfl
theorem motorSpindleResponseAlphaOnlyWithSpindleUnloading : motorSpindleResponse .alphaOnlyWithSpindleUnloading = [("ia_tendency", "decrease")] := rfl
theorem motorSpindleResponseAlphaGammaCoactivation : motorSpindleResponse .alphaGammaCoactivation = [("ia_tendency", "maintains_sensitivity")] := rfl

inductive MotorStretchReflexCase where | tendonReflex | muscleTone deriving DecidableEq, Repr
def motorStretchReflex : MotorStretchReflexCase → List (String × String)
  | .tendonReflex => [("stimulus", "rapid_stretch"), ("contraction", "brief")]
  | .muscleTone => [("stimulus", "sustained_stretch"), ("contraction", "sustained")]
theorem motorStretchReflexTendonReflex : motorStretchReflex .tendonReflex = [("stimulus", "rapid_stretch"), ("contraction", "brief")] := rfl
theorem motorStretchReflexMuscleTone : motorStretchReflex .muscleTone = [("stimulus", "sustained_stretch"), ("contraction", "sustained")] := rfl

inductive MotorCrossedExtensorCase where | left | right deriving DecidableEq, Repr
def motorCrossedExtensor : MotorCrossedExtensorCase → List (String × String)
  | .left => [("ipsilateral_action", "flexion"), ("contralateral_action", "extension")]
  | .right => [("ipsilateral_action", "flexion"), ("contralateral_action", "extension")]
theorem motorCrossedExtensorLeft : motorCrossedExtensor .left = [("ipsilateral_action", "flexion"), ("contralateral_action", "extension")] := rfl
theorem motorCrossedExtensorRight : motorCrossedExtensor .right = [("ipsilateral_action", "flexion"), ("contralateral_action", "extension")] := rfl

inductive MotorReciprocalCase where | homonymousMotor | antagonistMotor deriving DecidableEq, Repr
def motorReciprocal : MotorReciprocalCase → List (String × String)
  | .homonymousMotor => [("effect", "excitation"), ("route", "monosynaptic")]
  | .antagonistMotor => [("effect", "inhibition"), ("route", "inhibitory_interneuron")]
theorem motorReciprocalHomonymousMotor : motorReciprocal .homonymousMotor = [("effect", "excitation"), ("route", "monosynaptic")] := rfl
theorem motorReciprocalAntagonistMotor : motorReciprocal .antagonistMotor = [("effect", "inhibition"), ("route", "inhibitory_interneuron")] := rfl

inductive MotorSpinalShockCase where | early | afterRecovery deriving DecidableEq, Repr
def motorSpinalShock : MotorSpinalShockCase → List (String × String)
  | .early => [("spinal_reflex_tendency", "suppressed")]
  | .afterRecovery => [("spinal_reflex_tendency", "can_return_or_be_exaggerated")]
theorem motorSpinalShockEarly : motorSpinalShock .early = [("spinal_reflex_tendency", "suppressed")] := rfl
theorem motorSpinalShockAfterRecovery : motorSpinalShock .afterRecovery = [("spinal_reflex_tendency", "can_return_or_be_exaggerated")] := rfl

inductive MotorRigidityCase where | alpha | gamma deriving DecidableEq, Repr
def motorRigidity : MotorRigidityCase → List (String × String)
  | .alpha => [("principal_route", "direct_alpha_motor_facilitation")]
  | .gamma => [("principal_route", "gamma_spindle_ia_alpha_loop")]
theorem motorRigidityAlpha : motorRigidity .alpha = [("principal_route", "direct_alpha_motor_facilitation")] := rfl
theorem motorRigidityGamma : motorRigidity .gamma = [("principal_route", "gamma_spindle_ia_alpha_loop")] := rfl

inductive MotorBasalPathwayCase where | direct | indirect deriving DecidableEq, Repr
def motorBasalPathway : MotorBasalPathwayCase → List (String × String)
  | .direct => [("output_nucleus_inhibition_of_thalamus", "decrease"), ("motor_tendency", "facilitate")]
  | .indirect => [("output_nucleus_inhibition_of_thalamus", "increase"), ("motor_tendency", "suppress")]
theorem motorBasalPathwayDirect : motorBasalPathway .direct = [("output_nucleus_inhibition_of_thalamus", "decrease"), ("motor_tendency", "facilitate")] := rfl
theorem motorBasalPathwayIndirect : motorBasalPathway .indirect = [("output_nucleus_inhibition_of_thalamus", "increase"), ("motor_tendency", "suppress")] := rfl

inductive MotorBasalDopamineCase where | d1 | d2 deriving DecidableEq, Repr
def motorBasalDopamine : MotorBasalDopamineCase → List (String × String)
  | .d1 => [("pathway", "direct"), ("pathway_activity", "increase"), ("motor_tendency", "facilitate")]
  | .d2 => [("pathway", "indirect"), ("pathway_activity", "decrease"), ("motor_tendency", "facilitate")]
theorem motorBasalDopamineD1 : motorBasalDopamine .d1 = [("pathway", "direct"), ("pathway_activity", "increase"), ("motor_tendency", "facilitate")] := rfl
theorem motorBasalDopamineD2 : motorBasalDopamine .d2 = [("pathway", "indirect"), ("pathway_activity", "decrease"), ("motor_tendency", "facilitate")] := rfl

inductive MotorCerebellarZoneCase where | vestibulocerebellum | spinocerebellum | cerebrocerebellum deriving DecidableEq, Repr
def motorCerebellarZone : MotorCerebellarZoneCase → List (String × String)
  | .vestibulocerebellum => [("principal_role", "balance_and_eye_movements")]
  | .spinocerebellum => [("principal_role", "posture_and_ongoing_movement")]
  | .cerebrocerebellum => [("principal_role", "planning_and_skilled_coordination")]
theorem motorCerebellarZoneVestibulocerebellum : motorCerebellarZone .vestibulocerebellum = [("principal_role", "balance_and_eye_movements")] := rfl
theorem motorCerebellarZoneSpinocerebellum : motorCerebellarZone .spinocerebellum = [("principal_role", "posture_and_ongoing_movement")] := rfl
theorem motorCerebellarZoneCerebrocerebellum : motorCerebellarZone .cerebrocerebellum = [("principal_role", "planning_and_skilled_coordination")] := rfl

inductive MotorCorticalRegionCase where | primaryMotor | premotor | supplementaryMotor deriving DecidableEq, Repr
def motorCorticalRegion : MotorCorticalRegionCase → List (String × String)
  | .primaryMotor => [("principal_role", "movement_execution")]
  | .premotor => [("principal_role", "movement_preparation")]
  | .supplementaryMotor => [("principal_role", "sequencing_and_bilateral_coordination")]
theorem motorCorticalRegionPrimaryMotor : motorCorticalRegion .primaryMotor = [("principal_role", "movement_execution")] := rfl
theorem motorCorticalRegionPremotor : motorCorticalRegion .premotor = [("principal_role", "movement_preparation")] := rfl
theorem motorCorticalRegionSupplementaryMotor : motorCorticalRegion .supplementaryMotor = [("principal_role", "sequencing_and_bilateral_coordination")] := rfl

inductive MotorCorticospinalCase where | lateral | anterior deriving DecidableEq, Repr
def motorCorticospinal : MotorCorticospinalCase → List (String × String)
  | .lateral => [("principal_role", "distal_skilled_movement")]
  | .anterior => [("principal_role", "axial_proximal_control")]
theorem motorCorticospinalLateral : motorCorticospinal .lateral = [("principal_role", "distal_skilled_movement")] := rfl
theorem motorCorticospinalAnterior : motorCorticospinal .anterior = [("principal_role", "axial_proximal_control")] := rfl

inductive MotorIdealLesionCase where | upperAfterAcutePhase | lower deriving DecidableEq, Repr
def motorIdealLesion : MotorIdealLesionCase → List (String × String)
  | .upperAfterAcutePhase => [("typical_reflex", "increased"), ("tone", "increased")]
  | .lower => [("typical_reflex", "decreased"), ("tone", "decreased")]
theorem motorIdealLesionUpperAfterAcutePhase : motorIdealLesion .upperAfterAcutePhase = [("typical_reflex", "increased"), ("tone", "increased")] := rfl
theorem motorIdealLesionLower : motorIdealLesion .lower = [("typical_reflex", "decreased"), ("tone", "decreased")] := rfl

inductive AutonomicBranchCase where | sympathetic | parasympathetic deriving DecidableEq, Repr
def autonomicBranch : AutonomicBranchCase → List (String × String)
  | .sympathetic => [("origin", "thoracolumbar"), ("ganglion_location", "near_spinal_cord"), ("preganglionic", "usually_short"), ("postganglionic", "usually_long")]
  | .parasympathetic => [("origin", "craniosacral"), ("ganglion_location", "near_or_in_target"), ("preganglionic", "usually_long"), ("postganglionic", "usually_short")]
theorem autonomicBranchSympathetic : autonomicBranch .sympathetic = [("origin", "thoracolumbar"), ("ganglion_location", "near_spinal_cord"), ("preganglionic", "usually_short"), ("postganglionic", "usually_long")] := rfl
theorem autonomicBranchParasympathetic : autonomicBranch .parasympathetic = [("origin", "craniosacral"), ("ganglion_location", "near_or_in_target"), ("preganglionic", "usually_long"), ("postganglionic", "usually_short")] := rfl

inductive AutonomicTransmitterCase where | sympatheticPreganglionic | parasympatheticPreganglionic | parasympatheticPostganglionic | typicalSympatheticPostganglionic | sweatGlandThermoregulatory | adrenalMedullaPreganglionic deriving DecidableEq, Repr
def autonomicTransmitter : AutonomicTransmitterCase → List (String × String)
  | .sympatheticPreganglionic => [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")]
  | .parasympatheticPreganglionic => [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")]
  | .parasympatheticPostganglionic => [("transmitter", "acetylcholine"), ("target_receptor_family", "muscarinic")]
  | .typicalSympatheticPostganglionic => [("transmitter", "norepinephrine"), ("target_receptor_family", "adrenergic")]
  | .sweatGlandThermoregulatory => [("transmitter", "acetylcholine"), ("target_receptor_family", "muscarinic")]
  | .adrenalMedullaPreganglionic => [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")]
theorem autonomicTransmitterSympatheticPreganglionic : autonomicTransmitter .sympatheticPreganglionic = [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")] := rfl
theorem autonomicTransmitterParasympatheticPreganglionic : autonomicTransmitter .parasympatheticPreganglionic = [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")] := rfl
theorem autonomicTransmitterParasympatheticPostganglionic : autonomicTransmitter .parasympatheticPostganglionic = [("transmitter", "acetylcholine"), ("target_receptor_family", "muscarinic")] := rfl
theorem autonomicTransmitterTypicalSympatheticPostganglionic : autonomicTransmitter .typicalSympatheticPostganglionic = [("transmitter", "norepinephrine"), ("target_receptor_family", "adrenergic")] := rfl
theorem autonomicTransmitterSweatGlandThermoregulatory : autonomicTransmitter .sweatGlandThermoregulatory = [("transmitter", "acetylcholine"), ("target_receptor_family", "muscarinic")] := rfl
theorem autonomicTransmitterAdrenalMedullaPreganglionic : autonomicTransmitter .adrenalMedullaPreganglionic = [("transmitter", "acetylcholine"), ("target_receptor_family", "nicotinic_neuronal")] := rfl

inductive AutonomicCardiacCase where | saMuscarinic | saBeta1 | avMuscarinic | avBeta1 | myocardialBeta1 | atrialMuscarinic deriving DecidableEq, Repr
def autonomicCardiac : AutonomicCardiacCase → List (String × String)
  | .saMuscarinic => [("receptor", "m2"), ("effect", "rate_decrease")]
  | .saBeta1 => [("receptor", "beta1"), ("effect", "rate_increase")]
  | .avMuscarinic => [("receptor", "m2"), ("effect", "conduction_decrease")]
  | .avBeta1 => [("receptor", "beta1"), ("effect", "conduction_increase")]
  | .myocardialBeta1 => [("receptor", "beta1"), ("effect", "contractility_increase")]
  | .atrialMuscarinic => [("receptor", "m2"), ("effect", "contractility_decrease")]
theorem autonomicCardiacSaMuscarinic : autonomicCardiac .saMuscarinic = [("receptor", "m2"), ("effect", "rate_decrease")] := rfl
theorem autonomicCardiacSaBeta1 : autonomicCardiac .saBeta1 = [("receptor", "beta1"), ("effect", "rate_increase")] := rfl
theorem autonomicCardiacAvMuscarinic : autonomicCardiac .avMuscarinic = [("receptor", "m2"), ("effect", "conduction_decrease")] := rfl
theorem autonomicCardiacAvBeta1 : autonomicCardiac .avBeta1 = [("receptor", "beta1"), ("effect", "conduction_increase")] := rfl
theorem autonomicCardiacMyocardialBeta1 : autonomicCardiac .myocardialBeta1 = [("receptor", "beta1"), ("effect", "contractility_increase")] := rfl
theorem autonomicCardiacAtrialMuscarinic : autonomicCardiac .atrialMuscarinic = [("receptor", "m2"), ("effect", "contractility_decrease")] := rfl

inductive AutonomicSmoothMuscleCase where | vascularAlpha1 | vascularBeta2 | bronchialMuscarinic | bronchialBeta2 | giWallMuscarinic | giSphincterAlpha1 | bladderDetrusorMuscarinic | bladderOutletAlpha1 | irisSphincterMuscarinic | irisRadialAlpha1 deriving DecidableEq, Repr
def autonomicSmoothMuscle : AutonomicSmoothMuscleCase → List (String × String)
  | .vascularAlpha1 => [("response", "contraction")]
  | .vascularBeta2 => [("response", "relaxation")]
  | .bronchialMuscarinic => [("response", "contraction")]
  | .bronchialBeta2 => [("response", "relaxation")]
  | .giWallMuscarinic => [("response", "contraction")]
  | .giSphincterAlpha1 => [("response", "contraction")]
  | .bladderDetrusorMuscarinic => [("response", "contraction")]
  | .bladderOutletAlpha1 => [("response", "contraction")]
  | .irisSphincterMuscarinic => [("response", "contraction")]
  | .irisRadialAlpha1 => [("response", "contraction")]
theorem autonomicSmoothMuscleVascularAlpha1 : autonomicSmoothMuscle .vascularAlpha1 = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleVascularBeta2 : autonomicSmoothMuscle .vascularBeta2 = [("response", "relaxation")] := rfl
theorem autonomicSmoothMuscleBronchialMuscarinic : autonomicSmoothMuscle .bronchialMuscarinic = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleBronchialBeta2 : autonomicSmoothMuscle .bronchialBeta2 = [("response", "relaxation")] := rfl
theorem autonomicSmoothMuscleGiWallMuscarinic : autonomicSmoothMuscle .giWallMuscarinic = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleGiSphincterAlpha1 : autonomicSmoothMuscle .giSphincterAlpha1 = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleBladderDetrusorMuscarinic : autonomicSmoothMuscle .bladderDetrusorMuscarinic = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleBladderOutletAlpha1 : autonomicSmoothMuscle .bladderOutletAlpha1 = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleIrisSphincterMuscarinic : autonomicSmoothMuscle .irisSphincterMuscarinic = [("response", "contraction")] := rfl
theorem autonomicSmoothMuscleIrisRadialAlpha1 : autonomicSmoothMuscle .irisRadialAlpha1 = [("response", "contraction")] := rfl

inductive AutonomicGlandCase where | salivaryParasympathetic | salivarySympathetic | giGlandMuscarinic | thermoregulatorySweatMuscarinic | adrenalMedullaNicotinic deriving DecidableEq, Repr
def autonomicGland : AutonomicGlandCase → List (String × String)
  | .salivaryParasympathetic => [("effect", "watery_secretion")]
  | .salivarySympathetic => [("effect", "protein_rich_secretion")]
  | .giGlandMuscarinic => [("effect", "secretion_increase")]
  | .thermoregulatorySweatMuscarinic => [("effect", "sweating_increase")]
  | .adrenalMedullaNicotinic => [("effect", "catecholamine_release")]
theorem autonomicGlandSalivaryParasympathetic : autonomicGland .salivaryParasympathetic = [("effect", "watery_secretion")] := rfl
theorem autonomicGlandSalivarySympathetic : autonomicGland .salivarySympathetic = [("effect", "protein_rich_secretion")] := rfl
theorem autonomicGlandGiGlandMuscarinic : autonomicGland .giGlandMuscarinic = [("effect", "secretion_increase")] := rfl
theorem autonomicGlandThermoregulatorySweatMuscarinic : autonomicGland .thermoregulatorySweatMuscarinic = [("effect", "sweating_increase")] := rfl
theorem autonomicGlandAdrenalMedullaNicotinic : autonomicGland .adrenalMedullaNicotinic = [("effect", "catecholamine_release")] := rfl

inductive AutonomicPupilCase where | parasympathetic | sympathetic deriving DecidableEq, Repr
def autonomicPupil : AutonomicPupilCase → List (String × String)
  | .parasympathetic => [("muscle", "sphincter_contraction"), ("pupil", "constriction")]
  | .sympathetic => [("muscle", "radial_contraction"), ("pupil", "dilation")]
theorem autonomicPupilParasympathetic : autonomicPupil .parasympathetic = [("muscle", "sphincter_contraction"), ("pupil", "constriction")] := rfl
theorem autonomicPupilSympathetic : autonomicPupil .sympathetic = [("muscle", "radial_contraction"), ("pupil", "dilation")] := rfl

inductive AutonomicControlLevelCase where | spinalCord | brainstem | hypothalamus | limbicCortex deriving DecidableEq, Repr
def autonomicControlLevel : AutonomicControlLevelCase → List (String × String)
  | .spinalCord => [("representative_role", "basic_visceral_reflexes")]
  | .brainstem => [("representative_role", "cardiorespiratory_and_visceral_integration")]
  | .hypothalamus => [("representative_role", "homeostatic_and_endocrine_integration")]
  | .limbicCortex => [("representative_role", "context_and_emotion_linked_regulation")]
theorem autonomicControlLevelSpinalCord : autonomicControlLevel .spinalCord = [("representative_role", "basic_visceral_reflexes")] := rfl
theorem autonomicControlLevelBrainstem : autonomicControlLevel .brainstem = [("representative_role", "cardiorespiratory_and_visceral_integration")] := rfl
theorem autonomicControlLevelHypothalamus : autonomicControlLevel .hypothalamus = [("representative_role", "homeostatic_and_endocrine_integration")] := rfl
theorem autonomicControlLevelLimbicCortex : autonomicControlLevel .limbicCortex = [("representative_role", "context_and_emotion_linked_regulation")] := rfl

inductive AutonomicThirstCase where | reducedEffectiveVolume | increasedPlasmaOsmolality deriving DecidableEq, Repr
def autonomicThirst : AutonomicThirstCase → List (String × String)
  | .reducedEffectiveVolume => [("kind", "volumetric"), ("signal", "volume_signals_and_angii")]
  | .increasedPlasmaOsmolality => [("kind", "osmotic"), ("signal", "osmoreceptor_signaling")]
theorem autonomicThirstReducedEffectiveVolume : autonomicThirst .reducedEffectiveVolume = [("kind", "volumetric"), ("signal", "volume_signals_and_angii")] := rfl
theorem autonomicThirstIncreasedPlasmaOsmolality : autonomicThirst .increasedPlasmaOsmolality = [("kind", "osmotic"), ("signal", "osmoreceptor_signaling")] := rfl

inductive EegBandReferenceCase where | alpha | beta | theta | delta deriving DecidableEq, Repr
def eegBandReference : EegBandReferenceCase → List (String × String)
  | .alpha => [("min_hz", "8"), ("max_hz", "13"), ("typical_context", "relaxed_awake_eyes_closed")]
  | .beta => [("min_hz", "14"), ("max_hz", "30"), ("typical_context", "active_awake")]
  | .theta => [("min_hz", "4"), ("max_hz", "7"), ("typical_context", "drowsiness_or_childhood")]
  | .delta => [("min_hz", "0.5"), ("max_hz", "3"), ("typical_context", "deep_nrem")]
theorem eegBandReferenceAlpha : eegBandReference .alpha = [("min_hz", "8"), ("max_hz", "13"), ("typical_context", "relaxed_awake_eyes_closed")] := rfl
theorem eegBandReferenceBeta : eegBandReference .beta = [("min_hz", "14"), ("max_hz", "30"), ("typical_context", "active_awake")] := rfl
theorem eegBandReferenceTheta : eegBandReference .theta = [("min_hz", "4"), ("max_hz", "7"), ("typical_context", "drowsiness_or_childhood")] := rfl
theorem eegBandReferenceDelta : eegBandReference .delta = [("min_hz", "0.5"), ("max_hz", "3"), ("typical_context", "deep_nrem")] := rfl

inductive EegAlphaBlockCase where | relaxedEyesClosed | eyesOpenAttention deriving DecidableEq, Repr
def eegAlphaBlock : EegAlphaBlockCase → List (String × String)
  | .relaxedEyesClosed => [("alpha_tendency", "prominent")]
  | .eyesOpenAttention => [("alpha_tendency", "reduced")]
theorem eegAlphaBlockRelaxedEyesClosed : eegAlphaBlock .relaxedEyesClosed = [("alpha_tendency", "prominent")] := rfl
theorem eegAlphaBlockEyesOpenAttention : eegAlphaBlock .eyesOpenAttention = [("alpha_tendency", "reduced")] := rfl

inductive SleepStageCase where | n1 | n2 | n3 | rem deriving DecidableEq, Repr
def sleepStage : SleepStageCase → List (String × String)
  | .n1 => [("eeg_feature", "low_amplitude_mixed_theta"), ("muscle_tone", "reduced")]
  | .n2 => [("eeg_feature", "sleep_spindles_and_k_complexes"), ("muscle_tone", "reduced")]
  | .n3 => [("eeg_feature", "high_amplitude_slow_waves"), ("muscle_tone", "reduced")]
  | .rem => [("eeg_feature", "low_amplitude_mixed_frequency"), ("muscle_tone", "markedly_reduced")]
theorem sleepStageN1 : sleepStage .n1 = [("eeg_feature", "low_amplitude_mixed_theta"), ("muscle_tone", "reduced")] := rfl
theorem sleepStageN2 : sleepStage .n2 = [("eeg_feature", "sleep_spindles_and_k_complexes"), ("muscle_tone", "reduced")] := rfl
theorem sleepStageN3 : sleepStage .n3 = [("eeg_feature", "high_amplitude_slow_waves"), ("muscle_tone", "reduced")] := rfl
theorem sleepStageRem : sleepStage .rem = [("eeg_feature", "low_amplitude_mixed_frequency"), ("muscle_tone", "markedly_reduced")] := rfl

inductive SleepNremRemCase where | nrem | rem deriving DecidableEq, Repr
def sleepNremRem : SleepNremRemCase → List (String × String)
  | .nrem => [("brain_eeg", "more_synchronized_with_depth"), ("eyes", "no_characteristic_rapid_movements"), ("skeletal_tone", "reduced")]
  | .rem => [("brain_eeg", "desynchronized"), ("eyes", "rapid_movements"), ("skeletal_tone", "marked_atonia")]
theorem sleepNremRemNrem : sleepNremRem .nrem = [("brain_eeg", "more_synchronized_with_depth"), ("eyes", "no_characteristic_rapid_movements"), ("skeletal_tone", "reduced")] := rfl
theorem sleepNremRemRem : sleepNremRem .rem = [("brain_eeg", "desynchronized"), ("eyes", "rapid_movements"), ("skeletal_tone", "marked_atonia")] := rfl

inductive SleepWakeControllerCase where | aras | orexinNeurons | locusCoeruleus | tuberomammillary | vlpo | scn deriving DecidableEq, Repr
def sleepWakeController : SleepWakeControllerCase → List (String × String)
  | .aras => [("representative_role", "arousal")]
  | .orexinNeurons => [("representative_role", "stabilize_wakefulness")]
  | .locusCoeruleus => [("representative_role", "arousal_modulation")]
  | .tuberomammillary => [("representative_role", "histaminergic_arousal")]
  | .vlpo => [("representative_role", "promote_nrem_via_inhibition")]
  | .scn => [("representative_role", "circadian_timing")]
theorem sleepWakeControllerAras : sleepWakeController .aras = [("representative_role", "arousal")] := rfl
theorem sleepWakeControllerOrexinNeurons : sleepWakeController .orexinNeurons = [("representative_role", "stabilize_wakefulness")] := rfl
theorem sleepWakeControllerLocusCoeruleus : sleepWakeController .locusCoeruleus = [("representative_role", "arousal_modulation")] := rfl
theorem sleepWakeControllerTuberomammillary : sleepWakeController .tuberomammillary = [("representative_role", "histaminergic_arousal")] := rfl
theorem sleepWakeControllerVlpo : sleepWakeController .vlpo = [("representative_role", "promote_nrem_via_inhibition")] := rfl
theorem sleepWakeControllerScn : sleepWakeController .scn = [("representative_role", "circadian_timing")] := rfl

inductive LearningTypeCase where | habituation | sensitization | classicalConditioning | operantConditioning deriving DecidableEq, Repr
def learningType : LearningTypeCase → List (String × String)
  | .habituation => [("category", "nonassociative"), ("association", "reduced_response")]
  | .sensitization => [("category", "nonassociative"), ("association", "enhanced_response")]
  | .classicalConditioning => [("category", "associative"), ("association", "stimulus_stimulus")]
  | .operantConditioning => [("category", "associative"), ("association", "behavior_consequence")]
theorem learningTypeHabituation : learningType .habituation = [("category", "nonassociative"), ("association", "reduced_response")] := rfl
theorem learningTypeSensitization : learningType .sensitization = [("category", "nonassociative"), ("association", "enhanced_response")] := rfl
theorem learningTypeClassicalConditioning : learningType .classicalConditioning = [("category", "associative"), ("association", "stimulus_stimulus")] := rfl
theorem learningTypeOperantConditioning : learningType .operantConditioning = [("category", "associative"), ("association", "behavior_consequence")] := rfl

inductive MemoryTypeCase where | episodic | semantic | procedural deriving DecidableEq, Repr
def memoryType : MemoryTypeCase → List (String × String)
  | .episodic => [("class", "declarative"), ("representative_network", "medial_temporal_hippocampal")]
  | .semantic => [("class", "declarative"), ("representative_network", "medial_temporal_and_neocortical")]
  | .procedural => [("class", "nondeclarative"), ("representative_network", "striatal_cerebellar")]
theorem memoryTypeEpisodic : memoryType .episodic = [("class", "declarative"), ("representative_network", "medial_temporal_hippocampal")] := rfl
theorem memoryTypeSemantic : memoryType .semantic = [("class", "declarative"), ("representative_network", "medial_temporal_and_neocortical")] := rfl
theorem memoryTypeProcedural : memoryType .procedural = [("class", "nondeclarative"), ("representative_network", "striatal_cerebellar")] := rfl

inductive MemoryTimeScaleCase where | working | longTerm deriving DecidableEq, Repr
def memoryTimeScale : MemoryTimeScaleCase → List (String × String)
  | .working => [("principal_feature", "temporary_active_maintenance_and_manipulation")]
  | .longTerm => [("principal_feature", "durable_storage_after_consolidation")]
theorem memoryTimeScaleWorking : memoryTimeScale .working = [("principal_feature", "temporary_active_maintenance_and_manipulation")] := rfl
theorem memoryTimeScaleLongTerm : memoryTimeScale .longTerm = [("principal_feature", "durable_storage_after_consolidation")] := rfl

inductive LanguageRegionCase where | broca | wernicke | angularGyrus | posteriorMiddleFrontal deriving DecidableEq, Repr
def languageRegion : LanguageRegionCase → List (String × String)
  | .broca => [("representative_function", "speech_production_and_language_organization")]
  | .wernicke => [("representative_function", "comprehension_and_language_processing")]
  | .angularGyrus => [("representative_function", "written_language_processing")]
  | .posteriorMiddleFrontal => [("representative_function", "writing_related_processing")]
theorem languageRegionBroca : languageRegion .broca = [("representative_function", "speech_production_and_language_organization")] := rfl
theorem languageRegionWernicke : languageRegion .wernicke = [("representative_function", "comprehension_and_language_processing")] := rfl
theorem languageRegionAngularGyrus : languageRegion .angularGyrus = [("representative_function", "written_language_processing")] := rfl
theorem languageRegionPosteriorMiddleFrontal : languageRegion .posteriorMiddleFrontal = [("representative_function", "writing_related_processing")] := rfl

inductive LanguageIdealProfileCase where | broca | wernicke | angularGyrus | posteriorMiddleFrontal deriving DecidableEq, Repr
def languageIdealProfile : LanguageIdealProfileCase → List (String × String)
  | .broca => [("ideal_function_affected", "speech_production")]
  | .wernicke => [("ideal_function_affected", "spoken_language_comprehension")]
  | .angularGyrus => [("ideal_function_affected", "reading")]
  | .posteriorMiddleFrontal => [("ideal_function_affected", "writing")]
theorem languageIdealProfileBroca : languageIdealProfile .broca = [("ideal_function_affected", "speech_production")] := rfl
theorem languageIdealProfileWernicke : languageIdealProfile .wernicke = [("ideal_function_affected", "spoken_language_comprehension")] := rfl
theorem languageIdealProfileAngularGyrus : languageIdealProfile .angularGyrus = [("ideal_function_affected", "reading")] := rfl
theorem languageIdealProfilePosteriorMiddleFrontal : languageIdealProfile .posteriorMiddleFrontal = [("ideal_function_affected", "writing")] := rfl

-- Arithmetic models use unbounded Lean Int; the Rust boundary accepts signed 64-bit inputs.
def transitNumerator (distance : Int) := 1000*distance
theorem transitZero : transitNumerator 0 = 0 := rfl
theorem transitExample : transitNumerator 1000 = 1000000 := rfl
theorem transitAdditive (a b : Int) : transitNumerator (a+b) = transitNumerator a + transitNumerator b := by unfold transitNumerator; omega
theorem transitSpeedPositive (d : Int) (h : 0 ≤ d) : 0 ≤ transitNumerator d := by unfold transitNumerator; omega

def netTrigger (base x y : Int) := base+x+y
def reaches (v t : Int) : Bool := decide (t ≤ v)
theorem sumZero (v : Int) : netTrigger v 0 0=v := by simp [netTrigger]
theorem sumCommutative (v x y : Int) : netTrigger v x y=netTrigger v y x := by unfold netTrigger; omega
theorem sumMonotone (v x y x2 : Int) (h : x ≤ x2) : netTrigger v x y ≤ netTrigger v x2 y := by unfold netTrigger; omega
theorem thresholdEqual (t : Int) : reaches t t=true := by simp [reaches]
theorem thresholdBelow (v t : Int) (h : v<t) : reaches v t=false := by simp [reaches,show ¬ t≤v by omega]

def chlorideResponse (vm ecl : Int) : String × String :=
  if vm<ecl then ("outward","depolarizing")
  else if ecl<vm then ("inward","hyperpolarizing")
  else ("no_net_passive_flux","no_driving_voltage")
theorem chlorideEqual (v : Int) : chlorideResponse v v=("no_net_passive_flux","no_driving_voltage") := by simp [chlorideResponse]
theorem chlorideAbove (v e : Int) (h : v<e) : chlorideResponse v e=("outward","depolarizing") := by simp [chlorideResponse,h]
theorem chlorideBelow (v e : Int) (h : e<v) : chlorideResponse v e=("inward","hyperpolarizing") := by simp [chlorideResponse,show ¬ v<e by omega,h]

def centralDelay (reaction afferent efferent effector : Int) := reaction-afferent-efferent-effector
theorem delayConservation (a b c d : Int) : centralDelay a b c d+b+c+d=a := by unfold centralDelay; omega
theorem delayNonnegative (a b c d : Int) (h : b+c+d≤a) : 0≤centralDelay a b c d := by unfold centralDelay; omega
theorem delayExample : centralDelay 22000 9000 10000 2300=700 := rfl

-- Textbook reference intervals, not a continuous clinical classifier.
def eegBand (f : Int) : String :=
  if 500≤f ∧ f≤3000 then "delta"
  else if 4000≤f ∧ f≤7000 then "theta"
  else if 8000≤f ∧ f≤13000 then "alpha"
  else if 14000≤f ∧ f≤30000 then "beta"
  else "unlisted"
theorem bandDeltaLow : eegBand 500="delta" := by decide
theorem bandThetaLow : eegBand 4000="theta" := by decide
theorem bandAlphaLow : eegBand 8000="alpha" := by decide
theorem bandBetaHigh : eegBand 30000="beta" := by decide
theorem bandGap : eegBand 3500="unlisted" := by decide
theorem bandOutside (f : Int) (h : 30000<f) : eegBand f="unlisted" := by
  unfold eegBand
  simp [show ¬(500≤f ∧ f≤3000) by omega,show ¬(4000≤f ∧ f≤7000) by omega,show ¬(8000≤f ∧ f≤13000) by omega,show ¬(14000≤f ∧ f≤30000) by omega]
-- Cross-model consistency, checking fields returned by the same functions called by the CLI.
def fieldValue (key : String) (fields : List (String × String)) : Option String :=
  (fields.find? (fun p => p.1 == key)).map Prod.snd
theorem preganglionicCommon :
  autonomicTransmitter .sympatheticPreganglionic =
  autonomicTransmitter .parasympatheticPreganglionic := rfl
theorem dopamineBothFacilitate (r : MotorBasalDopamineCase) :
  fieldValue "motor_tendency" (motorBasalDopamine r)=some "facilitate" := by cases r <;> decide
theorem sameSideDorsal (side : SensoryHypotheticalHemicordCase) :
  fieldValue "dorsal_column_below" (sensoryHypotheticalHemicord side) ≠
    fieldValue "anterolateral_below" (sensoryHypotheticalHemicord side) := by cases side <;> decide
theorem ca1PlasticityContrast :
  fieldValue "plasticity" (plasticityCa1 .strong) ≠
  fieldValue "plasticity" (plasticityCa1 .moderateSustained) := by decide
end Neural
