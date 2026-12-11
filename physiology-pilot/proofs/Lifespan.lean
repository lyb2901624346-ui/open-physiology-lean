import Std
namespace Lifespan

-- Source-linked educational models, not clinical truth.

inductive GrowthDefinitionCase where | growth | development deriving DecidableEq, Repr
def growthDefinition : GrowthDefinitionCase → List (String × String)
  | .growth => [("emphasis", "quantitative_structural_change")]
  | .development => [("emphasis", "functional_and_structural_maturation")]
theorem growthDefinitionGrowth : growthDefinition .growth = [("emphasis", "quantitative_structural_change")] := rfl
theorem growthDefinitionDevelopment : growthDefinition .development = [("emphasis", "functional_and_structural_maturation")] := rfl

inductive GrowthTrajectoryCase where | earlyLife | interveningChildhood | puberty | postFusion deriving DecidableEq, Repr
def growthTrajectory : GrowthTrajectoryCase → List (String × String)
  | .earlyLife => [("relative_pattern", "first_spurt")]
  | .interveningChildhood => [("relative_pattern", "relatively_steady")]
  | .puberty => [("relative_pattern", "second_spurt")]
  | .postFusion => [("relative_pattern", "longitudinal_growth_ceases")]
theorem growthTrajectoryEarlyLife : growthTrajectory .earlyLife = [("relative_pattern", "first_spurt")] := rfl
theorem growthTrajectoryInterveningChildhood : growthTrajectory .interveningChildhood = [("relative_pattern", "relatively_steady")] := rfl
theorem growthTrajectoryPuberty : growthTrajectory .puberty = [("relative_pattern", "second_spurt")] := rfl
theorem growthTrajectoryPostFusion : growthTrajectory .postFusion = [("relative_pattern", "longitudinal_growth_ceases")] := rfl

inductive GrowthEpiphysealStateCase where | openPlate | fused deriving DecidableEq, Repr
def growthEpiphysealState : GrowthEpiphysealStateCase → List (String × String)
  | .openPlate => [("longitudinal_growth", "possible_if_other_requirements_met")]
  | .fused => [("longitudinal_growth", "ordinary_growth_plate_extension_unavailable")]
theorem growthEpiphysealStateOpen : growthEpiphysealState .openPlate = [("longitudinal_growth", "possible_if_other_requirements_met")] := rfl
theorem growthEpiphysealStateFused : growthEpiphysealState .fused = [("longitudinal_growth", "ordinary_growth_plate_extension_unavailable")] := rfl

inductive GrowthSystemPatternCase where | neural | lymphoid | reproductive | general deriving DecidableEq, Repr
def growthSystemPattern : GrowthSystemPatternCase → List (String × String)
  | .neural => [("relative_pattern", "early_rapid_growth")]
  | .lymphoid => [("relative_pattern", "overshoot_then_decline")]
  | .reproductive => [("relative_pattern", "later_acceleration")]
  | .general => [("relative_pattern", "general_body_growth_curve")]
theorem growthSystemPatternNeural : growthSystemPattern .neural = [("relative_pattern", "early_rapid_growth")] := rfl
theorem growthSystemPatternLymphoid : growthSystemPattern .lymphoid = [("relative_pattern", "overshoot_then_decline")] := rfl
theorem growthSystemPatternReproductive : growthSystemPattern .reproductive = [("relative_pattern", "later_acceleration")] := rfl
theorem growthSystemPatternGeneral : growthSystemPattern .general = [("relative_pattern", "general_body_growth_curve")] := rfl

inductive GrowthCatchupCase where | constraintPersists | priorConstraintResolved | noPriorConstraint deriving DecidableEq, Repr
def growthCatchup : GrowthCatchupCase → List (String × String)
  | .constraintPersists => [("interpretation", "recovery_not_established")]
  | .priorConstraintResolved => [("interpretation", "catchup_possible_not_guaranteed")]
  | .noPriorConstraint => [("interpretation", "catchup_label_not_established")]
