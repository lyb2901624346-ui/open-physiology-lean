use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum MaleTestisCellsCase {
    #[serde(rename = "germ")]
    Germ,
    #[serde(rename = "sertoli")]
    Sertoli,
    #[serde(rename = "leydig")]
    Leydig,
}
impl MaleTestisCellsCase {
    fn argument(self) -> String {
        match self {
            Self::Germ => "germ",
            Self::Sertoli => "sertoli",
            Self::Leydig => "leydig",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleSpermatogenesisStageCase {
    #[serde(rename = "differentiating_spermatogonium")]
    DifferentiatingSpermatogonium,
    #[serde(rename = "primary_spermatocyte")]
    PrimarySpermatocyte,
    #[serde(rename = "secondary_spermatocyte")]
    SecondarySpermatocyte,
    #[serde(rename = "spermatid")]
    Spermatid,
}
impl MaleSpermatogenesisStageCase {
    fn argument(self) -> String {
        match self {
            Self::DifferentiatingSpermatogonium => "differentiating_spermatogonium",
            Self::PrimarySpermatocyte => "primary_spermatocyte",
            Self::SecondarySpermatocyte => "secondary_spermatocyte",
            Self::Spermatid => "spermatid",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleMeiosisStateCase {
    #[serde(rename = "spermatogonium_g1")]
    SpermatogoniumG1,
    #[serde(rename = "primary_spermatocyte_post_s")]
    PrimarySpermatocytePostS,
    #[serde(rename = "secondary_spermatocyte")]
    SecondarySpermatocyte,
    #[serde(rename = "spermatid")]
    Spermatid,
    #[serde(rename = "spermatozoon")]
    Spermatozoon,
}
impl MaleMeiosisStateCase {
    fn argument(self) -> String {
        match self {
            Self::SpermatogoniumG1 => "spermatogonium_g1",
            Self::PrimarySpermatocytePostS => "primary_spermatocyte_post_s",
            Self::SecondarySpermatocyte => "secondary_spermatocyte",
            Self::Spermatid => "spermatid",
            Self::Spermatozoon => "spermatozoon",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleSertoliFunctionCase {
    #[serde(rename = "barrier")]
    Barrier,
    #[serde(rename = "androgen_environment")]
    AndrogenEnvironment,
    #[serde(rename = "feedback")]
    Feedback,
    #[serde(rename = "structural_support")]
    StructuralSupport,
    #[serde(rename = "clearance")]
    Clearance,
}
impl MaleSertoliFunctionCase {
    fn argument(self) -> String {
        match self {
            Self::Barrier => "barrier",
            Self::AndrogenEnvironment => "androgen_environment",
            Self::Feedback => "feedback",
            Self::StructuralSupport => "structural_support",
            Self::Clearance => "clearance",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleSpermMaturationCase {
    #[serde(rename = "testis")]
    Testis,
    #[serde(rename = "epididymis")]
    Epididymis,
    #[serde(rename = "capacitation")]
    Capacitation,
}
impl MaleSpermMaturationCase {
    fn argument(self) -> String {
        match self {
            Self::Testis => "testis",
            Self::Epididymis => "epididymis",
            Self::Capacitation => "capacitation",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleAndrogenConversionCase {
    #[serde(rename = "five_alpha_reductase")]
    FiveAlphaReductase,
    #[serde(rename = "aromatase")]
    Aromatase,
}
impl MaleAndrogenConversionCase {
    fn argument(self) -> String {
        match self {
            Self::FiveAlphaReductase => "five_alpha_reductase",
            Self::Aromatase => "aromatase",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleAndrogenReceptorCase {
    #[serde(rename = "genomic")]
    Genomic,
    #[serde(rename = "nongenomic")]
    Nongenomic,
}
impl MaleAndrogenReceptorCase {
    fn argument(self) -> String {
        match self {
            Self::Genomic => "genomic",
            Self::Nongenomic => "nongenomic",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleHpgForwardCase {
    #[serde(rename = "pulsatile_gnrh")]
    PulsatileGnrh,
    #[serde(rename = "fsh")]
    Fsh,
    #[serde(rename = "lh")]
    Lh,
}
impl MaleHpgForwardCase {
    fn argument(self) -> String {
        match self {
            Self::PulsatileGnrh => "pulsatile_gnrh",
            Self::Fsh => "fsh",
            Self::Lh => "lh",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaleHpgFeedbackCase {
    #[serde(rename = "androgen_feedback")]
    AndrogenFeedback,
    #[serde(rename = "inhibin_feedback")]
    InhibinFeedback,
}
impl MaleHpgFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::AndrogenFeedback => "androgen_feedback",
            Self::InhibinFeedback => "inhibin_feedback",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleOocyteStageCase {
    #[serde(rename = "primary_oocyte")]
    PrimaryOocyte,
    #[serde(rename = "secondary_oocyte")]
    SecondaryOocyte,
    #[serde(rename = "completed_meiosis_ii")]
    CompletedMeiosisIi,
}
impl FemaleOocyteStageCase {
    fn argument(self) -> String {
        match self {
            Self::PrimaryOocyte => "primary_oocyte",
            Self::SecondaryOocyte => "secondary_oocyte",
            Self::CompletedMeiosisIi => "completed_meiosis_ii",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleOocyteMeiosisStateCase {
    #[serde(rename = "primary_oocyte_post_s")]
    PrimaryOocytePostS,
    #[serde(rename = "secondary_oocyte")]
    SecondaryOocyte,
    #[serde(rename = "ovum_after_meiosis_ii")]
    OvumAfterMeiosisIi,
}
impl FemaleOocyteMeiosisStateCase {
    fn argument(self) -> String {
        match self {
            Self::PrimaryOocytePostS => "primary_oocyte_post_s",
            Self::SecondaryOocyte => "secondary_oocyte",
            Self::OvumAfterMeiosisIi => "ovum_after_meiosis_ii",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleFollicleStageCase {
    #[serde(rename = "primordial")]
    Primordial,
    #[serde(rename = "primary")]
    Primary,
    #[serde(rename = "antral")]
    Antral,
    #[serde(rename = "mature")]
    Mature,
}
impl FemaleFollicleStageCase {
    fn argument(self) -> String {
        match self {
            Self::Primordial => "primordial",
            Self::Primary => "primary",
            Self::Antral => "antral",
            Self::Mature => "mature",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleFollicleRegulationCase {
    #[serde(rename = "early_growth")]
    EarlyGrowth,
    #[serde(rename = "later_growth")]
    LaterGrowth,
    #[serde(rename = "cyclic_recruitment")]
    CyclicRecruitment,
    #[serde(rename = "dominant_selection")]
    DominantSelection,
    #[serde(rename = "atresia")]
    Atresia,
}
impl FemaleFollicleRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::EarlyGrowth => "early_growth",
            Self::LaterGrowth => "later_growth",
            Self::CyclicRecruitment => "cyclic_recruitment",
            Self::DominantSelection => "dominant_selection",
            Self::Atresia => "atresia",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleTwoCellCase {
    #[serde(rename = "theca_interna")]
    ThecaInterna,
    #[serde(rename = "granulosa")]
    Granulosa,
}
impl FemaleTwoCellCase {
    fn argument(self) -> String {
        match self {
            Self::ThecaInterna => "theca_interna",
            Self::Granulosa => "granulosa",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleOvarianStructureCase {
    #[serde(rename = "follicle")]
    Follicle,
    #[serde(rename = "corpus_luteum")]
    CorpusLuteum,
    #[serde(rename = "corpus_albicans")]
    CorpusAlbicans,
}
impl FemaleOvarianStructureCase {
    fn argument(self) -> String {
        match self {
            Self::Follicle => "follicle",
            Self::CorpusLuteum => "corpus_luteum",
            Self::CorpusAlbicans => "corpus_albicans",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleOvulationTriggerCase {
    #[serde(rename = "mature_follicle_sustained_estradiol")]
    MatureFollicleSustainedEstradiol,
    #[serde(rename = "positive_feedback")]
    PositiveFeedback,
    #[serde(rename = "lh_surge")]
    LhSurge,
}
impl FemaleOvulationTriggerCase {
    fn argument(self) -> String {
        match self {
            Self::MatureFollicleSustainedEstradiol => "mature_follicle_sustained_estradiol",
            Self::PositiveFeedback => "positive_feedback",
            Self::LhSurge => "lh_surge",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleHormonalEffectCase {
    #[serde(rename = "endometrium_estrogen")]
    EndometriumEstrogen,
    #[serde(rename = "endometrium_progesterone_after_priming")]
    EndometriumProgesteroneAfterPriming,
    #[serde(rename = "cervical_mucus_estrogen")]
    CervicalMucusEstrogen,
    #[serde(rename = "cervical_mucus_progesterone")]
    CervicalMucusProgesterone,
    #[serde(rename = "uterine_muscle_progesterone")]
    UterineMuscleProgesterone,
    #[serde(rename = "breast_estrogen")]
    BreastEstrogen,
    #[serde(rename = "breast_progesterone_context")]
    BreastProgesteroneContext,
}
impl FemaleHormonalEffectCase {
    fn argument(self) -> String {
        match self {
            Self::EndometriumEstrogen => "endometrium_estrogen",
            Self::EndometriumProgesteroneAfterPriming => "endometrium_progesterone_after_priming",
            Self::CervicalMucusEstrogen => "cervical_mucus_estrogen",
            Self::CervicalMucusProgesterone => "cervical_mucus_progesterone",
            Self::UterineMuscleProgesterone => "uterine_muscle_progesterone",
            Self::BreastEstrogen => "breast_estrogen",
            Self::BreastProgesteroneContext => "breast_progesterone_context",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleEndometrialPhaseCase {
    #[serde(rename = "menstrual")]
    Menstrual,
    #[serde(rename = "proliferative")]
    Proliferative,
    #[serde(rename = "secretory")]
    Secretory,
}
impl FemaleEndometrialPhaseCase {
    fn argument(self) -> String {
        match self {
            Self::Menstrual => "menstrual",
            Self::Proliferative => "proliferative",
            Self::Secretory => "secretory",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleCycleCorrespondenceCase {
    #[serde(rename = "early_follicular")]
    EarlyFollicular,
    #[serde(rename = "later_follicular")]
    LaterFollicular,
    #[serde(rename = "luteal")]
    Luteal,
}
impl FemaleCycleCorrespondenceCase {
    fn argument(self) -> String {
        match self {
            Self::EarlyFollicular => "early_follicular",
            Self::LaterFollicular => "later_follicular",
            Self::Luteal => "luteal",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleHpgFeedbackCase {
    #[serde(rename = "ordinary_ovarian_steroids")]
    OrdinaryOvarianSteroids,
    #[serde(rename = "sustained_preovulatory_estradiol")]
    SustainedPreovulatoryEstradiol,
    #[serde(rename = "luteal_steroids")]
    LutealSteroids,
    #[serde(rename = "inhibin")]
    Inhibin,
}
impl FemaleHpgFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::OrdinaryOvarianSteroids => "ordinary_ovarian_steroids",
            Self::SustainedPreovulatoryEstradiol => "sustained_preovulatory_estradiol",
            Self::LutealSteroids => "luteal_steroids",
            Self::Inhibin => "inhibin",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleGnrhPatternCase {
    #[serde(rename = "physiological_pulsatile")]
    PhysiologicalPulsatile,
    #[serde(rename = "sustained_receptor_stimulation")]
    SustainedReceptorStimulation,
}
impl FemaleGnrhPatternCase {
    fn argument(self) -> String {
        match self {
            Self::PhysiologicalPulsatile => "physiological_pulsatile",
            Self::SustainedReceptorStimulation => "sustained_receptor_stimulation",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleLutealOutcomeCase {
    #[serde(rename = "no_pregnancy_maintenance_signal")]
    NoPregnancyMaintenanceSignal,
    #[serde(rename = "early_pregnancy_hcg_signal")]
    EarlyPregnancyHcgSignal,
}
impl FemaleLutealOutcomeCase {
    fn argument(self) -> String {
        match self {
            Self::NoPregnancyMaintenanceSignal => "no_pregnancy_maintenance_signal",
            Self::EarlyPregnancyHcgSignal => "early_pregnancy_hcg_signal",
        }.into()
    }
}

#[derive(Deserialize)]
enum FemaleOvarianAgingCase {
    #[serde(rename = "reduced_follicular_feedback")]
    ReducedFollicularFeedback,
    #[serde(rename = "variable_perimenopausal_function")]
    VariablePerimenopausalFunction,
}
impl FemaleOvarianAgingCase {
    fn argument(self) -> String {
        match self {
            Self::ReducedFollicularFeedback => "reduced_follicular_feedback",
            Self::VariablePerimenopausalFunction => "variable_perimenopausal_function",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyFertilizationStageCase {
    #[serde(rename = "capacitation")]
    Capacitation,
    #[serde(rename = "acrosome_reaction")]
    AcrosomeReaction,
    #[serde(rename = "zona_interaction")]
    ZonaInteraction,
    #[serde(rename = "gamete_membrane_fusion")]
    GameteMembraneFusion,
    #[serde(rename = "cortical_granule_response")]
    CorticalGranuleResponse,
    #[serde(rename = "oocyte_activation")]
    OocyteActivation,
    #[serde(rename = "pronuclear_stage")]
    PronuclearStage,
}
impl PregnancyFertilizationStageCase {
    fn argument(self) -> String {
        match self {
            Self::Capacitation => "capacitation",
            Self::AcrosomeReaction => "acrosome_reaction",
            Self::ZonaInteraction => "zona_interaction",
            Self::GameteMembraneFusion => "gamete_membrane_fusion",
            Self::CorticalGranuleResponse => "cortical_granule_response",
            Self::OocyteActivation => "oocyte_activation",
            Self::PronuclearStage => "pronuclear_stage",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyPreimplantationCase {
    #[serde(rename = "zygote")]
    Zygote,
    #[serde(rename = "cleavage_stages")]
    CleavageStages,
    #[serde(rename = "morula")]
    Morula,
    #[serde(rename = "blastocyst")]
    Blastocyst,
}
impl PregnancyPreimplantationCase {
    fn argument(self) -> String {
        match self {
            Self::Zygote => "zygote",
            Self::CleavageStages => "cleavage_stages",
            Self::Morula => "morula",
            Self::Blastocyst => "blastocyst",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyImplantationSyncCase {
    #[serde(rename = "neither_ready")]
    NeitherReady,
    #[serde(rename = "embryo_only_ready")]
    EmbryoOnlyReady,
    #[serde(rename = "endometrium_only_ready")]
    EndometriumOnlyReady,
    #[serde(rename = "both_ready")]
    BothReady,
}
impl PregnancyImplantationSyncCase {
    fn argument(self) -> String {
        match self {
            Self::NeitherReady => "neither_ready",
            Self::EmbryoOnlyReady => "embryo_only_ready",
            Self::EndometriumOnlyReady => "endometrium_only_ready",
            Self::BothReady => "both_ready",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyImplantationStageCase {
    #[serde(rename = "apposition")]
    Apposition,
    #[serde(rename = "adhesion")]
    Adhesion,
    #[serde(rename = "invasion")]
    Invasion,
}
impl PregnancyImplantationStageCase {
    fn argument(self) -> String {
        match self {
            Self::Apposition => "apposition",
            Self::Adhesion => "adhesion",
            Self::Invasion => "invasion",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyLutealPlacentalShiftCase {
    #[serde(rename = "early_luteal_support")]
    EarlyLutealSupport,
    #[serde(rename = "established_placental_function")]
    EstablishedPlacentalFunction,
}
impl PregnancyLutealPlacentalShiftCase {
    fn argument(self) -> String {
        match self {
            Self::EarlyLutealSupport => "early_luteal_support",
            Self::EstablishedPlacentalFunction => "established_placental_function",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyPlacentalExchangeCase {
    #[serde(rename = "oxygen_carbon_dioxide")]
    OxygenCarbonDioxide,
    #[serde(rename = "glucose")]
    Glucose,
    #[serde(rename = "amino_acids")]
    AminoAcids,
}
impl PregnancyPlacentalExchangeCase {
    fn argument(self) -> String {
        match self {
            Self::OxygenCarbonDioxide => "oxygen_carbon_dioxide",
            Self::Glucose => "glucose",
            Self::AminoAcids => "amino_acids",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyPlacentalHormoneCase {
    #[serde(rename = "hcg")]
    Hcg,
    #[serde(rename = "hpl")]
    Hpl,
    #[serde(rename = "estrogens")]
    Estrogens,
    #[serde(rename = "progesterone")]
    Progesterone,
}
impl PregnancyPlacentalHormoneCase {
    fn argument(self) -> String {
        match self {
            Self::Hcg => "hcg",
            Self::Hpl => "hpl",
            Self::Estrogens => "estrogens",
            Self::Progesterone => "progesterone",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyMaternalAdaptationCase {
    #[serde(rename = "blood_volume")]
    BloodVolume,
    #[serde(rename = "cardiac_output")]
    CardiacOutput,
    #[serde(rename = "plasma_vs_red_cell_volume")]
    PlasmaVsRedCellVolume,
    #[serde(rename = "pulmonary_ventilation")]
    PulmonaryVentilation,
}
impl PregnancyMaternalAdaptationCase {
    fn argument(self) -> String {
        match self {
            Self::BloodVolume => "blood_volume",
            Self::CardiacOutput => "cardiac_output",
            Self::PlasmaVsRedCellVolume => "plasma_vs_red_cell_volume",
            Self::PulmonaryVentilation => "pulmonary_ventilation",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyUterinePhaseCase {
    #[serde(rename = "quiescence")]
    Quiescence,
    #[serde(rename = "activation")]
    Activation,
    #[serde(rename = "contraction")]
    Contraction,
    #[serde(rename = "involution")]
    Involution,
}
impl PregnancyUterinePhaseCase {
    fn argument(self) -> String {
        match self {
            Self::Quiescence => "quiescence",
            Self::Activation => "activation",
            Self::Contraction => "contraction",
            Self::Involution => "involution",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyLaborFeedbackCase {
    #[serde(rename = "labor_cervical_stretch")]
    LaborCervicalStretch,
    #[serde(rename = "oxytocin_signal")]
    OxytocinSignal,
    #[serde(rename = "contraction_related_mechanical_feedback")]
    ContractionRelatedMechanicalFeedback,
}
impl PregnancyLaborFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::LaborCervicalStretch => "labor_cervical_stretch",
            Self::OxytocinSignal => "oxytocin_signal",
            Self::ContractionRelatedMechanicalFeedback => "contraction_related_mechanical_feedback",
        }.into()
    }
}

#[derive(Deserialize)]
enum PregnancyLaborRegulationCase {
    #[serde(rename = "fetal_placental")]
    FetalPlacental,
    #[serde(rename = "uterine_tissue")]
    UterineTissue,
    #[serde(rename = "local_prostaglandin")]
    LocalProstaglandin,
    #[serde(rename = "maternal_oxytocin")]
    MaternalOxytocin,
}
impl PregnancyLaborRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::FetalPlacental => "fetal_placental",
            Self::UterineTissue => "uterine_tissue",
            Self::LocalProstaglandin => "local_prostaglandin",
            Self::MaternalOxytocin => "maternal_oxytocin",
        }.into()
    }
}

#[derive(Deserialize)]
enum SexualMaturationAxisCase {
    #[serde(rename = "prepubertal_typical")]
    PrepubertalTypical,
    #[serde(rename = "pubertal_activation")]
    PubertalActivation,
}
impl SexualMaturationAxisCase {
    fn argument(self) -> String {
        match self {
            Self::PrepubertalTypical => "prepubertal_typical",
            Self::PubertalActivation => "pubertal_activation",
        }.into()
    }
}

#[derive(Deserialize)]
enum SexualAutonomicReflexCase {
    #[serde(rename = "erectile_tissue_vasodilation")]
    ErectileTissueVasodilation,
    #[serde(rename = "emission")]
    Emission,
    #[serde(rename = "expulsive_muscle_reflex")]
    ExpulsiveMuscleReflex,
}
impl SexualAutonomicReflexCase {
    fn argument(self) -> String {
        match self {
            Self::ErectileTissueVasodilation => "erectile_tissue_vasodilation",
            Self::Emission => "emission",
            Self::ExpulsiveMuscleReflex => "expulsive_muscle_reflex",
        }.into()
    }
}

#[derive(Deserialize)]
enum SexualContraceptionMechanismCase {
    #[serde(rename = "barrier")]
    Barrier,
    #[serde(rename = "ovulation_suppression")]
    OvulationSuppression,
    #[serde(rename = "gamete_transport_interruption")]
    GameteTransportInterruption,
}
impl SexualContraceptionMechanismCase {
    fn argument(self) -> String {
        match self {
            Self::Barrier => "barrier",
            Self::OvulationSuppression => "ovulation_suppression",
            Self::GameteTransportInterruption => "gamete_transport_interruption",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleTestisCellsInput {
    cell: Option<MaleTestisCellsCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleSpermatogenesisStageInput {
    stage: Option<MaleSpermatogenesisStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleMeiosisStateInput {
    stage: Option<MaleMeiosisStateCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleSertoliFunctionInput {
    function: Option<MaleSertoliFunctionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleSpermMaturationInput {
    site_or_stage: Option<MaleSpermMaturationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleAndrogenConversionInput {
    enzyme: Option<MaleAndrogenConversionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleAndrogenReceptorInput {
    kind: Option<MaleAndrogenReceptorCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleHpgForwardInput {
    signal: Option<MaleHpgForwardCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleHpgFeedbackInput {
    signal: Option<MaleHpgFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOocyteStageInput {
    stage: Option<FemaleOocyteStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOocyteMeiosisStateInput {
    stage: Option<FemaleOocyteMeiosisStateCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleFollicleStageInput {
    stage: Option<FemaleFollicleStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleFollicleRegulationInput {
    phase: Option<FemaleFollicleRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleTwoCellInput {
    cell: Option<FemaleTwoCellCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOvarianStructureInput {
    structure: Option<FemaleOvarianStructureCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOvulationTriggerInput {
    stage: Option<FemaleOvulationTriggerCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleHormonalEffectInput {
    target: Option<FemaleHormonalEffectCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleEndometrialPhaseInput {
    phase: Option<FemaleEndometrialPhaseCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleCycleCorrespondenceInput {
    ovarian_phase: Option<FemaleCycleCorrespondenceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleHpgFeedbackInput {
    context: Option<FemaleHpgFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleGnrhPatternInput {
    pattern: Option<FemaleGnrhPatternCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleLutealOutcomeInput {
    context: Option<FemaleLutealOutcomeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOvarianAgingInput {
    state: Option<FemaleOvarianAgingCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyFertilizationStageInput {
    stage: Option<PregnancyFertilizationStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyPreimplantationInput {
    stage: Option<PregnancyPreimplantationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyImplantationSyncInput {
    condition: Option<PregnancyImplantationSyncCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyImplantationStageInput {
    stage: Option<PregnancyImplantationStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyLutealPlacentalShiftInput {
    phase: Option<PregnancyLutealPlacentalShiftCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyPlacentalExchangeInput {
    substance: Option<PregnancyPlacentalExchangeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyPlacentalHormoneInput {
    hormone: Option<PregnancyPlacentalHormoneCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyMaternalAdaptationInput {
    system: Option<PregnancyMaternalAdaptationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyUterinePhaseInput {
    phase: Option<PregnancyUterinePhaseCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyLaborFeedbackInput {
    stage: Option<PregnancyLaborFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyLaborRegulationInput {
    network: Option<PregnancyLaborRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SexualMaturationAxisInput {
    stage: Option<SexualMaturationAxisCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SexualAutonomicReflexInput {
    component: Option<SexualAutonomicReflexCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SexualContraceptionMechanismInput {
    mechanism: Option<SexualContraceptionMechanismCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MaleMeiosisYieldInput {
    complete_meiosis_no_loss: Option<bool>,
    primary_count: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FemaleOocyteYieldInput {
    complete_meiosis_no_loss: Option<bool>,
    primary_count: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PregnancyChromosomesInput {
    matching_haploid_sets_model: Option<bool>,
    haploid_chromosome_count: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "reproduction.male.testis_cells" => {
            let v: MaleTestisCellsInput = serde_json::from_str(input)?;
            vec![v.cell.map(MaleTestisCellsCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.spermatogenesis_stage" => {
            let v: MaleSpermatogenesisStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(MaleSpermatogenesisStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.meiosis_state" => {
            let v: MaleMeiosisStateInput = serde_json::from_str(input)?;
            vec![v.stage.map(MaleMeiosisStateCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.sertoli_function" => {
            let v: MaleSertoliFunctionInput = serde_json::from_str(input)?;
            vec![v.function.map(MaleSertoliFunctionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.sperm_maturation" => {
            let v: MaleSpermMaturationInput = serde_json::from_str(input)?;
            vec![v.site_or_stage.map(MaleSpermMaturationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.androgen_conversion" => {
            let v: MaleAndrogenConversionInput = serde_json::from_str(input)?;
            vec![v.enzyme.map(MaleAndrogenConversionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.androgen_receptor" => {
            let v: MaleAndrogenReceptorInput = serde_json::from_str(input)?;
            vec![v.kind.map(MaleAndrogenReceptorCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.hpg_forward" => {
            let v: MaleHpgForwardInput = serde_json::from_str(input)?;
            vec![v.signal.map(MaleHpgForwardCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.hpg_feedback" => {
            let v: MaleHpgFeedbackInput = serde_json::from_str(input)?;
            vec![v.signal.map(MaleHpgFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.oocyte_stage" => {
            let v: FemaleOocyteStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(FemaleOocyteStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.oocyte_meiosis_state" => {
            let v: FemaleOocyteMeiosisStateInput = serde_json::from_str(input)?;
            vec![v.stage.map(FemaleOocyteMeiosisStateCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.follicle_stage" => {
            let v: FemaleFollicleStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(FemaleFollicleStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.follicle_regulation" => {
            let v: FemaleFollicleRegulationInput = serde_json::from_str(input)?;
            vec![v.phase.map(FemaleFollicleRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.two_cell" => {
            let v: FemaleTwoCellInput = serde_json::from_str(input)?;
            vec![v.cell.map(FemaleTwoCellCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.ovarian_structure" => {
            let v: FemaleOvarianStructureInput = serde_json::from_str(input)?;
            vec![v.structure.map(FemaleOvarianStructureCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.ovulation_trigger" => {
            let v: FemaleOvulationTriggerInput = serde_json::from_str(input)?;
            vec![v.stage.map(FemaleOvulationTriggerCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.hormonal_effect" => {
            let v: FemaleHormonalEffectInput = serde_json::from_str(input)?;
            vec![v.target.map(FemaleHormonalEffectCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.endometrial_phase" => {
            let v: FemaleEndometrialPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(FemaleEndometrialPhaseCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.cycle_correspondence" => {
            let v: FemaleCycleCorrespondenceInput = serde_json::from_str(input)?;
            vec![v.ovarian_phase.map(FemaleCycleCorrespondenceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.hpg_feedback" => {
            let v: FemaleHpgFeedbackInput = serde_json::from_str(input)?;
            vec![v.context.map(FemaleHpgFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.gnrh_pattern" => {
            let v: FemaleGnrhPatternInput = serde_json::from_str(input)?;
            vec![v.pattern.map(FemaleGnrhPatternCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.luteal_outcome" => {
            let v: FemaleLutealOutcomeInput = serde_json::from_str(input)?;
            vec![v.context.map(FemaleLutealOutcomeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.female.ovarian_aging" => {
            let v: FemaleOvarianAgingInput = serde_json::from_str(input)?;
            vec![v.state.map(FemaleOvarianAgingCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.fertilization_stage" => {
            let v: PregnancyFertilizationStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(PregnancyFertilizationStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.preimplantation" => {
            let v: PregnancyPreimplantationInput = serde_json::from_str(input)?;
            vec![v.stage.map(PregnancyPreimplantationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.implantation_sync" => {
            let v: PregnancyImplantationSyncInput = serde_json::from_str(input)?;
            vec![v.condition.map(PregnancyImplantationSyncCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.implantation_stage" => {
            let v: PregnancyImplantationStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(PregnancyImplantationStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.luteal_placental_shift" => {
            let v: PregnancyLutealPlacentalShiftInput = serde_json::from_str(input)?;
            vec![v.phase.map(PregnancyLutealPlacentalShiftCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.placental_exchange" => {
            let v: PregnancyPlacentalExchangeInput = serde_json::from_str(input)?;
            vec![v.substance.map(PregnancyPlacentalExchangeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.placental_hormone" => {
            let v: PregnancyPlacentalHormoneInput = serde_json::from_str(input)?;
            vec![v.hormone.map(PregnancyPlacentalHormoneCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.maternal_adaptation" => {
            let v: PregnancyMaternalAdaptationInput = serde_json::from_str(input)?;
            vec![v.system.map(PregnancyMaternalAdaptationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.uterine_phase" => {
            let v: PregnancyUterinePhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(PregnancyUterinePhaseCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.labor_feedback" => {
            let v: PregnancyLaborFeedbackInput = serde_json::from_str(input)?;
            vec![v.stage.map(PregnancyLaborFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.pregnancy.labor_regulation" => {
            let v: PregnancyLaborRegulationInput = serde_json::from_str(input)?;
            vec![v.network.map(PregnancyLaborRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.sexual.maturation_axis" => {
            let v: SexualMaturationAxisInput = serde_json::from_str(input)?;
            vec![v.stage.map(SexualMaturationAxisCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.sexual.autonomic_reflex" => {
            let v: SexualAutonomicReflexInput = serde_json::from_str(input)?;
            vec![v.component.map(SexualAutonomicReflexCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.sexual.contraception_mechanism" => {
            let v: SexualContraceptionMechanismInput = serde_json::from_str(input)?;
            vec![v.mechanism.map(SexualContraceptionMechanismCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "reproduction.male.meiosis_yield" => {
            let v: MaleMeiosisYieldInput = serde_json::from_str(input)?;
            vec![arg(v.complete_meiosis_no_loss),
                 arg(v.primary_count)]
        }
        "reproduction.female.oocyte_yield" => {
            let v: FemaleOocyteYieldInput = serde_json::from_str(input)?;
            vec![arg(v.complete_meiosis_no_loss),
                 arg(v.primary_count)]
        }
        "reproduction.pregnancy.chromosomes" => {
            let v: PregnancyChromosomesInput = serde_json::from_str(input)?;
            vec![arg(v.matching_haploid_sets_model),
                 arg(v.haploid_chromosome_count)]
        }
        _ => return Err("unknown reproduction rule".into()),
    };
    Ok(args)
}
