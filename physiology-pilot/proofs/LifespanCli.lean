import Lifespan
import CellCli
import RespirationCli
namespace LifespanCli
open Lifespan
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def runLifespanRule : List String → Except String String
 | ["lifespan.growth.definition",x] => do
   match ← choose x ([("growth", .growth), ("development", .development)] : List (String × GrowthDefinitionCase)) with
   | some v => return ok ((growthDefinition v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.trajectory",x] => do
   match ← choose x ([("early_life", .earlyLife), ("intervening_childhood", .interveningChildhood), ("puberty", .puberty), ("post_fusion", .postFusion)] : List (String × GrowthTrajectoryCase)) with
   | some v => return ok ((growthTrajectory v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.epiphyseal_state",x] => do
   match ← choose x ([("open", .openPlate), ("fused", .fused)] : List (String × GrowthEpiphysealStateCase)) with
   | some v => return ok ((growthEpiphysealState v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.system_pattern",x] => do
   match ← choose x ([("neural", .neural), ("lymphoid", .lymphoid), ("reproductive", .reproductive), ("general", .general)] : List (String × GrowthSystemPatternCase)) with
   | some v => return ok ((growthSystemPattern v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.catchup",x] => do
   match ← choose x ([("constraint_persists", .constraintPersists), ("prior_constraint_resolved", .priorConstraintResolved), ("no_prior_constraint", .noPriorConstraint)] : List (String × GrowthCatchupCase)) with
   | some v => return ok ((growthCatchup v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.motor_kind",x] => do
   match ← choose x ([("postural_control", .posturalControl), ("locomotion", .locomotion), ("small_grasp_operation", .smallGraspOperation)] : List (String × GrowthMotorKindCase)) with
   | some v => return ok ((growthMotorKind v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.motor_sequence",x] => do
   match ← choose x ([("cephalocaudal", .cephalocaudal), ("proximodistal", .proximodistal), ("gross_to_fine", .grossToFine), ("opposite_action_example", .oppositeActionExample)] : List (String × GrowthMotorSequenceCase)) with
   | some v => return ok ((growthMotorSequence v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.language_stage",x] => do
   match ← choose x ([("nonmeaningful_babbling", .nonmeaningfulBabbling), ("meaningful_words", .meaningfulWords), ("expanding_expression", .expandingExpression)] : List (String × GrowthLanguageStageCase)) with
   | some v => return ok ((growthLanguageStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.endocrine_phase",x] => do
   match ← choose x ([("prenatal", .prenatal), ("postnatal", .postnatal), ("puberty", .puberty)] : List (String × GrowthEndocrinePhaseCase)) with
   | some v => return ok ((growthEndocrinePhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.hormone_role",x] => do
   match ← choose x ([("gh_igf", .ghIgf), ("thyroid_hormone", .thyroidHormone), ("sex_steroids", .sexSteroids), ("insulin", .insulin), ("glucocorticoid_excess", .glucocorticoidExcess)] : List (String × GrowthHormoneRoleCase)) with
   | some v => return ok ((growthHormoneRole v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.th_gh_cooperation",x] => do
   match ← choose x ([("pituitary", .pituitary), ("growth_response", .growthResponse), ("igf_response", .igfResponse), ("early_brain", .earlyBrain)] : List (String × GrowthThGhCooperationCase)) with
   | some v => return ok ((growthThGhCooperation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.sex_steroid_effect",x] => do
   match ← choose x ([("pubertal_growth", .pubertalGrowth), ("estrogen_signaling", .estrogenSignaling), ("aromatase", .aromatase)] : List (String × GrowthSexSteroidEffectCase)) with
   | some v => return ok ((growthSexSteroidEffect v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.gc_target",x] => do
   match ← choose x ([("pituitary_gh", .pituitaryGh), ("hepatic_igf1", .hepaticIgf1), ("growth_plate", .growthPlate)] : List (String × GrowthGcTargetCase)) with
   | some v => return ok ((growthGcTarget v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.factor_type",x] => do
   match ← choose x ([("inherited_variation", .inheritedVariation), ("gh_signal", .ghSignal), ("nutrient_availability", .nutrientAvailability), ("environmental_contaminant", .environmentalContaminant), ("social_support", .socialSupport)] : List (String × GrowthFactorTypeCase)) with
   | some v => return ok ((growthFactorType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.level",x] => do
   match ← choose x ([("cell", .cell), ("organ_system", .organSystem), ("organism", .organism)] : List (String × AgingLevelCase)) with
   | some v => return ok ((agingLevel v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.hallmark",x] => do
   match ← choose x ([("genomic_instability", .genomicInstability), ("telomere_attrition", .telomereAttrition), ("epigenetic_alteration", .epigeneticAlteration), ("loss_of_proteostasis", .lossOfProteostasis), ("disabled_macroautophagy", .disabledMacroautophagy), ("deregulated_nutrient_sensing", .deregulatedNutrientSensing), ("mitochondrial_dysfunction", .mitochondrialDysfunction), ("cellular_senescence", .cellularSenescence), ("stem_cell_exhaustion", .stemCellExhaustion), ("altered_intercellular_communication", .alteredIntercellularCommunication), ("chronic_inflammation", .chronicInflammation), ("dysbiosis", .dysbiosis)] : List (String × AgingHallmarkCase)) with
   | some v => return ok ((agingHallmark v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.hallmark_evidence",x] => do
   match ← choose x ([("age_association", .ageAssociation), ("experimental_induction", .experimentalInduction), ("experimental_moderation", .experimentalModeration)] : List (String × AgingHallmarkEvidenceCase)) with
   | some v => return ok ((agingHallmarkEvidence v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.senescence_feature",x] => do
   match ← choose x ([("persistent_arrest", .persistentArrest), ("enlarged_flattened_shape", .enlargedFlattenedShape), ("sa_beta_gal", .saBetaGal), ("secretory_change", .secretoryChange)] : List (String × AgingSenescenceFeatureCase)) with
   | some v => return ok ((agingSenescenceFeature v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.sasp",x] => do
   match ← choose x ([("transient_clearance_or_repair", .transientClearanceOrRepair), ("persistent_secretory_activity", .persistentSecretoryActivity)] : List (String × AgingSaspCase)) with
   | some v => return ok ((agingSasp v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.reserve",x] => do
   match ← choose x ([("ordinary_conditions", .ordinaryConditions), ("additional_load", .additionalLoad)] : List (String × AgingReserveCase)) with
   | some v => return ok ((agingReserve v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.skin_substrate",x] => do
   match ← choose x ([("collagen_elastic_fibers", .collagenElasticFibers), ("melanocyte_related_pigment", .melanocyteRelatedPigment), ("subcutaneous_tissue", .subcutaneousTissue)] : List (String × AgingSkinSubstrateCase)) with
   | some v => return ok ((agingSkinSubstrate v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.sensory_structure",x] => do
   match ← choose x ([("lens_elasticity", .lensElasticity), ("ossicular_chain", .ossicularChain), ("cochlear_hair_cells", .cochlearHairCells)] : List (String × AgingSensoryStructureCase)) with
   | some v => return ok ((agingSensoryStructure v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.reproductive_pattern",x] => do
   match ← choose x ([("ovarian", .ovarian), ("testicular", .testicular)] : List (String × AgingReproductivePatternCase)) with
   | some v => return ok ((agingReproductivePattern v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.organ_trend",x] => do
   match ← choose x ([("skin", .skin), ("special_senses", .specialSenses), ("reproductive", .reproductive), ("cardiovascular", .cardiovascular), ("neural", .neural), ("endocrine", .endocrine)] : List (String × AgingOrganTrendCase)) with
   | some v => return ok ((agingOrganTrend v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.telomere",x] => do
   match ← choose x ([("telomere", .telomere), ("telomerase", .telomerase), ("replicative_senescence", .replicativeSenescence), ("hayflick_limit", .hayflickLimit)] : List (String × AgingTelomereCase)) with
   | some v => return ok ((agingTelomere v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.oxidative",x] => do
   match ← choose x ([("excess_oxidative_burden", .excessOxidativeBurden), ("stress_induced_senescence", .stressInducedSenescence), ("regulated_redox_activity", .regulatedRedoxActivity)] : List (String × AgingOxidativeCase)) with
   | some v => return ok ((agingOxidative v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.mechanism_evidence",x] => do
   match ← choose x ([("replicative", .replicative), ("stress_induced", .stressInduced), ("whole_organism", .wholeOrganism)] : List (String × AgingMechanismEvidenceCase)) with
   | some v => return ok ((agingMechanismEvidence v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.aging.research",x] => do
   match ← choose x ([("cell_model", .cellModel), ("animal_model", .animalModel), ("human_observational", .humanObservational), ("human_intervention", .humanIntervention)] : List (String × AgingResearchCase)) with
   | some v => return ok ((agingResearch v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["lifespan.growth.percentile_span",guard,lower_percentile_bp,upper_percentile_bp] => do
   match ← parseBoolInput guard, ← parseIntInput lower_percentile_bp, ← parseIntInput upper_percentile_bp with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 || b>10000 || a>b then return statusJson "invalid_input"
     else return ok [("span_basis_points",toString (percentileSpan a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["lifespan.aging.telomere.repeat_count",guard,complete_repeat_units] => do
   match ← parseBoolInput guard, ← parseIntInput complete_repeat_units with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else return ok [("length_base_pairs",toString (repeatBases a))]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown lifespan rule or wrong argument count"
end LifespanCli