theorem growthCatchupConstraintPersists : growthCatchup .constraintPersists = [("interpretation", "recovery_not_established")] := rfl
theorem growthCatchupPriorConstraintResolved : growthCatchup .priorConstraintResolved = [("interpretation", "catchup_possible_not_guaranteed")] := rfl
theorem growthCatchupNoPriorConstraint : growthCatchup .noPriorConstraint = [("interpretation", "catchup_label_not_established")] := rfl

inductive GrowthMotorKindCase where | posturalControl | locomotion | smallGraspOperation deriving DecidableEq, Repr
def growthMotorKind : GrowthMotorKindCase → List (String × String)
  | .posturalControl => [("category", "gross_motor")]
  | .locomotion => [("category", "gross_motor")]
  | .smallGraspOperation => [("category", "fine_motor")]
theorem growthMotorKindPosturalControl : growthMotorKind .posturalControl = [("category", "gross_motor")] := rfl
theorem growthMotorKindLocomotion : growthMotorKind .locomotion = [("category", "gross_motor")] := rfl
theorem growthMotorKindSmallGraspOperation : growthMotorKind .smallGraspOperation = [("category", "fine_motor")] := rfl

inductive GrowthMotorSequenceCase where | cephalocaudal | proximodistal | grossToFine | oppositeActionExample deriving DecidableEq, Repr
def growthMotorSequence : GrowthMotorSequenceCase → List (String × String)
  | .cephalocaudal => [("sequence", "head_toward_lower_body")]
  | .proximodistal => [("sequence", "proximal_toward_distal")]
  | .grossToFine => [("sequence", "gross_toward_fine")]
  | .oppositeActionExample => [("sequence", "forward_then_reverse")]
theorem growthMotorSequenceCephalocaudal : growthMotorSequence .cephalocaudal = [("sequence", "head_toward_lower_body")] := rfl
theorem growthMotorSequenceProximodistal : growthMotorSequence .proximodistal = [("sequence", "proximal_toward_distal")] := rfl
theorem growthMotorSequenceGrossToFine : growthMotorSequence .grossToFine = [("sequence", "gross_toward_fine")] := rfl
theorem growthMotorSequenceOppositeActionExample : growthMotorSequence .oppositeActionExample = [("sequence", "forward_then_reverse")] := rfl

inductive GrowthLanguageStageCase where | nonmeaningfulBabbling | meaningfulWords | expandingExpression deriving DecidableEq, Repr
def growthLanguageStage : GrowthLanguageStageCase → List (String × String)
  | .nonmeaningfulBabbling => [("stage", "preparatory")]
  | .meaningfulWords => [("stage", "language_development")]
  | .expandingExpression => [("stage", "language_development")]
theorem growthLanguageStageNonmeaningfulBabbling : growthLanguageStage .nonmeaningfulBabbling = [("stage", "preparatory")] := rfl
theorem growthLanguageStageMeaningfulWords : growthLanguageStage .meaningfulWords = [("stage", "language_development")] := rfl
theorem growthLanguageStageExpandingExpression : growthLanguageStage .expandingExpression = [("stage", "language_development")] := rfl

inductive GrowthEndocrinePhaseCase where | prenatal | postnatal | puberty deriving DecidableEq, Repr
def growthEndocrinePhase : GrowthEndocrinePhaseCase → List (String × String)
  | .prenatal => [("representative_regulation", "placental_factors_local_igf_insulin")]
  | .postnatal => [("representative_regulation", "gh_igf_axis")]
  | .puberty => [("representative_regulation", "gh_igf_and_sex_steroids")]
theorem growthEndocrinePhasePrenatal : growthEndocrinePhase .prenatal = [("representative_regulation", "placental_factors_local_igf_insulin")] := rfl
theorem growthEndocrinePhasePostnatal : growthEndocrinePhase .postnatal = [("representative_regulation", "gh_igf_axis")] := rfl
theorem growthEndocrinePhasePuberty : growthEndocrinePhase .puberty = [("representative_regulation", "gh_igf_and_sex_steroids")] := rfl

