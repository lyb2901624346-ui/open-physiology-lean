use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum GrowthDefinitionCase {
    #[serde(rename = "growth")]
    Growth,
    #[serde(rename = "development")]
    Development,
}

impl GrowthDefinitionCase {
    fn argument(self) -> String {
        match self {
            Self::Growth => "growth",
            Self::Development => "development",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthTrajectoryCase {
    #[serde(rename = "early_life")]
    EarlyLife,
    #[serde(rename = "intervening_childhood")]
    InterveningChildhood,
    #[serde(rename = "puberty")]
    Puberty,
    #[serde(rename = "post_fusion")]
    PostFusion,
}

impl GrowthTrajectoryCase {
    fn argument(self) -> String {
        match self {
            Self::EarlyLife => "early_life",
            Self::InterveningChildhood => "intervening_childhood",
            Self::Puberty => "puberty",
            Self::PostFusion => "post_fusion",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthEpiphysealStateCase {
    #[serde(rename = "open")]
    Open,
    #[serde(rename = "fused")]
    Fused,
}

impl GrowthEpiphysealStateCase {
    fn argument(self) -> String {
        match self {
            Self::Open => "open",
            Self::Fused => "fused",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthSystemPatternCase {
    #[serde(rename = "neural")]
    Neural,
    #[serde(rename = "lymphoid")]
    Lymphoid,
    #[serde(rename = "reproductive")]
    Reproductive,
    #[serde(rename = "general")]
    General,
}

impl GrowthSystemPatternCase {
    fn argument(self) -> String {
        match self {
            Self::Neural => "neural",
            Self::Lymphoid => "lymphoid",
            Self::Reproductive => "reproductive",
            Self::General => "general",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthCatchupCase {
    #[serde(rename = "constraint_persists")]
    ConstraintPersists,
    #[serde(rename = "prior_constraint_resolved")]
    PriorConstraintResolved,
    #[serde(rename = "no_prior_constraint")]
    NoPriorConstraint,
}

impl GrowthCatchupCase {
    fn argument(self) -> String {
        match self {
            Self::ConstraintPersists => "constraint_persists",
            Self::PriorConstraintResolved => "prior_constraint_resolved",
            Self::NoPriorConstraint => "no_prior_constraint",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthMotorKindCase {
    #[serde(rename = "postural_control")]
    PosturalControl,
    #[serde(rename = "locomotion")]
    Locomotion,
    #[serde(rename = "small_grasp_operation")]
    SmallGraspOperation,
}

impl GrowthMotorKindCase {
    fn argument(self) -> String {
        match self {
            Self::PosturalControl => "postural_control",
            Self::Locomotion => "locomotion",
            Self::SmallGraspOperation => "small_grasp_operation",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthMotorSequenceCase {
    #[serde(rename = "cephalocaudal")]
    Cephalocaudal,
    #[serde(rename = "proximodistal")]
    Proximodistal,
    #[serde(rename = "gross_to_fine")]
    GrossToFine,
    #[serde(rename = "opposite_action_example")]
    OppositeActionExample,
}

impl GrowthMotorSequenceCase {
    fn argument(self) -> String {
        match self {
            Self::Cephalocaudal => "cephalocaudal",
            Self::Proximodistal => "proximodistal",
            Self::GrossToFine => "gross_to_fine",
            Self::OppositeActionExample => "opposite_action_example",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthLanguageStageCase {
    #[serde(rename = "nonmeaningful_babbling")]
    NonmeaningfulBabbling,
    #[serde(rename = "meaningful_words")]
    MeaningfulWords,
    #[serde(rename = "expanding_expression")]
    ExpandingExpression,
}

impl GrowthLanguageStageCase {
    fn argument(self) -> String {
        match self {
            Self::NonmeaningfulBabbling => "nonmeaningful_babbling",
            Self::MeaningfulWords => "meaningful_words",
            Self::ExpandingExpression => "expanding_expression",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthEndocrinePhaseCase {
    #[serde(rename = "prenatal")]
    Prenatal,
    #[serde(rename = "postnatal")]
    Postnatal,
    #[serde(rename = "puberty")]
    Puberty,
}

impl GrowthEndocrinePhaseCase {
    fn argument(self) -> String {
        match self {
            Self::Prenatal => "prenatal",
            Self::Postnatal => "postnatal",
            Self::Puberty => "puberty",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthHormoneRoleCase {
    #[serde(rename = "gh_igf")]
    GhIgf,
    #[serde(rename = "thyroid_hormone")]
    ThyroidHormone,
    #[serde(rename = "sex_steroids")]
    SexSteroids,
    #[serde(rename = "insulin")]
    Insulin,
    #[serde(rename = "glucocorticoid_excess")]
    GlucocorticoidExcess,
}

impl GrowthHormoneRoleCase {
    fn argument(self) -> String {
        match self {
            Self::GhIgf => "gh_igf",
            Self::ThyroidHormone => "thyroid_hormone",
            Self::SexSteroids => "sex_steroids",
            Self::Insulin => "insulin",
            Self::GlucocorticoidExcess => "glucocorticoid_excess",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthThGhCooperationCase {
    #[serde(rename = "pituitary")]
    Pituitary,
    #[serde(rename = "growth_response")]
    GrowthResponse,
    #[serde(rename = "igf_response")]
    IgfResponse,
    #[serde(rename = "early_brain")]
    EarlyBrain,
}

impl GrowthThGhCooperationCase {
    fn argument(self) -> String {
        match self {
            Self::Pituitary => "pituitary",
            Self::GrowthResponse => "growth_response",
            Self::IgfResponse => "igf_response",
            Self::EarlyBrain => "early_brain",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthSexSteroidEffectCase {
    #[serde(rename = "pubertal_growth")]
    PubertalGrowth,
    #[serde(rename = "estrogen_signaling")]
    EstrogenSignaling,
    #[serde(rename = "aromatase")]
    Aromatase,
}

impl GrowthSexSteroidEffectCase {
    fn argument(self) -> String {
        match self {
            Self::PubertalGrowth => "pubertal_growth",
            Self::EstrogenSignaling => "estrogen_signaling",
            Self::Aromatase => "aromatase",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthGcTargetCase {
    #[serde(rename = "pituitary_gh")]
    PituitaryGh,
    #[serde(rename = "hepatic_igf1")]
    HepaticIgf1,
    #[serde(rename = "growth_plate")]
    GrowthPlate,
}

impl GrowthGcTargetCase {
    fn argument(self) -> String {
        match self {
            Self::PituitaryGh => "pituitary_gh",
            Self::HepaticIgf1 => "hepatic_igf1",
            Self::GrowthPlate => "growth_plate",
        }.into()
    }
}

#[derive(Deserialize)]
enum GrowthFactorTypeCase {
    #[serde(rename = "inherited_variation")]
    InheritedVariation,
    #[serde(rename = "gh_signal")]
    GhSignal,
    #[serde(rename = "nutrient_availability")]
    NutrientAvailability,
    #[serde(rename = "environmental_contaminant")]
    EnvironmentalContaminant,
    #[serde(rename = "social_support")]
    SocialSupport,
}

impl GrowthFactorTypeCase {
    fn argument(self) -> String {
        match self {
            Self::InheritedVariation => "inherited_variation",
            Self::GhSignal => "gh_signal",
            Self::NutrientAvailability => "nutrient_availability",
            Self::EnvironmentalContaminant => "environmental_contaminant",
            Self::SocialSupport => "social_support",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingLevelCase {
    #[serde(rename = "cell")]
    Cell,
    #[serde(rename = "organ_system")]
    OrganSystem,
    #[serde(rename = "organism")]
    Organism,
}

impl AgingLevelCase {
    fn argument(self) -> String {
        match self {
            Self::Cell => "cell",
            Self::OrganSystem => "organ_system",
            Self::Organism => "organism",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingHallmarkCase {
    #[serde(rename = "genomic_instability")]
    GenomicInstability,
    #[serde(rename = "telomere_attrition")]
    TelomereAttrition,
    #[serde(rename = "epigenetic_alteration")]
    EpigeneticAlteration,
    #[serde(rename = "loss_of_proteostasis")]
    LossOfProteostasis,
    #[serde(rename = "disabled_macroautophagy")]
    DisabledMacroautophagy,
    #[serde(rename = "deregulated_nutrient_sensing")]
    DeregulatedNutrientSensing,
    #[serde(rename = "mitochondrial_dysfunction")]
    MitochondrialDysfunction,
    #[serde(rename = "cellular_senescence")]
    CellularSenescence,
    #[serde(rename = "stem_cell_exhaustion")]
    StemCellExhaustion,
    #[serde(rename = "altered_intercellular_communication")]
    AlteredIntercellularCommunication,
    #[serde(rename = "chronic_inflammation")]
    ChronicInflammation,
    #[serde(rename = "dysbiosis")]
    Dysbiosis,
}

impl AgingHallmarkCase {
    fn argument(self) -> String {
        match self {
            Self::GenomicInstability => "genomic_instability",
            Self::TelomereAttrition => "telomere_attrition",
            Self::EpigeneticAlteration => "epigenetic_alteration",
            Self::LossOfProteostasis => "loss_of_proteostasis",
            Self::DisabledMacroautophagy => "disabled_macroautophagy",
            Self::DeregulatedNutrientSensing => "deregulated_nutrient_sensing",
            Self::MitochondrialDysfunction => "mitochondrial_dysfunction",
            Self::CellularSenescence => "cellular_senescence",
            Self::StemCellExhaustion => "stem_cell_exhaustion",
            Self::AlteredIntercellularCommunication => "altered_intercellular_communication",
            Self::ChronicInflammation => "chronic_inflammation",
            Self::Dysbiosis => "dysbiosis",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingHallmarkEvidenceCase {
    #[serde(rename = "age_association")]
    AgeAssociation,
    #[serde(rename = "experimental_induction")]
    ExperimentalInduction,
    #[serde(rename = "experimental_moderation")]
    ExperimentalModeration,
}

impl AgingHallmarkEvidenceCase {
    fn argument(self) -> String {
        match self {
            Self::AgeAssociation => "age_association",
            Self::ExperimentalInduction => "experimental_induction",
            Self::ExperimentalModeration => "experimental_moderation",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingSenescenceFeatureCase {
    #[serde(rename = "persistent_arrest")]
    PersistentArrest,
    #[serde(rename = "enlarged_flattened_shape")]
    EnlargedFlattenedShape,
    #[serde(rename = "sa_beta_gal")]
    SaBetaGal,
    #[serde(rename = "secretory_change")]
    SecretoryChange,
}

impl AgingSenescenceFeatureCase {
    fn argument(self) -> String {
        match self {
            Self::PersistentArrest => "persistent_arrest",
            Self::EnlargedFlattenedShape => "enlarged_flattened_shape",
            Self::SaBetaGal => "sa_beta_gal",
            Self::SecretoryChange => "secretory_change",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingSaspCase {
    #[serde(rename = "transient_clearance_or_repair")]
    TransientClearanceOrRepair,
    #[serde(rename = "persistent_secretory_activity")]
    PersistentSecretoryActivity,
}

impl AgingSaspCase {
    fn argument(self) -> String {
        match self {
            Self::TransientClearanceOrRepair => "transient_clearance_or_repair",
            Self::PersistentSecretoryActivity => "persistent_secretory_activity",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingReserveCase {
    #[serde(rename = "ordinary_conditions")]
    OrdinaryConditions,
    #[serde(rename = "additional_load")]
    AdditionalLoad,
}

impl AgingReserveCase {
    fn argument(self) -> String {
        match self {
            Self::OrdinaryConditions => "ordinary_conditions",
            Self::AdditionalLoad => "additional_load",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingSkinSubstrateCase {
    #[serde(rename = "collagen_elastic_fibers")]
    CollagenElasticFibers,
    #[serde(rename = "melanocyte_related_pigment")]
    MelanocyteRelatedPigment,
    #[serde(rename = "subcutaneous_tissue")]
    SubcutaneousTissue,
}

impl AgingSkinSubstrateCase {
    fn argument(self) -> String {
        match self {
            Self::CollagenElasticFibers => "collagen_elastic_fibers",
            Self::MelanocyteRelatedPigment => "melanocyte_related_pigment",
            Self::SubcutaneousTissue => "subcutaneous_tissue",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingSensoryStructureCase {
    #[serde(rename = "lens_elasticity")]
    LensElasticity,
    #[serde(rename = "ossicular_chain")]
    OssicularChain,
    #[serde(rename = "cochlear_hair_cells")]
    CochlearHairCells,
}

impl AgingSensoryStructureCase {
    fn argument(self) -> String {
        match self {
            Self::LensElasticity => "lens_elasticity",
            Self::OssicularChain => "ossicular_chain",
            Self::CochlearHairCells => "cochlear_hair_cells",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingReproductivePatternCase {
    #[serde(rename = "ovarian")]
    Ovarian,
    #[serde(rename = "testicular")]
    Testicular,
}

impl AgingReproductivePatternCase {
    fn argument(self) -> String {
        match self {
            Self::Ovarian => "ovarian",
            Self::Testicular => "testicular",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingOrganTrendCase {
    #[serde(rename = "skin")]
    Skin,
    #[serde(rename = "special_senses")]
    SpecialSenses,
    #[serde(rename = "reproductive")]
    Reproductive,
    #[serde(rename = "cardiovascular")]
    Cardiovascular,
    #[serde(rename = "neural")]
    Neural,
    #[serde(rename = "endocrine")]
    Endocrine,
}

impl AgingOrganTrendCase {
    fn argument(self) -> String {
        match self {
            Self::Skin => "skin",
            Self::SpecialSenses => "special_senses",
            Self::Reproductive => "reproductive",
            Self::Cardiovascular => "cardiovascular",
            Self::Neural => "neural",
            Self::Endocrine => "endocrine",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingTelomereCase {
    #[serde(rename = "telomere")]
    Telomere,
    #[serde(rename = "telomerase")]
    Telomerase,
    #[serde(rename = "replicative_senescence")]
    ReplicativeSenescence,
    #[serde(rename = "hayflick_limit")]
    HayflickLimit,
}

impl AgingTelomereCase {
    fn argument(self) -> String {
        match self {
            Self::Telomere => "telomere",
            Self::Telomerase => "telomerase",
            Self::ReplicativeSenescence => "replicative_senescence",
            Self::HayflickLimit => "hayflick_limit",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingOxidativeCase {
    #[serde(rename = "excess_oxidative_burden")]
    ExcessOxidativeBurden,
    #[serde(rename = "stress_induced_senescence")]
    StressInducedSenescence,
    #[serde(rename = "regulated_redox_activity")]
    RegulatedRedoxActivity,
}

impl AgingOxidativeCase {
    fn argument(self) -> String {
        match self {
            Self::ExcessOxidativeBurden => "excess_oxidative_burden",
            Self::StressInducedSenescence => "stress_induced_senescence",
            Self::RegulatedRedoxActivity => "regulated_redox_activity",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingMechanismEvidenceCase {
    #[serde(rename = "replicative")]
    Replicative,
    #[serde(rename = "stress_induced")]
    StressInduced,
    #[serde(rename = "whole_organism")]
    WholeOrganism,
}

impl AgingMechanismEvidenceCase {
    fn argument(self) -> String {
        match self {
            Self::Replicative => "replicative",
            Self::StressInduced => "stress_induced",
            Self::WholeOrganism => "whole_organism",
        }.into()
    }
}

#[derive(Deserialize)]
enum AgingResearchCase {
    #[serde(rename = "cell_model")]
    CellModel,
    #[serde(rename = "animal_model")]
    AnimalModel,
    #[serde(rename = "human_observational")]
    HumanObservational,
    #[serde(rename = "human_intervention")]
    HumanIntervention,
}

impl AgingResearchCase {
    fn argument(self) -> String {
        match self {
            Self::CellModel => "cell_model",
            Self::AnimalModel => "animal_model",
            Self::HumanObservational => "human_observational",
            Self::HumanIntervention => "human_intervention",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthDefinitionInput {
    concept: Option<GrowthDefinitionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthTrajectoryInput {
    phase: Option<GrowthTrajectoryCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthEpiphysealStateInput {
    state: Option<GrowthEpiphysealStateCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthSystemPatternInput {
    system: Option<GrowthSystemPatternCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthCatchupInput {
    context: Option<GrowthCatchupCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthMotorKindInput {
    movement: Option<GrowthMotorKindCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthMotorSequenceInput {
    pattern: Option<GrowthMotorSequenceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthLanguageStageInput {
    example: Option<GrowthLanguageStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthEndocrinePhaseInput {
    phase: Option<GrowthEndocrinePhaseCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthHormoneRoleInput {
    hormone: Option<GrowthHormoneRoleCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthThGhCooperationInput {
    target: Option<GrowthThGhCooperationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthSexSteroidEffectInput {
    context: Option<GrowthSexSteroidEffectCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthGcTargetInput {
    target: Option<GrowthGcTargetCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthFactorTypeInput {
    example: Option<GrowthFactorTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingLevelInput {
    level: Option<AgingLevelCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingHallmarkInput {
    hallmark: Option<AgingHallmarkCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingHallmarkEvidenceInput {
    evidence: Option<AgingHallmarkEvidenceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingSenescenceFeatureInput {
    feature: Option<AgingSenescenceFeatureCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingSaspInput {
    context: Option<AgingSaspCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingReserveInput {
    context: Option<AgingReserveCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingSkinSubstrateInput {
    structure: Option<AgingSkinSubstrateCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingSensoryStructureInput {
    structure: Option<AgingSensoryStructureCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingReproductivePatternInput {
    system: Option<AgingReproductivePatternCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingOrganTrendInput {
    system: Option<AgingOrganTrendCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingTelomereInput {
    concept: Option<AgingTelomereCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingOxidativeInput {
    context: Option<AgingOxidativeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingMechanismEvidenceInput {
    mechanism: Option<AgingMechanismEvidenceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingResearchInput {
    evidence: Option<AgingResearchCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GrowthPercentileSpanInput {
    ideal_continuous_percentile_scale: Option<bool>,
    lower_percentile_bp: Option<i64>,
    upper_percentile_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AgingTelomereRepeatCountInput {
    ideal_complete_ttaggg_repeats: Option<bool>,
    complete_repeat_units: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "lifespan.growth.definition" => {
            let v: GrowthDefinitionInput = serde_json::from_str(input)?;
            vec![v.concept.map(GrowthDefinitionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.trajectory" => {
            let v: GrowthTrajectoryInput = serde_json::from_str(input)?;
            vec![v.phase.map(GrowthTrajectoryCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.epiphyseal_state" => {
            let v: GrowthEpiphysealStateInput = serde_json::from_str(input)?;
            vec![v.state.map(GrowthEpiphysealStateCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.system_pattern" => {
            let v: GrowthSystemPatternInput = serde_json::from_str(input)?;
            vec![v.system.map(GrowthSystemPatternCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.catchup" => {
            let v: GrowthCatchupInput = serde_json::from_str(input)?;
            vec![v.context.map(GrowthCatchupCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.motor_kind" => {
            let v: GrowthMotorKindInput = serde_json::from_str(input)?;
            vec![v.movement.map(GrowthMotorKindCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.motor_sequence" => {
            let v: GrowthMotorSequenceInput = serde_json::from_str(input)?;
            vec![v.pattern.map(GrowthMotorSequenceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.language_stage" => {
            let v: GrowthLanguageStageInput = serde_json::from_str(input)?;
            vec![v.example.map(GrowthLanguageStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.endocrine_phase" => {
            let v: GrowthEndocrinePhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(GrowthEndocrinePhaseCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.hormone_role" => {
            let v: GrowthHormoneRoleInput = serde_json::from_str(input)?;
            vec![v.hormone.map(GrowthHormoneRoleCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.th_gh_cooperation" => {
            let v: GrowthThGhCooperationInput = serde_json::from_str(input)?;
            vec![v.target.map(GrowthThGhCooperationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.sex_steroid_effect" => {
            let v: GrowthSexSteroidEffectInput = serde_json::from_str(input)?;
            vec![v.context.map(GrowthSexSteroidEffectCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.gc_target" => {
            let v: GrowthGcTargetInput = serde_json::from_str(input)?;
            vec![v.target.map(GrowthGcTargetCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.factor_type" => {
            let v: GrowthFactorTypeInput = serde_json::from_str(input)?;
            vec![v.example.map(GrowthFactorTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.level" => {
            let v: AgingLevelInput = serde_json::from_str(input)?;
            vec![v.level.map(AgingLevelCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.hallmark" => {
            let v: AgingHallmarkInput = serde_json::from_str(input)?;
            vec![v.hallmark.map(AgingHallmarkCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.hallmark_evidence" => {
            let v: AgingHallmarkEvidenceInput = serde_json::from_str(input)?;
            vec![v.evidence.map(AgingHallmarkEvidenceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.senescence_feature" => {
            let v: AgingSenescenceFeatureInput = serde_json::from_str(input)?;
            vec![v.feature.map(AgingSenescenceFeatureCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.sasp" => {
            let v: AgingSaspInput = serde_json::from_str(input)?;
            vec![v.context.map(AgingSaspCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.reserve" => {
            let v: AgingReserveInput = serde_json::from_str(input)?;
            vec![v.context.map(AgingReserveCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.skin_substrate" => {
            let v: AgingSkinSubstrateInput = serde_json::from_str(input)?;
            vec![v.structure.map(AgingSkinSubstrateCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.sensory_structure" => {
            let v: AgingSensoryStructureInput = serde_json::from_str(input)?;
            vec![v.structure.map(AgingSensoryStructureCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.reproductive_pattern" => {
            let v: AgingReproductivePatternInput = serde_json::from_str(input)?;
            vec![v.system.map(AgingReproductivePatternCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.organ_trend" => {
            let v: AgingOrganTrendInput = serde_json::from_str(input)?;
            vec![v.system.map(AgingOrganTrendCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.telomere" => {
            let v: AgingTelomereInput = serde_json::from_str(input)?;
            vec![v.concept.map(AgingTelomereCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.oxidative" => {
            let v: AgingOxidativeInput = serde_json::from_str(input)?;
            vec![v.context.map(AgingOxidativeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.mechanism_evidence" => {
            let v: AgingMechanismEvidenceInput = serde_json::from_str(input)?;
            vec![v.mechanism.map(AgingMechanismEvidenceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.aging.research" => {
            let v: AgingResearchInput = serde_json::from_str(input)?;
            vec![v.evidence.map(AgingResearchCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "lifespan.growth.percentile_span" => {
            let v: GrowthPercentileSpanInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_continuous_percentile_scale),
                 arg(v.lower_percentile_bp),
                 arg(v.upper_percentile_bp)]
        }
        "lifespan.aging.telomere.repeat_count" => {
            let v: AgingTelomereRepeatCountInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_complete_ttaggg_repeats),
                 arg(v.complete_repeat_units)]
        }
        _ => return Err("unknown lifespan rule".into()),
    };
    Ok(args)
}