inductive GrowthHormoneRoleCase where | ghIgf | thyroidHormone | sexSteroids | insulin | glucocorticoidExcess deriving DecidableEq, Repr
def growthHormoneRole : GrowthHormoneRoleCase → List (String × String)
  | .ghIgf => [("principal_role", "growth_signaling")]
  | .thyroidHormone => [("principal_role", "neural_development_and_growth_support")]
  | .sexSteroids => [("principal_role", "pubertal_growth_and_epiphyseal_maturation")]
  | .insulin => [("principal_role", "anabolic_and_prenatal_growth_support")]
  | .glucocorticoidExcess => [("principal_role", "growth_inhibition")]
theorem growthHormoneRoleGhIgf : growthHormoneRole .ghIgf = [("principal_role", "growth_signaling")] := rfl
theorem growthHormoneRoleThyroidHormone : growthHormoneRole .thyroidHormone = [("principal_role", "neural_development_and_growth_support")] := rfl
theorem growthHormoneRoleSexSteroids : growthHormoneRole .sexSteroids = [("principal_role", "pubertal_growth_and_epiphyseal_maturation")] := rfl
theorem growthHormoneRoleInsulin : growthHormoneRole .insulin = [("principal_role", "anabolic_and_prenatal_growth_support")] := rfl
theorem growthHormoneRoleGlucocorticoidExcess : growthHormoneRole .glucocorticoidExcess = [("principal_role", "growth_inhibition")] := rfl

inductive GrowthThGhCooperationCase where | pituitary | growthResponse | igfResponse | earlyBrain deriving DecidableEq, Repr
def growthThGhCooperation : GrowthThGhCooperationCase → List (String × String)
  | .pituitary => [("role", "supports_gh_synthesis")]
  | .growthResponse => [("role", "supports_gh_effect")]
  | .igfResponse => [("role", "supports_igf_responsiveness")]
  | .earlyBrain => [("role", "supports_neural_development")]
theorem growthThGhCooperationPituitary : growthThGhCooperation .pituitary = [("role", "supports_gh_synthesis")] := rfl
theorem growthThGhCooperationGrowthResponse : growthThGhCooperation .growthResponse = [("role", "supports_gh_effect")] := rfl
theorem growthThGhCooperationIgfResponse : growthThGhCooperation .igfResponse = [("role", "supports_igf_responsiveness")] := rfl
theorem growthThGhCooperationEarlyBrain : growthThGhCooperation .earlyBrain = [("role", "supports_neural_development")] := rfl

inductive GrowthSexSteroidEffectCase where | pubertalGrowth | estrogenSignaling | aromatase deriving DecidableEq, Repr
def growthSexSteroidEffect : GrowthSexSteroidEffectCase → List (String × String)
  | .pubertalGrowth => [("role", "supports_growth_spurt")]
  | .estrogenSignaling => [("role", "promotes_epiphyseal_maturation")]
  | .aromatase => [("role", "androgen_to_estrogen_conversion")]
theorem growthSexSteroidEffectPubertalGrowth : growthSexSteroidEffect .pubertalGrowth = [("role", "supports_growth_spurt")] := rfl
theorem growthSexSteroidEffectEstrogenSignaling : growthSexSteroidEffect .estrogenSignaling = [("role", "promotes_epiphyseal_maturation")] := rfl
theorem growthSexSteroidEffectAromatase : growthSexSteroidEffect .aromatase = [("role", "androgen_to_estrogen_conversion")] := rfl

inductive GrowthGcTargetCase where | pituitaryGh | hepaticIgf1 | growthPlate deriving DecidableEq, Repr
def growthGcTarget : GrowthGcTargetCase → List (String × String)
  | .pituitaryGh => [("direction", "decrease_secretion")]
  | .hepaticIgf1 => [("direction", "decrease_production")]
  | .growthPlate => [("direction", "decrease_gh_igf_responsiveness")]
theorem growthGcTargetPituitaryGh : growthGcTarget .pituitaryGh = [("direction", "decrease_secretion")] := rfl
theorem growthGcTargetHepaticIgf1 : growthGcTarget .hepaticIgf1 = [("direction", "decrease_production")] := rfl
theorem growthGcTargetGrowthPlate : growthGcTarget .growthPlate = [("direction", "decrease_gh_igf_responsiveness")] := rfl

inductive GrowthFactorTypeCase where | inheritedVariation | ghSignal | nutrientAvailability | environmentalContaminant | socialSupport deriving DecidableEq, Repr
def growthFactorType : GrowthFactorTypeCase → List (String × String)
  | .inheritedVariation => [("category", "genetic")]
  | .ghSignal => [("category", "endocrine")]
  | .nutrientAvailability => [("category", "nutritional")]
  | .environmentalContaminant => [("category", "environmental")]
  | .socialSupport => [("category", "social_psychological")]
theorem growthFactorTypeInheritedVariation : growthFactorType .inheritedVariation = [("category", "genetic")] := rfl
theorem growthFactorTypeGhSignal : growthFactorType .ghSignal = [("category", "endocrine")] := rfl
theorem growthFactorTypeNutrientAvailability : growthFactorType .nutrientAvailability = [("category", "nutritional")] := rfl
theorem growthFactorTypeEnvironmentalContaminant : growthFactorType .environmentalContaminant = [("category", "environmental")] := rfl
theorem growthFactorTypeSocialSupport : growthFactorType .socialSupport = [("category", "social_psychological")] := rfl

inductive AgingLevelCase where | cell | organSystem | organism deriving DecidableEq, Repr
def agingLevel : AgingLevelCase → List (String × String)
  | .cell => [("description", "altered_cell_state")]
  | .organSystem => [("description", "reduced_functional_reserve_tendency")]
  | .organism => [("description", "integrated_age_related_change")]
theorem agingLevelCell : agingLevel .cell = [("description", "altered_cell_state")] := rfl
theorem agingLevelOrganSystem : agingLevel .organSystem = [("description", "reduced_functional_reserve_tendency")] := rfl
theorem agingLevelOrganism : agingLevel .organism = [("description", "integrated_age_related_change")] := rfl

inductive AgingHallmarkCase where | genomicInstability | telomereAttrition | epigeneticAlteration | lossOfProteostasis | disabledMacroautophagy | deregulatedNutrientSensing | mitochondrialDysfunction | cellularSenescence | stemCellExhaustion | alteredIntercellularCommunication | chronicInflammation | dysbiosis deriving DecidableEq, Repr
def agingHallmark : AgingHallmarkCase → List (String × String)
  | .genomicInstability => [("principal_change", "genome_maintenance_disturbance")]
  | .telomereAttrition => [("principal_change", "loss_of_terminal_repeat_length")]
  | .epigeneticAlteration => [("principal_change", "altered_epigenetic_regulation")]
  | .lossOfProteostasis => [("principal_change", "impaired_protein_homeostasis")]
  | .disabledMacroautophagy => [("principal_change", "impaired_macroautophagic_clearance")]
  | .deregulatedNutrientSensing => [("principal_change", "altered_nutrient_signal_regulation")]
  | .mitochondrialDysfunction => [("principal_change", "impaired_mitochondrial_function")]
  | .cellularSenescence => [("principal_change", "persistent_proliferative_arrest_state")]
  | .stemCellExhaustion => [("principal_change", "reduced_regenerative_capacity")]
  | .alteredIntercellularCommunication => [("principal_change", "altered_cell_to_cell_signals")]
  | .chronicInflammation => [("principal_change", "persistent_inflammatory_activity")]
  | .dysbiosis => [("principal_change", "disturbed_microbiota_ecology")]
theorem agingHallmarkGenomicInstability : agingHallmark .genomicInstability = [("principal_change", "genome_maintenance_disturbance")] := rfl
theorem agingHallmarkTelomereAttrition : agingHallmark .telomereAttrition = [("principal_change", "loss_of_terminal_repeat_length")] := rfl
theorem agingHallmarkEpigeneticAlteration : agingHallmark .epigeneticAlteration = [("principal_change", "altered_epigenetic_regulation")] := rfl
theorem agingHallmarkLossOfProteostasis : agingHallmark .lossOfProteostasis = [("principal_change", "impaired_protein_homeostasis")] := rfl
theorem agingHallmarkDisabledMacroautophagy : agingHallmark .disabledMacroautophagy = [("principal_change", "impaired_macroautophagic_clearance")] := rfl
theorem agingHallmarkDeregulatedNutrientSensing : agingHallmark .deregulatedNutrientSensing = [("principal_change", "altered_nutrient_signal_regulation")] := rfl
theorem agingHallmarkMitochondrialDysfunction : agingHallmark .mitochondrialDysfunction = [("principal_change", "impaired_mitochondrial_function")] := rfl
theorem agingHallmarkCellularSenescence : agingHallmark .cellularSenescence = [("principal_change", "persistent_proliferative_arrest_state")] := rfl
theorem agingHallmarkStemCellExhaustion : agingHallmark .stemCellExhaustion = [("principal_change", "reduced_regenerative_capacity")] := rfl
theorem agingHallmarkAlteredIntercellularCommunication : agingHallmark .alteredIntercellularCommunication = [("principal_change", "altered_cell_to_cell_signals")] := rfl
theorem agingHallmarkChronicInflammation : agingHallmark .chronicInflammation = [("principal_change", "persistent_inflammatory_activity")] := rfl
theorem agingHallmarkDysbiosis : agingHallmark .dysbiosis = [("principal_change", "disturbed_microbiota_ecology")] := rfl

inductive AgingHallmarkEvidenceCase where | ageAssociation | experimentalInduction | experimentalModeration deriving DecidableEq, Repr
def agingHallmarkEvidence : AgingHallmarkEvidenceCase → List (String × String)
  | .ageAssociation => [("interpretation", "association_not_causation")]
  | .experimentalInduction => [("interpretation", "mechanistic_evidence_in_tested_model")]
  | .experimentalModeration => [("interpretation", "intervention_evidence_in_tested_model")]
theorem agingHallmarkEvidenceAgeAssociation : agingHallmarkEvidence .ageAssociation = [("interpretation", "association_not_causation")] := rfl
theorem agingHallmarkEvidenceExperimentalInduction : agingHallmarkEvidence .experimentalInduction = [("interpretation", "mechanistic_evidence_in_tested_model")] := rfl
theorem agingHallmarkEvidenceExperimentalModeration : agingHallmarkEvidence .experimentalModeration = [("interpretation", "intervention_evidence_in_tested_model")] := rfl

inductive AgingSenescenceFeatureCase where | persistentArrest | enlargedFlattenedShape | saBetaGal | secretoryChange deriving DecidableEq, Repr
def agingSenescenceFeature : AgingSenescenceFeatureCase → List (String × String)
  | .persistentArrest => [("interpretation", "reduced_proliferative_capacity")]
  | .enlargedFlattenedShape => [("interpretation", "associated_morphology")]
  | .saBetaGal => [("interpretation", "supportive_marker_not_sufficient")]
  | .secretoryChange => [("interpretation", "altered_secreted_factors")]
theorem agingSenescenceFeaturePersistentArrest : agingSenescenceFeature .persistentArrest = [("interpretation", "reduced_proliferative_capacity")] := rfl
theorem agingSenescenceFeatureEnlargedFlattenedShape : agingSenescenceFeature .enlargedFlattenedShape = [("interpretation", "associated_morphology")] := rfl
theorem agingSenescenceFeatureSaBetaGal : agingSenescenceFeature .saBetaGal = [("interpretation", "supportive_marker_not_sufficient")] := rfl
theorem agingSenescenceFeatureSecretoryChange : agingSenescenceFeature .secretoryChange = [("interpretation", "altered_secreted_factors")] := rfl

inductive AgingSaspCase where | transientClearanceOrRepair | persistentSecretoryActivity deriving DecidableEq, Repr
def agingSasp : AgingSaspCase → List (String × String)
  | .transientClearanceOrRepair => [("possible_role", "immune_clearance_and_repair_support")]
  | .persistentSecretoryActivity => [("possible_role", "chronic_inflammatory_signaling")]
theorem agingSaspTransientClearanceOrRepair : agingSasp .transientClearanceOrRepair = [("possible_role", "immune_clearance_and_repair_support")] := rfl
theorem agingSaspPersistentSecretoryActivity : agingSasp .persistentSecretoryActivity = [("possible_role", "chronic_inflammatory_signaling")] := rfl

inductive AgingReserveCase where | ordinaryConditions | additionalLoad deriving DecidableEq, Repr
def agingReserve : AgingReserveCase → List (String × String)
  | .ordinaryConditions => [("interpretation", "baseline_function_may_be_adequate")]
  | .additionalLoad => [("interpretation", "reduced_reserve_may_limit_adaptation")]
theorem agingReserveOrdinaryConditions : agingReserve .ordinaryConditions = [("interpretation", "baseline_function_may_be_adequate")] := rfl
theorem agingReserveAdditionalLoad : agingReserve .additionalLoad = [("interpretation", "reduced_reserve_may_limit_adaptation")] := rfl

inductive AgingSkinSubstrateCase where | collagenElasticFibers | melanocyteRelatedPigment | subcutaneousTissue deriving DecidableEq, Repr
def agingSkinSubstrate : AgingSkinSubstrateCase → List (String × String)
  | .collagenElasticFibers => [("related_property", "skin_mechanical_support")]
  | .melanocyteRelatedPigment => [("related_property", "hair_color")]
  | .subcutaneousTissue => [("related_property", "skin_contour")]
theorem agingSkinSubstrateCollagenElasticFibers : agingSkinSubstrate .collagenElasticFibers = [("related_property", "skin_mechanical_support")] := rfl
theorem agingSkinSubstrateMelanocyteRelatedPigment : agingSkinSubstrate .melanocyteRelatedPigment = [("related_property", "hair_color")] := rfl
theorem agingSkinSubstrateSubcutaneousTissue : agingSkinSubstrate .subcutaneousTissue = [("related_property", "skin_contour")] := rfl

inductive AgingSensoryStructureCase where | lensElasticity | ossicularChain | cochlearHairCells deriving DecidableEq, Repr
def agingSensoryStructure : AgingSensoryStructureCase → List (String × String)
  | .lensElasticity => [("related_function", "visual_accommodation")]
  | .ossicularChain => [("related_function", "sound_conduction")]
  | .cochlearHairCells => [("related_function", "auditory_transduction")]
theorem agingSensoryStructureLensElasticity : agingSensoryStructure .lensElasticity = [("related_function", "visual_accommodation")] := rfl
theorem agingSensoryStructureOssicularChain : agingSensoryStructure .ossicularChain = [("related_function", "sound_conduction")] := rfl
theorem agingSensoryStructureCochlearHairCells : agingSensoryStructure .cochlearHairCells = [("related_function", "auditory_transduction")] := rfl

inductive AgingReproductivePatternCase where | ovarian | testicular deriving DecidableEq, Repr
def agingReproductivePattern : AgingReproductivePatternCase → List (String × String)
  | .ovarian => [("typical_pattern", "menopausal_transition_and_declining_function")]
  | .testicular => [("typical_pattern", "variable_gradual_decline")]
theorem agingReproductivePatternOvarian : agingReproductivePattern .ovarian = [("typical_pattern", "menopausal_transition_and_declining_function")] := rfl
theorem agingReproductivePatternTesticular : agingReproductivePattern .testicular = [("typical_pattern", "variable_gradual_decline")] := rfl

inductive AgingOrganTrendCase where | skin | specialSenses | reproductive | cardiovascular | neural | endocrine deriving DecidableEq, Repr
def agingOrganTrend : AgingOrganTrendCase → List (String × String)
  | .skin => [("typical_tendency", "altered_elasticity_and_repair")]
  | .specialSenses => [("typical_tendency", "reduced_sensory_function")]
  | .reproductive => [("typical_tendency", "altered_gonadal_function")]
  | .cardiovascular => [("typical_tendency", "reduced_reserve_and_arterial_elasticity")]
  | .neural => [("typical_tendency", "altered_neural_structure_and_function")]
  | .endocrine => [("typical_tendency", "altered_endocrine_regulation")]
theorem agingOrganTrendSkin : agingOrganTrend .skin = [("typical_tendency", "altered_elasticity_and_repair")] := rfl
theorem agingOrganTrendSpecialSenses : agingOrganTrend .specialSenses = [("typical_tendency", "reduced_sensory_function")] := rfl
theorem agingOrganTrendReproductive : agingOrganTrend .reproductive = [("typical_tendency", "altered_gonadal_function")] := rfl
theorem agingOrganTrendCardiovascular : agingOrganTrend .cardiovascular = [("typical_tendency", "reduced_reserve_and_arterial_elasticity")] := rfl
theorem agingOrganTrendNeural : agingOrganTrend .neural = [("typical_tendency", "altered_neural_structure_and_function")] := rfl
theorem agingOrganTrendEndocrine : agingOrganTrend .endocrine = [("typical_tendency", "altered_endocrine_regulation")] := rfl

inductive AgingTelomereCase where | telomere | telomerase | replicativeSenescence | hayflickLimit deriving DecidableEq, Repr
def agingTelomere : AgingTelomereCase → List (String × String)
  | .telomere => [("role", "chromosome_end_protection")]
  | .telomerase => [("role", "repeat_maintenance")]
  | .replicativeSenescence => [("role", "limited_proliferative_capacity")]
  | .hayflickLimit => [("role", "finite_population_doublings_in_model")]
theorem agingTelomereTelomere : agingTelomere .telomere = [("role", "chromosome_end_protection")] := rfl
theorem agingTelomereTelomerase : agingTelomere .telomerase = [("role", "repeat_maintenance")] := rfl
theorem agingTelomereReplicativeSenescence : agingTelomere .replicativeSenescence = [("role", "limited_proliferative_capacity")] := rfl
theorem agingTelomereHayflickLimit : agingTelomere .hayflickLimit = [("role", "finite_population_doublings_in_model")] := rfl

inductive AgingOxidativeCase where | excessOxidativeBurden | stressInducedSenescence | regulatedRedoxActivity deriving DecidableEq, Repr
def agingOxidative : AgingOxidativeCase → List (String × String)
  | .excessOxidativeBurden => [("interpretation", "macromolecular_damage_possible")]
  | .stressInducedSenescence => [("interpretation", "may_occur_without_telomere_shortening")]
  | .regulatedRedoxActivity => [("interpretation", "not_equivalent_to_oxidative_damage")]
theorem agingOxidativeExcessOxidativeBurden : agingOxidative .excessOxidativeBurden = [("interpretation", "macromolecular_damage_possible")] := rfl
theorem agingOxidativeStressInducedSenescence : agingOxidative .stressInducedSenescence = [("interpretation", "may_occur_without_telomere_shortening")] := rfl
theorem agingOxidativeRegulatedRedoxActivity : agingOxidative .regulatedRedoxActivity = [("interpretation", "not_equivalent_to_oxidative_damage")] := rfl

inductive AgingMechanismEvidenceCase where | replicative | stressInduced | wholeOrganism deriving DecidableEq, Repr
def agingMechanismEvidence : AgingMechanismEvidenceCase → List (String × String)
  | .replicative => [("interpretation", "telomere_related_proliferative_limit")]
  | .stressInduced => [("interpretation", "arrest_can_be_telomere_independent")]
  | .wholeOrganism => [("interpretation", "multiple_interacting_mechanisms")]
theorem agingMechanismEvidenceReplicative : agingMechanismEvidence .replicative = [("interpretation", "telomere_related_proliferative_limit")] := rfl
theorem agingMechanismEvidenceStressInduced : agingMechanismEvidence .stressInduced = [("interpretation", "arrest_can_be_telomere_independent")] := rfl
theorem agingMechanismEvidenceWholeOrganism : agingMechanismEvidence .wholeOrganism = [("interpretation", "multiple_interacting_mechanisms")] := rfl

inductive AgingResearchCase where | cellModel | animalModel | humanObservational | humanIntervention deriving DecidableEq, Repr
def agingResearch : AgingResearchCase → List (String × String)
  | .cellModel => [("scope", "cell_model_only")]
  | .animalModel => [("scope", "animal_model_not_direct_human_proof")]
  | .humanObservational => [("scope", "association_requires_causal_validation")]
  | .humanIntervention => [("scope", "limited_to_tested_population_and_outcome")]
theorem agingResearchCellModel : agingResearch .cellModel = [("scope", "cell_model_only")] := rfl
theorem agingResearchAnimalModel : agingResearch .animalModel = [("scope", "animal_model_not_direct_human_proof")] := rfl
theorem agingResearchHumanObservational : agingResearch .humanObservational = [("scope", "association_requires_causal_validation")] := rfl
theorem agingResearchHumanIntervention : agingResearch .humanIntervention = [("scope", "limited_to_tested_population_and_outcome")] := rfl

-- Exact arithmetic under explicitly idealized assumptions.
def percentileSpan (lo hi : Int) : Int := hi-lo
theorem spanExample : percentileSpan 300 9700=9400 := rfl
theorem spanNonnegative (lo hi : Int) (h : lo ≤ hi) : 0 ≤ percentileSpan lo hi := by
  unfold percentileSpan
  omega
theorem spanBound (lo hi : Int) (h : 0 ≤ lo) (h2 : hi ≤ 10000) : percentileSpan lo hi ≤ 10000 := by
  unfold percentileSpan
  omega
theorem spanAdditive (a b c : Int) : percentileSpan a b + percentileSpan b c = percentileSpan a c := by
  unfold percentileSpan
  omega

def repeatBases (n : Int) : Int := 6*n
theorem repeatZero : repeatBases 0=0 := rfl
theorem repeatUnit : repeatBases 1=6 := rfl
theorem repeatAdditive (a b : Int) : repeatBases (a+b)=repeatBases a + repeatBases b := by
  unfold repeatBases
  omega
theorem repeatNonnegative (n : Int) (h : 0 ≤ n) : 0 ≤ repeatBases n := by
  unfold repeatBases
  omega

def fieldValue (key : String) (fields : List (String × String)) : Option String :=
  (fields.find? (fun p => p.1 == key)).map Prod.snd
theorem growthDefinitionDistinct : growthDefinition .growth ≠ growthDefinition .development := by decide
theorem fusedPlateDistinct : growthEpiphysealState .openPlate ≠ growthEpiphysealState .fused := by decide
theorem sameMotorClass : growthMotorKind .posturalControl = growthMotorKind .locomotion := rfl
theorem endocrinePhaseDistinct : growthEndocrinePhase .prenatal ≠ growthEndocrinePhase .postnatal := by decide
theorem markerNotSufficient :
  fieldValue "interpretation" (agingSenescenceFeature .saBetaGal) = some "supportive_marker_not_sufficient" := rfl
theorem researchContextsDistinct : agingResearch .animalModel ≠ agingResearch .humanIntervention := by decide
end Lifespan
