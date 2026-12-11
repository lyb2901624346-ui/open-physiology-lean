use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum GeneralCommunicationCase {
    #[serde(rename = "endocrine")]
    Endocrine,
    #[serde(rename = "neuroendocrine")]
    Neuroendocrine,
    #[serde(rename = "paracrine")]
    Paracrine,
    #[serde(rename = "autocrine")]
    Autocrine,
    #[serde(rename = "intracrine")]
    Intracrine,
}
impl GeneralCommunicationCase {
    fn argument(self) -> String {
        match self {
            Self::Endocrine => "endocrine",
            Self::Neuroendocrine => "neuroendocrine",
            Self::Paracrine => "paracrine",
            Self::Autocrine => "autocrine",
            Self::Intracrine => "intracrine",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralHormoneOriginCase {
    #[serde(rename = "trh")]
    Trh,
    #[serde(rename = "crh")]
    Crh,
    #[serde(rename = "gnrh")]
    Gnrh,
    #[serde(rename = "ghrh")]
    Ghrh,
    #[serde(rename = "somatostatin")]
    Somatostatin,
    #[serde(rename = "dopamine")]
    Dopamine,
    #[serde(rename = "vasopressin")]
    Vasopressin,
    #[serde(rename = "oxytocin")]
    Oxytocin,
    #[serde(rename = "tsh")]
    Tsh,
    #[serde(rename = "fsh")]
    Fsh,
    #[serde(rename = "lh")]
    Lh,
    #[serde(rename = "acth")]
    Acth,
    #[serde(rename = "gh")]
    Gh,
    #[serde(rename = "prl")]
    Prl,
    #[serde(rename = "melatonin")]
    Melatonin,
    #[serde(rename = "t3_t4")]
    T3T4,
    #[serde(rename = "calcitonin")]
    Calcitonin,
    #[serde(rename = "pth")]
    Pth,
    #[serde(rename = "insulin")]
    Insulin,
    #[serde(rename = "glucagon")]
    Glucagon,
    #[serde(rename = "cortisol")]
    Cortisol,
    #[serde(rename = "aldosterone")]
    Aldosterone,
    #[serde(rename = "epinephrine_ne")]
    EpinephrineNe,
    #[serde(rename = "testosterone")]
    Testosterone,
    #[serde(rename = "estradiol")]
    Estradiol,
    #[serde(rename = "progesterone")]
    Progesterone,
    #[serde(rename = "anp")]
    Anp,
    #[serde(rename = "igf1")]
    Igf1,
    #[serde(rename = "calcitriol")]
    Calcitriol,
    #[serde(rename = "epo")]
    Epo,
    #[serde(rename = "leptin")]
    Leptin,
    #[serde(rename = "prostaglandin")]
    Prostaglandin,
}
impl GeneralHormoneOriginCase {
    fn argument(self) -> String {
        match self {
            Self::Trh => "trh",
            Self::Crh => "crh",
            Self::Gnrh => "gnrh",
            Self::Ghrh => "ghrh",
            Self::Somatostatin => "somatostatin",
            Self::Dopamine => "dopamine",
            Self::Vasopressin => "vasopressin",
            Self::Oxytocin => "oxytocin",
            Self::Tsh => "tsh",
            Self::Fsh => "fsh",
            Self::Lh => "lh",
            Self::Acth => "acth",
            Self::Gh => "gh",
            Self::Prl => "prl",
            Self::Melatonin => "melatonin",
            Self::T3T4 => "t3_t4",
            Self::Calcitonin => "calcitonin",
            Self::Pth => "pth",
            Self::Insulin => "insulin",
            Self::Glucagon => "glucagon",
            Self::Cortisol => "cortisol",
            Self::Aldosterone => "aldosterone",
            Self::EpinephrineNe => "epinephrine_ne",
            Self::Testosterone => "testosterone",
            Self::Estradiol => "estradiol",
            Self::Progesterone => "progesterone",
            Self::Anp => "anp",
            Self::Igf1 => "igf1",
            Self::Calcitriol => "calcitriol",
            Self::Epo => "epo",
            Self::Leptin => "leptin",
            Self::Prostaglandin => "prostaglandin",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralChemicalClassCase {
    #[serde(rename = "catecholamine")]
    Catecholamine,
    #[serde(rename = "thyroid_hormone")]
    ThyroidHormone,
    #[serde(rename = "melatonin")]
    Melatonin,
    #[serde(rename = "peptide_protein")]
    PeptideProtein,
    #[serde(rename = "steroid")]
    Steroid,
    #[serde(rename = "eicosanoid")]
    Eicosanoid,
}
impl GeneralChemicalClassCase {
    fn argument(self) -> String {
        match self {
            Self::Catecholamine => "catecholamine",
            Self::ThyroidHormone => "thyroid_hormone",
            Self::Melatonin => "melatonin",
            Self::PeptideProtein => "peptide_protein",
            Self::Steroid => "steroid",
            Self::Eicosanoid => "eicosanoid",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralReceptorLocationCase {
    #[serde(rename = "peptide_protein")]
    PeptideProtein,
    #[serde(rename = "catecholamine")]
    Catecholamine,
    #[serde(rename = "steroid")]
    Steroid,
    #[serde(rename = "thyroid")]
    Thyroid,
    #[serde(rename = "calcitriol")]
    Calcitriol,
}
impl GeneralReceptorLocationCase {
    fn argument(self) -> String {
        match self {
            Self::PeptideProtein => "peptide_protein",
            Self::Catecholamine => "catecholamine",
            Self::Steroid => "steroid",
            Self::Thyroid => "thyroid",
            Self::Calcitriol => "calcitriol",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralReceptorSignalCase {
    #[serde(rename = "tsh_receptor")]
    TshReceptor,
    #[serde(rename = "acth_mc2r")]
    ActhMc2R,
    #[serde(rename = "glucagon_receptor")]
    GlucagonReceptor,
    #[serde(rename = "vasopressin_v2")]
    VasopressinV2,
    #[serde(rename = "vasopressin_v1a")]
    VasopressinV1A,
    #[serde(rename = "oxytocin_receptor")]
    OxytocinReceptor,
    #[serde(rename = "gnrh_receptor")]
    GnrhReceptor,
    #[serde(rename = "trh_receptor")]
    TrhReceptor,
    #[serde(rename = "dopamine_d2")]
    DopamineD2,
    #[serde(rename = "somatostatin_receptor")]
    SomatostatinReceptor,
    #[serde(rename = "angiotensin_at1")]
    AngiotensinAt1,
    #[serde(rename = "insulin_receptor")]
    InsulinReceptor,
    #[serde(rename = "igf1_receptor")]
    Igf1Receptor,
    #[serde(rename = "gh_receptor")]
    GhReceptor,
    #[serde(rename = "prl_receptor")]
    PrlReceptor,
    #[serde(rename = "epo_receptor")]
    EpoReceptor,
    #[serde(rename = "leptin_long_receptor")]
    LeptinLongReceptor,
    #[serde(rename = "anp_npr_a")]
    AnpNprA,
    #[serde(rename = "nitric_oxide_soluble_gc")]
    NitricOxideSolubleGc,
    #[serde(rename = "cortisol_gr")]
    CortisolGr,
    #[serde(rename = "aldosterone_mr")]
    AldosteroneMr,
    #[serde(rename = "thyroid_tr")]
    ThyroidTr,
    #[serde(rename = "calcitriol_vdr")]
    CalcitriolVdr,
}
impl GeneralReceptorSignalCase {
    fn argument(self) -> String {
        match self {
            Self::TshReceptor => "tsh_receptor",
            Self::ActhMc2R => "acth_mc2r",
            Self::GlucagonReceptor => "glucagon_receptor",
            Self::VasopressinV2 => "vasopressin_v2",
            Self::VasopressinV1A => "vasopressin_v1a",
            Self::OxytocinReceptor => "oxytocin_receptor",
            Self::GnrhReceptor => "gnrh_receptor",
            Self::TrhReceptor => "trh_receptor",
            Self::DopamineD2 => "dopamine_d2",
            Self::SomatostatinReceptor => "somatostatin_receptor",
            Self::AngiotensinAt1 => "angiotensin_at1",
            Self::InsulinReceptor => "insulin_receptor",
            Self::Igf1Receptor => "igf1_receptor",
            Self::GhReceptor => "gh_receptor",
            Self::PrlReceptor => "prl_receptor",
            Self::EpoReceptor => "epo_receptor",
            Self::LeptinLongReceptor => "leptin_long_receptor",
            Self::AnpNprA => "anp_npr_a",
            Self::NitricOxideSolubleGc => "nitric_oxide_soluble_gc",
            Self::CortisolGr => "cortisol_gr",
            Self::AldosteroneMr => "aldosterone_mr",
            Self::ThyroidTr => "thyroid_tr",
            Self::CalcitriolVdr => "calcitriol_vdr",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralGproteinCase {
    #[serde(rename = "gs")]
    Gs,
    #[serde(rename = "gi")]
    Gi,
    #[serde(rename = "gq")]
    Gq,
}
impl GeneralGproteinCase {
    fn argument(self) -> String {
        match self {
            Self::Gs => "gs",
            Self::Gi => "gi",
            Self::Gq => "gq",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralNuclearPathCase {
    #[serde(rename = "ligand_access")]
    LigandAccess,
    #[serde(rename = "receptor_activation")]
    ReceptorActivation,
    #[serde(rename = "response_element_change")]
    ResponseElementChange,
    #[serde(rename = "transcription_change")]
    TranscriptionChange,
}
impl GeneralNuclearPathCase {
    fn argument(self) -> String {
        match self {
            Self::LigandAccess => "ligand_access",
            Self::ReceptorActivation => "receptor_activation",
            Self::ResponseElementChange => "response_element_change",
            Self::TranscriptionChange => "transcription_change",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralInteractionCase {
    #[serde(rename = "synergy")]
    Synergy,
    #[serde(rename = "antagonism")]
    Antagonism,
    #[serde(rename = "permissive")]
    Permissive,
    #[serde(rename = "competition")]
    Competition,
}
impl GeneralInteractionCase {
    fn argument(self) -> String {
        match self {
            Self::Synergy => "synergy",
            Self::Antagonism => "antagonism",
            Self::Permissive => "permissive",
            Self::Competition => "competition",
        }.into()
    }
}

#[derive(Deserialize)]
enum GeneralFeedbackScopeCase {
    #[serde(rename = "long")]
    Long,
    #[serde(rename = "short")]
    Short,
    #[serde(rename = "ultrashort")]
    Ultrashort,
    #[serde(rename = "positive")]
    Positive,
}
impl GeneralFeedbackScopeCase {
    fn argument(self) -> String {
        match self {
            Self::Long => "long",
            Self::Short => "short",
            Self::Ultrashort => "ultrashort",
            Self::Positive => "positive",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryRouteCase {
    #[serde(rename = "anterior")]
    Anterior,
    #[serde(rename = "posterior")]
    Posterior,
}
impl PituitaryRouteCase {
    fn argument(self) -> String {
        match self {
            Self::Anterior => "anterior",
            Self::Posterior => "posterior",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryHypothalamicControlCase {
    #[serde(rename = "trh")]
    Trh,
    #[serde(rename = "crh")]
    Crh,
    #[serde(rename = "pulsatile_gnrh")]
    PulsatileGnrh,
    #[serde(rename = "ghrh")]
    Ghrh,
    #[serde(rename = "somatostatin")]
    Somatostatin,
    #[serde(rename = "dopamine")]
    Dopamine,
}
impl PituitaryHypothalamicControlCase {
    fn argument(self) -> String {
        match self {
            Self::Trh => "trh",
            Self::Crh => "crh",
            Self::PulsatileGnrh => "pulsatile_gnrh",
            Self::Ghrh => "ghrh",
            Self::Somatostatin => "somatostatin",
            Self::Dopamine => "dopamine",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryAnteriorCellCase {
    #[serde(rename = "somatotroph")]
    Somatotroph,
    #[serde(rename = "lactotroph")]
    Lactotroph,
    #[serde(rename = "thyrotroph")]
    Thyrotroph,
    #[serde(rename = "corticotroph")]
    Corticotroph,
    #[serde(rename = "gonadotroph")]
    Gonadotroph,
}
impl PituitaryAnteriorCellCase {
    fn argument(self) -> String {
        match self {
            Self::Somatotroph => "somatotroph",
            Self::Lactotroph => "lactotroph",
            Self::Thyrotroph => "thyrotroph",
            Self::Corticotroph => "corticotroph",
            Self::Gonadotroph => "gonadotroph",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryAxisCase {
    #[serde(rename = "hpt")]
    Hpt,
    #[serde(rename = "hpa")]
    Hpa,
    #[serde(rename = "hpg")]
    Hpg,
    #[serde(rename = "gh_igf")]
    GhIgf,
}
impl PituitaryAxisCase {
    fn argument(self) -> String {
        match self {
            Self::Hpt => "hpt",
            Self::Hpa => "hpa",
            Self::Hpg => "hpg",
            Self::GhIgf => "gh_igf",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryGhActionCase {
    #[serde(rename = "direct")]
    Direct,
    #[serde(rename = "indirect")]
    Indirect,
}
impl PituitaryGhActionCase {
    fn argument(self) -> String {
        match self {
            Self::Direct => "direct",
            Self::Indirect => "indirect",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryGhRegulationCase {
    #[serde(rename = "ghrh")]
    Ghrh,
    #[serde(rename = "somatostatin")]
    Somatostatin,
    #[serde(rename = "igf1_negative_feedback")]
    Igf1NegativeFeedback,
    #[serde(rename = "slow_wave_sleep")]
    SlowWaveSleep,
}
impl PituitaryGhRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::Ghrh => "ghrh",
            Self::Somatostatin => "somatostatin",
            Self::Igf1NegativeFeedback => "igf1_negative_feedback",
            Self::SlowWaveSleep => "slow_wave_sleep",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryPrlRegulationCase {
    #[serde(rename = "dopamine_increased")]
    DopamineIncreased,
    #[serde(rename = "dopaminergic_inhibition_reduced")]
    DopaminergicInhibitionReduced,
    #[serde(rename = "suckling_reflex")]
    SucklingReflex,
}
impl PituitaryPrlRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::DopamineIncreased => "dopamine_increased",
            Self::DopaminergicInhibitionReduced => "dopaminergic_inhibition_reduced",
            Self::SucklingReflex => "suckling_reflex",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryLactationCase {
    #[serde(rename = "prolactin")]
    Prolactin,
    #[serde(rename = "oxytocin")]
    Oxytocin,
}
impl PituitaryLactationCase {
    fn argument(self) -> String {
        match self {
            Self::Prolactin => "prolactin",
            Self::Oxytocin => "oxytocin",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryPosteriorHormoneCase {
    #[serde(rename = "vasopressin")]
    Vasopressin,
    #[serde(rename = "oxytocin")]
    Oxytocin,
}
impl PituitaryPosteriorHormoneCase {
    fn argument(self) -> String {
        match self {
            Self::Vasopressin => "vasopressin",
            Self::Oxytocin => "oxytocin",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryVpReceptorCase {
    #[serde(rename = "v2")]
    V2,
    #[serde(rename = "v1a")]
    V1A,
}
impl PituitaryVpReceptorCase {
    fn argument(self) -> String {
        match self {
            Self::V2 => "v2",
            Self::V1A => "v1a",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryVpRegulationCase {
    #[serde(rename = "effective_osmolality_increase")]
    EffectiveOsmolalityIncrease,
    #[serde(rename = "effective_osmolality_decrease")]
    EffectiveOsmolalityDecrease,
    #[serde(rename = "effective_circulating_volume_decrease")]
    EffectiveCirculatingVolumeDecrease,
}
impl PituitaryVpRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::EffectiveOsmolalityIncrease => "effective_osmolality_increase",
            Self::EffectiveOsmolalityDecrease => "effective_osmolality_decrease",
            Self::EffectiveCirculatingVolumeDecrease => "effective_circulating_volume_decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum PituitaryOtReflexCase {
    #[serde(rename = "cervical_stretch_in_labor")]
    CervicalStretchInLabor,
    #[serde(rename = "suckling_related_input")]
    SucklingRelatedInput,
}
impl PituitaryOtReflexCase {
    fn argument(self) -> String {
        match self {
            Self::CervicalStretchInLabor => "cervical_stretch_in_labor",
            Self::SucklingRelatedInput => "suckling_related_input",
        }.into()
    }
}

#[derive(Deserialize)]
enum PinealMelatoninCase {
    #[serde(rename = "biological_dark_phase")]
    BiologicalDarkPhase,
    #[serde(rename = "biological_light_phase")]
    BiologicalLightPhase,
}
impl PinealMelatoninCase {
    fn argument(self) -> String {
        match self {
            Self::BiologicalDarkPhase => "biological_dark_phase",
            Self::BiologicalLightPhase => "biological_light_phase",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidFollicularCellCase {
    #[serde(rename = "follicular")]
    Follicular,
    #[serde(rename = "parafollicular_c")]
    ParafollicularC,
}
impl ThyroidFollicularCellCase {
    fn argument(self) -> String {
        match self {
            Self::Follicular => "follicular",
            Self::ParafollicularC => "parafollicular_c",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidSynthesisCase {
    #[serde(rename = "thyroglobulin")]
    Thyroglobulin,
    #[serde(rename = "iodide_trapping")]
    IodideTrapping,
    #[serde(rename = "apical_transport")]
    ApicalTransport,
    #[serde(rename = "oxidation_organification")]
    OxidationOrganification,
    #[serde(rename = "coupling")]
    Coupling,
    #[serde(rename = "release")]
    Release,
    #[serde(rename = "recycle")]
    Recycle,
}
impl ThyroidSynthesisCase {
    fn argument(self) -> String {
        match self {
            Self::Thyroglobulin => "thyroglobulin",
            Self::IodideTrapping => "iodide_trapping",
            Self::ApicalTransport => "apical_transport",
            Self::OxidationOrganification => "oxidation_organification",
            Self::Coupling => "coupling",
            Self::Release => "release",
            Self::Recycle => "recycle",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidCouplingCase {
    #[serde(rename = "mit_donor_dit_acceptor")]
    MitDonorDitAcceptor,
    #[serde(rename = "dit_donor_dit_acceptor")]
    DitDonorDitAcceptor,
}
impl ThyroidCouplingCase {
    fn argument(self) -> String {
        match self {
            Self::MitDonorDitAcceptor => "mit_donor_dit_acceptor",
            Self::DitDonorDitAcceptor => "dit_donor_dit_acceptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidDeiodinationCase {
    #[serde(rename = "outer_ring")]
    OuterRing,
    #[serde(rename = "inner_ring")]
    InnerRing,
}
impl ThyroidDeiodinationCase {
    fn argument(self) -> String {
        match self {
            Self::OuterRing => "outer_ring",
            Self::InnerRing => "inner_ring",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidTransportCase {
    #[serde(rename = "bound")]
    Bound,
    #[serde(rename = "free")]
    Free,
}
impl ThyroidTransportCase {
    fn argument(self) -> String {
        match self {
            Self::Bound => "bound",
            Self::Free => "free",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidEffectsCase {
    #[serde(rename = "development")]
    Development,
    #[serde(rename = "energy")]
    Energy,
    #[serde(rename = "cardiac")]
    Cardiac,
    #[serde(rename = "nervous_system")]
    NervousSystem,
    #[serde(rename = "lipoprotein")]
    Lipoprotein,
    #[serde(rename = "protein")]
    Protein,
}
impl ThyroidEffectsCase {
    fn argument(self) -> String {
        match self {
            Self::Development => "development",
            Self::Energy => "energy",
            Self::Cardiac => "cardiac",
            Self::NervousSystem => "nervous_system",
            Self::Lipoprotein => "lipoprotein",
            Self::Protein => "protein",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidAxisFeedbackCase {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl ThyroidAxisFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidTshActionCase {
    #[serde(rename = "iodide_uptake")]
    IodideUptake,
    #[serde(rename = "hormone_synthesis")]
    HormoneSynthesis,
    #[serde(rename = "hormone_release")]
    HormoneRelease,
    #[serde(rename = "follicular_growth")]
    FollicularGrowth,
}
impl ThyroidTshActionCase {
    fn argument(self) -> String {
        match self {
            Self::IodideUptake => "iodide_uptake",
            Self::HormoneSynthesis => "hormone_synthesis",
            Self::HormoneRelease => "hormone_release",
            Self::FollicularGrowth => "follicular_growth",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThyroidIodineAutoregulationCase {
    #[serde(rename = "acute_excess_iodide")]
    AcuteExcessIodide,
    #[serde(rename = "adapted_escape")]
    AdaptedEscape,
}
impl ThyroidIodineAutoregulationCase {
    fn argument(self) -> String {
        match self {
            Self::AcuteExcessIodide => "acute_excess_iodide",
            Self::AdaptedEscape => "adapted_escape",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumPthFeedbackCase {
    #[serde(rename = "decrease")]
    Decrease,
    #[serde(rename = "increase")]
    Increase,
}
impl CalciumPthFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::Decrease => "decrease",
            Self::Increase => "increase",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumPthTargetsCase {
    #[serde(rename = "renal_calcium")]
    RenalCalcium,
    #[serde(rename = "renal_phosphate")]
    RenalPhosphate,
    #[serde(rename = "renal_1alpha_hydroxylase")]
    Renal1AlphaHydroxylase,
    #[serde(rename = "bone_resorption_signaling")]
    BoneResorptionSignaling,
}
impl CalciumPthTargetsCase {
    fn argument(self) -> String {
        match self {
            Self::RenalCalcium => "renal_calcium",
            Self::RenalPhosphate => "renal_phosphate",
            Self::Renal1AlphaHydroxylase => "renal_1alpha_hydroxylase",
            Self::BoneResorptionSignaling => "bone_resorption_signaling",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumPthBonePatternCase {
    #[serde(rename = "sustained_signal")]
    SustainedSignal,
    #[serde(rename = "intermittent_signal")]
    IntermittentSignal,
}
impl CalciumPthBonePatternCase {
    fn argument(self) -> String {
        match self {
            Self::SustainedSignal => "sustained_signal",
            Self::IntermittentSignal => "intermittent_signal",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumVitdActivationCase {
    #[serde(rename = "cutaneous_precursor")]
    CutaneousPrecursor,
    #[serde(rename = "cholecalciferol")]
    Cholecalciferol,
    #[serde(rename = "25_hydroxyvitamin_d")]
    Value25HydroxyvitaminD,
}
impl CalciumVitdActivationCase {
    fn argument(self) -> String {
        match self {
            Self::CutaneousPrecursor => "cutaneous_precursor",
            Self::Cholecalciferol => "cholecalciferol",
            Self::Value25HydroxyvitaminD => "25_hydroxyvitamin_d",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumCalcitriolTargetsCase {
    #[serde(rename = "intestinal_calcium")]
    IntestinalCalcium,
    #[serde(rename = "intestinal_phosphate")]
    IntestinalPhosphate,
    #[serde(rename = "renal_calcium")]
    RenalCalcium,
    #[serde(rename = "bone")]
    Bone,
}
impl CalciumCalcitriolTargetsCase {
    fn argument(self) -> String {
        match self {
            Self::IntestinalCalcium => "intestinal_calcium",
            Self::IntestinalPhosphate => "intestinal_phosphate",
            Self::RenalCalcium => "renal_calcium",
            Self::Bone => "bone",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumCalcitriolFeedbackCase {
    #[serde(rename = "pth_increase")]
    PthIncrease,
    #[serde(rename = "calcitriol_feedback_increase")]
    CalcitriolFeedbackIncrease,
    #[serde(rename = "low_calcium_related_signal")]
    LowCalciumRelatedSignal,
}
impl CalciumCalcitriolFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::PthIncrease => "pth_increase",
            Self::CalcitriolFeedbackIncrease => "calcitriol_feedback_increase",
            Self::LowCalciumRelatedSignal => "low_calcium_related_signal",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumCalcitoninCase {
    #[serde(rename = "calcium_increase")]
    CalciumIncrease,
    #[serde(rename = "calcitonin_increase")]
    CalcitoninIncrease,
}
impl CalciumCalcitoninCase {
    fn argument(self) -> String {
        match self {
            Self::CalciumIncrease => "calcium_increase",
            Self::CalcitoninIncrease => "calcitonin_increase",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalZoneCase {
    #[serde(rename = "glomerulosa")]
    Glomerulosa,
    #[serde(rename = "fasciculata")]
    Fasciculata,
    #[serde(rename = "reticularis")]
    Reticularis,
    #[serde(rename = "medulla")]
    Medulla,
}
impl AdrenalZoneCase {
    fn argument(self) -> String {
        match self {
            Self::Glomerulosa => "glomerulosa",
            Self::Fasciculata => "fasciculata",
            Self::Reticularis => "reticularis",
            Self::Medulla => "medulla",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalSteroidSynthesisCase {
    #[serde(rename = "mineralocorticoid")]
    Mineralocorticoid,
    #[serde(rename = "glucocorticoid")]
    Glucocorticoid,
    #[serde(rename = "androgen")]
    Androgen,
}
impl AdrenalSteroidSynthesisCase {
    fn argument(self) -> String {
        match self {
            Self::Mineralocorticoid => "mineralocorticoid",
            Self::Glucocorticoid => "glucocorticoid",
            Self::Androgen => "androgen",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalCortisolEffectCase {
    #[serde(rename = "hepatic_glucose")]
    HepaticGlucose,
    #[serde(rename = "peripheral_protein")]
    PeripheralProtein,
    #[serde(rename = "vascular")]
    Vascular,
    #[serde(rename = "immune")]
    Immune,
    #[serde(rename = "stress")]
    Stress,
}
impl AdrenalCortisolEffectCase {
    fn argument(self) -> String {
        match self {
            Self::HepaticGlucose => "hepatic_glucose",
            Self::PeripheralProtein => "peripheral_protein",
            Self::Vascular => "vascular",
            Self::Immune => "immune",
            Self::Stress => "stress",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalHpaFeedbackCase {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl AdrenalHpaFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalAldosteroneActionCase {
    #[serde(rename = "sodium_reabsorption")]
    SodiumReabsorption,
    #[serde(rename = "potassium_secretion")]
    PotassiumSecretion,
}
impl AdrenalAldosteroneActionCase {
    fn argument(self) -> String {
        match self {
            Self::SodiumReabsorption => "sodium_reabsorption",
            Self::PotassiumSecretion => "potassium_secretion",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalAldosteroneControlCase {
    #[serde(rename = "angiotensin_ii_increase")]
    AngiotensinIiIncrease,
    #[serde(rename = "extracellular_potassium_increase")]
    ExtracellularPotassiumIncrease,
    #[serde(rename = "acth_acute_signal")]
    ActhAcuteSignal,
}
impl AdrenalAldosteroneControlCase {
    fn argument(self) -> String {
        match self {
            Self::AngiotensinIiIncrease => "angiotensin_ii_increase",
            Self::ExtracellularPotassiumIncrease => "extracellular_potassium_increase",
            Self::ActhAcuteSignal => "acth_acute_signal",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalMedullaActivationCase {
    #[serde(rename = "sympathetic_preganglionic")]
    SympatheticPreganglionic,
    #[serde(rename = "cortical_cortisol_signal")]
    CorticalCortisolSignal,
}
impl AdrenalMedullaActivationCase {
    fn argument(self) -> String {
        match self {
            Self::SympatheticPreganglionic => "sympathetic_preganglionic",
            Self::CorticalCortisolSignal => "cortical_cortisol_signal",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdrenalStressComparisonCase {
    #[serde(rename = "sympathoadrenal")]
    Sympathoadrenal,
    #[serde(rename = "hpa")]
    Hpa,
}
impl AdrenalStressComparisonCase {
    fn argument(self) -> String {
        match self {
            Self::Sympathoadrenal => "sympathoadrenal",
            Self::Hpa => "hpa",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletCellTypeCase {
    #[serde(rename = "alpha")]
    Alpha,
    #[serde(rename = "beta")]
    Beta,
    #[serde(rename = "delta")]
    Delta,
    #[serde(rename = "pp")]
    Pp,
}
impl IsletCellTypeCase {
    fn argument(self) -> String {
        match self {
            Self::Alpha => "alpha",
            Self::Beta => "beta",
            Self::Delta => "delta",
            Self::Pp => "pp",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletInsulinProcessingCase {
    #[serde(rename = "preproinsulin")]
    Preproinsulin,
    #[serde(rename = "proinsulin")]
    Proinsulin,
}
impl IsletInsulinProcessingCase {
    fn argument(self) -> String {
        match self {
            Self::Preproinsulin => "preproinsulin",
            Self::Proinsulin => "proinsulin",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletInsulinSignalingCase {
    #[serde(rename = "pi3k_akt")]
    Pi3KAkt,
    #[serde(rename = "mapk")]
    Mapk,
}
impl IsletInsulinSignalingCase {
    fn argument(self) -> String {
        match self {
            Self::Pi3KAkt => "pi3k_akt",
            Self::Mapk => "mapk",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletInsulinActionCase {
    #[serde(rename = "muscle_glut4")]
    MuscleGlut4,
    #[serde(rename = "adipose_glut4")]
    AdiposeGlut4,
    #[serde(rename = "hepatic_gluconeogenesis")]
    HepaticGluconeogenesis,
    #[serde(rename = "hepatic_glycogen_synthesis")]
    HepaticGlycogenSynthesis,
    #[serde(rename = "adipose_lipolysis")]
    AdiposeLipolysis,
    #[serde(rename = "protein_synthesis")]
    ProteinSynthesis,
}
impl IsletInsulinActionCase {
    fn argument(self) -> String {
        match self {
            Self::MuscleGlut4 => "muscle_glut4",
            Self::AdiposeGlut4 => "adipose_glut4",
            Self::HepaticGluconeogenesis => "hepatic_gluconeogenesis",
            Self::HepaticGlycogenSynthesis => "hepatic_glycogen_synthesis",
            Self::AdiposeLipolysis => "adipose_lipolysis",
            Self::ProteinSynthesis => "protein_synthesis",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletBetaGlucosePathCase {
    #[serde(rename = "glucose_metabolism")]
    GlucoseMetabolism,
    #[serde(rename = "atp_adp_ratio_increase")]
    AtpAdpRatioIncrease,
    #[serde(rename = "katp_closure")]
    KatpClosure,
    #[serde(rename = "potassium_efflux_decrease")]
    PotassiumEffluxDecrease,
    #[serde(rename = "membrane_depolarization")]
    MembraneDepolarization,
    #[serde(rename = "voltage_gated_calcium_channel_opening")]
    VoltageGatedCalciumChannelOpening,
    #[serde(rename = "calcium_influx")]
    CalciumInflux,
}
impl IsletBetaGlucosePathCase {
    fn argument(self) -> String {
        match self {
            Self::GlucoseMetabolism => "glucose_metabolism",
            Self::AtpAdpRatioIncrease => "atp_adp_ratio_increase",
            Self::KatpClosure => "katp_closure",
            Self::PotassiumEffluxDecrease => "potassium_efflux_decrease",
            Self::MembraneDepolarization => "membrane_depolarization",
            Self::VoltageGatedCalciumChannelOpening => "voltage_gated_calcium_channel_opening",
            Self::CalciumInflux => "calcium_influx",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletBiphasicCase {
    #[serde(rename = "first")]
    First,
    #[serde(rename = "second")]
    Second,
}
impl IsletBiphasicCase {
    fn argument(self) -> String {
        match self {
            Self::First => "first",
            Self::Second => "second",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletInsulinRegulationCase {
    #[serde(rename = "glucose_increase")]
    GlucoseIncrease,
    #[serde(rename = "amino_acid_signal")]
    AminoAcidSignal,
    #[serde(rename = "incretin_with_glucose")]
    IncretinWithGlucose,
    #[serde(rename = "somatostatin")]
    Somatostatin,
    #[serde(rename = "alpha2_adrenergic")]
    Alpha2Adrenergic,
    #[serde(rename = "vagal_cholinergic")]
    VagalCholinergic,
}
impl IsletInsulinRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::GlucoseIncrease => "glucose_increase",
            Self::AminoAcidSignal => "amino_acid_signal",
            Self::IncretinWithGlucose => "incretin_with_glucose",
            Self::Somatostatin => "somatostatin",
            Self::Alpha2Adrenergic => "alpha2_adrenergic",
            Self::VagalCholinergic => "vagal_cholinergic",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletGlucagonActionCase {
    #[serde(rename = "hepatic_glycogenolysis")]
    HepaticGlycogenolysis,
    #[serde(rename = "hepatic_gluconeogenesis")]
    HepaticGluconeogenesis,
    #[serde(rename = "hepatic_glycogen_synthesis")]
    HepaticGlycogenSynthesis,
}
impl IsletGlucagonActionCase {
    fn argument(self) -> String {
        match self {
            Self::HepaticGlycogenolysis => "hepatic_glycogenolysis",
            Self::HepaticGluconeogenesis => "hepatic_gluconeogenesis",
            Self::HepaticGlycogenSynthesis => "hepatic_glycogen_synthesis",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletGlucagonRegulationCase {
    #[serde(rename = "glucose_signal_decrease")]
    GlucoseSignalDecrease,
    #[serde(rename = "glucose_signal_increase")]
    GlucoseSignalIncrease,
    #[serde(rename = "amino_acids")]
    AminoAcids,
    #[serde(rename = "local_insulin_direct")]
    LocalInsulinDirect,
    #[serde(rename = "somatostatin")]
    Somatostatin,
    #[serde(rename = "beta_adrenergic")]
    BetaAdrenergic,
}
impl IsletGlucagonRegulationCase {
    fn argument(self) -> String {
        match self {
            Self::GlucoseSignalDecrease => "glucose_signal_decrease",
            Self::GlucoseSignalIncrease => "glucose_signal_increase",
            Self::AminoAcids => "amino_acids",
            Self::LocalInsulinDirect => "local_insulin_direct",
            Self::Somatostatin => "somatostatin",
            Self::BetaAdrenergic => "beta_adrenergic",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletGlucoseHormoneCase {
    #[serde(rename = "insulin")]
    Insulin,
    #[serde(rename = "glucagon")]
    Glucagon,
    #[serde(rename = "epinephrine")]
    Epinephrine,
    #[serde(rename = "glucocorticoid")]
    Glucocorticoid,
}
impl IsletGlucoseHormoneCase {
    fn argument(self) -> String {
        match self {
            Self::Insulin => "insulin",
            Self::Glucagon => "glucagon",
            Self::Epinephrine => "epinephrine",
            Self::Glucocorticoid => "glucocorticoid",
        }.into()
    }
}

#[derive(Deserialize)]
enum IsletSecretionFeedbackCase {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl IsletSecretionFeedbackCase {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum TissueEicosanoidPathCase {
    #[serde(rename = "membrane_phospholipid")]
    MembranePhospholipid,
    #[serde(rename = "arachidonic_acid_via_cox")]
    ArachidonicAcidViaCox,
    #[serde(rename = "pgh2_via_prostacyclin_synthase")]
    Pgh2ViaProstacyclinSynthase,
    #[serde(rename = "pgh2_via_thromboxane_synthase")]
    Pgh2ViaThromboxaneSynthase,
    #[serde(rename = "pgh2_via_other_synthases")]
    Pgh2ViaOtherSynthases,
}
impl TissueEicosanoidPathCase {
    fn argument(self) -> String {
        match self {
            Self::MembranePhospholipid => "membrane_phospholipid",
            Self::ArachidonicAcidViaCox => "arachidonic_acid_via_cox",
            Self::Pgh2ViaProstacyclinSynthase => "pgh2_via_prostacyclin_synthase",
            Self::Pgh2ViaThromboxaneSynthase => "pgh2_via_thromboxane_synthase",
            Self::Pgh2ViaOtherSynthases => "pgh2_via_other_synthases",
        }.into()
    }
}

#[derive(Deserialize)]
enum TissueAdipokinesCase {
    #[serde(rename = "leptin")]
    Leptin,
    #[serde(rename = "adiponectin")]
    Adiponectin,
}
impl TissueAdipokinesCase {
    fn argument(self) -> String {
        match self {
            Self::Leptin => "leptin",
            Self::Adiponectin => "adiponectin",
        }.into()
    }
}

#[derive(Deserialize)]
enum TissueMusculoskeletalCase {
    #[serde(rename = "myostatin")]
    Myostatin,
    #[serde(rename = "fgf23")]
    Fgf23,
    #[serde(rename = "osteocalcin")]
    Osteocalcin,
}
impl TissueMusculoskeletalCase {
    fn argument(self) -> String {
        match self {
            Self::Myostatin => "myostatin",
            Self::Fgf23 => "fgf23",
            Self::Osteocalcin => "osteocalcin",
        }.into()
    }
}

#[derive(Deserialize)]
enum TissueOrganOriginCase {
    #[serde(rename = "heart")]
    Heart,
    #[serde(rename = "liver")]
    Liver,
    #[serde(rename = "kidney")]
    Kidney,
}
impl TissueOrganOriginCase {
    fn argument(self) -> String {
        match self {
            Self::Heart => "heart",
            Self::Liver => "liver",
            Self::Kidney => "kidney",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralCommunicationInput {
    mode: Option<GeneralCommunicationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralHormoneOriginInput {
    hormone: Option<GeneralHormoneOriginCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralChemicalClassInput {
    kind: Option<GeneralChemicalClassCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralReceptorLocationInput {
    hormone_group: Option<GeneralReceptorLocationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralReceptorSignalInput {
    receptor: Option<GeneralReceptorSignalCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralGproteinInput {
    protein: Option<GeneralGproteinCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralNuclearPathInput {
    stage: Option<GeneralNuclearPathCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralInteractionInput {
    kind: Option<GeneralInteractionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralFeedbackScopeInput {
    kind: Option<GeneralFeedbackScopeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryRouteInput {
    target: Option<PituitaryRouteCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryHypothalamicControlInput {
    regulator: Option<PituitaryHypothalamicControlCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryAnteriorCellInput {
    cell: Option<PituitaryAnteriorCellCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryAxisInput {
    axis: Option<PituitaryAxisCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryGhActionInput {
    pathway: Option<PituitaryGhActionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryGhRegulationInput {
    factor: Option<PituitaryGhRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryPrlRegulationInput {
    input: Option<PituitaryPrlRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryLactationInput {
    hormone: Option<PituitaryLactationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryPosteriorHormoneInput {
    hormone: Option<PituitaryPosteriorHormoneCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryVpReceptorInput {
    receptor: Option<PituitaryVpReceptorCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryVpRegulationInput {
    stimulus: Option<PituitaryVpRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PituitaryOtReflexInput {
    input: Option<PituitaryOtReflexCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PinealMelatoninInput {
    phase: Option<PinealMelatoninCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidFollicularCellInput {
    cell: Option<ThyroidFollicularCellCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidSynthesisInput {
    stage: Option<ThyroidSynthesisCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidCouplingInput {
    pair: Option<ThyroidCouplingCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidDeiodinationInput {
    route: Option<ThyroidDeiodinationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidTransportInput {
    pool: Option<ThyroidTransportCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidEffectsInput {
    system: Option<ThyroidEffectsCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidAxisFeedbackInput {
    thyroid_signal: Option<ThyroidAxisFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidTshActionInput {
    target_process: Option<ThyroidTshActionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidIodineAutoregulationInput {
    state: Option<ThyroidIodineAutoregulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumPthFeedbackInput {
    calcium_signal: Option<CalciumPthFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumPthTargetsInput {
    target: Option<CalciumPthTargetsCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumPthBonePatternInput {
    pattern: Option<CalciumPthBonePatternCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumVitdActivationInput {
    stage: Option<CalciumVitdActivationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumCalcitriolTargetsInput {
    target: Option<CalciumCalcitriolTargetsCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumCalcitriolFeedbackInput {
    factor: Option<CalciumCalcitriolFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalciumCalcitoninInput {
    signal: Option<CalciumCalcitoninCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalZoneInput {
    zone: Option<AdrenalZoneCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalSteroidSynthesisInput {
    branch: Option<AdrenalSteroidSynthesisCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalCortisolEffectInput {
    system: Option<AdrenalCortisolEffectCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalHpaFeedbackInput {
    cortisol_signal: Option<AdrenalHpaFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalAldosteroneActionInput {
    process: Option<AdrenalAldosteroneActionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalAldosteroneControlInput {
    stimulus: Option<AdrenalAldosteroneControlCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalMedullaActivationInput {
    input: Option<AdrenalMedullaActivationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AdrenalStressComparisonInput {
    network: Option<AdrenalStressComparisonCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletCellTypeInput {
    cell: Option<IsletCellTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletInsulinProcessingInput {
    stage: Option<IsletInsulinProcessingCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletInsulinSignalingInput {
    branch: Option<IsletInsulinSignalingCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletInsulinActionInput {
    target: Option<IsletInsulinActionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletBetaGlucosePathInput {
    stage: Option<IsletBetaGlucosePathCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletBiphasicInput {
    phase: Option<IsletBiphasicCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletInsulinRegulationInput {
    factor: Option<IsletInsulinRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletGlucagonActionInput {
    target: Option<IsletGlucagonActionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletGlucagonRegulationInput {
    factor: Option<IsletGlucagonRegulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletGlucoseHormoneInput {
    hormone: Option<IsletGlucoseHormoneCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletSecretionFeedbackInput {
    glucose_signal: Option<IsletSecretionFeedbackCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TissueEicosanoidPathInput {
    stage: Option<TissueEicosanoidPathCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TissueAdipokinesInput {
    hormone: Option<TissueAdipokinesCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TissueMusculoskeletalInput {
    factor: Option<TissueMusculoskeletalCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TissueOrganOriginInput {
    organ: Option<TissueOrganOriginCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralBindingPartitionInput {
    ideal_known_partition: Option<bool>,
    total_arbitrary_units: Option<i64>,
    bound_basis_points: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralSignalGainInput {
    same_counting_model: Option<bool>,
    input_count: Option<i64>,
    output_count: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidNisStoichiometryInput {
    ideal_two_na_one_i_cycle: Option<bool>,
    cycles: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThyroidIodineBookkeepingInput {
    ideal_molecular_count: Option<bool>,
    t3_count: Option<i64>,
    t4_count: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct IsletCPeptideCountInput {
    complete_ideal_processing: Option<bool>,
    proinsulin_count: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "endocrine.general.communication" => {
            let v: GeneralCommunicationInput = serde_json::from_str(input)?;
            vec![v.mode.map(GeneralCommunicationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.hormone_origin" => {
            let v: GeneralHormoneOriginInput = serde_json::from_str(input)?;
            vec![v.hormone.map(GeneralHormoneOriginCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.chemical_class" => {
            let v: GeneralChemicalClassInput = serde_json::from_str(input)?;
            vec![v.kind.map(GeneralChemicalClassCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.receptor_location" => {
            let v: GeneralReceptorLocationInput = serde_json::from_str(input)?;
            vec![v.hormone_group.map(GeneralReceptorLocationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.receptor_signal" => {
            let v: GeneralReceptorSignalInput = serde_json::from_str(input)?;
            vec![v.receptor.map(GeneralReceptorSignalCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.gprotein" => {
            let v: GeneralGproteinInput = serde_json::from_str(input)?;
            vec![v.protein.map(GeneralGproteinCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.nuclear_path" => {
            let v: GeneralNuclearPathInput = serde_json::from_str(input)?;
            vec![v.stage.map(GeneralNuclearPathCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.interaction" => {
            let v: GeneralInteractionInput = serde_json::from_str(input)?;
            vec![v.kind.map(GeneralInteractionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.feedback_scope" => {
            let v: GeneralFeedbackScopeInput = serde_json::from_str(input)?;
            vec![v.kind.map(GeneralFeedbackScopeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.route" => {
            let v: PituitaryRouteInput = serde_json::from_str(input)?;
            vec![v.target.map(PituitaryRouteCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.hypothalamic_control" => {
            let v: PituitaryHypothalamicControlInput = serde_json::from_str(input)?;
            vec![v.regulator.map(PituitaryHypothalamicControlCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.anterior_cell" => {
            let v: PituitaryAnteriorCellInput = serde_json::from_str(input)?;
            vec![v.cell.map(PituitaryAnteriorCellCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.axis" => {
            let v: PituitaryAxisInput = serde_json::from_str(input)?;
            vec![v.axis.map(PituitaryAxisCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.gh_action" => {
            let v: PituitaryGhActionInput = serde_json::from_str(input)?;
            vec![v.pathway.map(PituitaryGhActionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.gh_regulation" => {
            let v: PituitaryGhRegulationInput = serde_json::from_str(input)?;
            vec![v.factor.map(PituitaryGhRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.prl_regulation" => {
            let v: PituitaryPrlRegulationInput = serde_json::from_str(input)?;
            vec![v.input.map(PituitaryPrlRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.lactation" => {
            let v: PituitaryLactationInput = serde_json::from_str(input)?;
            vec![v.hormone.map(PituitaryLactationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.posterior_hormone" => {
            let v: PituitaryPosteriorHormoneInput = serde_json::from_str(input)?;
            vec![v.hormone.map(PituitaryPosteriorHormoneCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.vp_receptor" => {
            let v: PituitaryVpReceptorInput = serde_json::from_str(input)?;
            vec![v.receptor.map(PituitaryVpReceptorCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.vp_regulation" => {
            let v: PituitaryVpRegulationInput = serde_json::from_str(input)?;
            vec![v.stimulus.map(PituitaryVpRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pituitary.ot_reflex" => {
            let v: PituitaryOtReflexInput = serde_json::from_str(input)?;
            vec![v.input.map(PituitaryOtReflexCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.pineal.melatonin" => {
            let v: PinealMelatoninInput = serde_json::from_str(input)?;
            vec![v.phase.map(PinealMelatoninCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.follicular_cell" => {
            let v: ThyroidFollicularCellInput = serde_json::from_str(input)?;
            vec![v.cell.map(ThyroidFollicularCellCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.synthesis" => {
            let v: ThyroidSynthesisInput = serde_json::from_str(input)?;
            vec![v.stage.map(ThyroidSynthesisCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.coupling" => {
            let v: ThyroidCouplingInput = serde_json::from_str(input)?;
            vec![v.pair.map(ThyroidCouplingCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.deiodination" => {
            let v: ThyroidDeiodinationInput = serde_json::from_str(input)?;
            vec![v.route.map(ThyroidDeiodinationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.transport" => {
            let v: ThyroidTransportInput = serde_json::from_str(input)?;
            vec![v.pool.map(ThyroidTransportCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.effects" => {
            let v: ThyroidEffectsInput = serde_json::from_str(input)?;
            vec![v.system.map(ThyroidEffectsCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.axis_feedback" => {
            let v: ThyroidAxisFeedbackInput = serde_json::from_str(input)?;
            vec![v.thyroid_signal.map(ThyroidAxisFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.tsh_action" => {
            let v: ThyroidTshActionInput = serde_json::from_str(input)?;
            vec![v.target_process.map(ThyroidTshActionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.thyroid.iodine_autoregulation" => {
            let v: ThyroidIodineAutoregulationInput = serde_json::from_str(input)?;
            vec![v.state.map(ThyroidIodineAutoregulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.pth_feedback" => {
            let v: CalciumPthFeedbackInput = serde_json::from_str(input)?;
            vec![v.calcium_signal.map(CalciumPthFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.pth_targets" => {
            let v: CalciumPthTargetsInput = serde_json::from_str(input)?;
            vec![v.target.map(CalciumPthTargetsCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.pth_bone_pattern" => {
            let v: CalciumPthBonePatternInput = serde_json::from_str(input)?;
            vec![v.pattern.map(CalciumPthBonePatternCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.vitd_activation" => {
            let v: CalciumVitdActivationInput = serde_json::from_str(input)?;
            vec![v.stage.map(CalciumVitdActivationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.calcitriol_targets" => {
            let v: CalciumCalcitriolTargetsInput = serde_json::from_str(input)?;
            vec![v.target.map(CalciumCalcitriolTargetsCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.calcitriol_feedback" => {
            let v: CalciumCalcitriolFeedbackInput = serde_json::from_str(input)?;
            vec![v.factor.map(CalciumCalcitriolFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.calcium.calcitonin" => {
            let v: CalciumCalcitoninInput = serde_json::from_str(input)?;
            vec![v.signal.map(CalciumCalcitoninCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.zone" => {
            let v: AdrenalZoneInput = serde_json::from_str(input)?;
            vec![v.zone.map(AdrenalZoneCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.steroid_synthesis" => {
            let v: AdrenalSteroidSynthesisInput = serde_json::from_str(input)?;
            vec![v.branch.map(AdrenalSteroidSynthesisCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.cortisol_effect" => {
            let v: AdrenalCortisolEffectInput = serde_json::from_str(input)?;
            vec![v.system.map(AdrenalCortisolEffectCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.hpa_feedback" => {
            let v: AdrenalHpaFeedbackInput = serde_json::from_str(input)?;
            vec![v.cortisol_signal.map(AdrenalHpaFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.aldosterone_action" => {
            let v: AdrenalAldosteroneActionInput = serde_json::from_str(input)?;
            vec![v.process.map(AdrenalAldosteroneActionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.aldosterone_control" => {
            let v: AdrenalAldosteroneControlInput = serde_json::from_str(input)?;
            vec![v.stimulus.map(AdrenalAldosteroneControlCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.medulla_activation" => {
            let v: AdrenalMedullaActivationInput = serde_json::from_str(input)?;
            vec![v.input.map(AdrenalMedullaActivationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.adrenal.stress_comparison" => {
            let v: AdrenalStressComparisonInput = serde_json::from_str(input)?;
            vec![v.network.map(AdrenalStressComparisonCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.cell_type" => {
            let v: IsletCellTypeInput = serde_json::from_str(input)?;
            vec![v.cell.map(IsletCellTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.insulin_processing" => {
            let v: IsletInsulinProcessingInput = serde_json::from_str(input)?;
            vec![v.stage.map(IsletInsulinProcessingCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.insulin_signaling" => {
            let v: IsletInsulinSignalingInput = serde_json::from_str(input)?;
            vec![v.branch.map(IsletInsulinSignalingCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.insulin_action" => {
            let v: IsletInsulinActionInput = serde_json::from_str(input)?;
            vec![v.target.map(IsletInsulinActionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.beta_glucose_path" => {
            let v: IsletBetaGlucosePathInput = serde_json::from_str(input)?;
            vec![v.stage.map(IsletBetaGlucosePathCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.biphasic" => {
            let v: IsletBiphasicInput = serde_json::from_str(input)?;
            vec![v.phase.map(IsletBiphasicCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.insulin_regulation" => {
            let v: IsletInsulinRegulationInput = serde_json::from_str(input)?;
            vec![v.factor.map(IsletInsulinRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.glucagon_action" => {
            let v: IsletGlucagonActionInput = serde_json::from_str(input)?;
            vec![v.target.map(IsletGlucagonActionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.glucagon_regulation" => {
            let v: IsletGlucagonRegulationInput = serde_json::from_str(input)?;
            vec![v.factor.map(IsletGlucagonRegulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.glucose_hormone" => {
            let v: IsletGlucoseHormoneInput = serde_json::from_str(input)?;
            vec![v.hormone.map(IsletGlucoseHormoneCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.islet.secretion_feedback" => {
            let v: IsletSecretionFeedbackInput = serde_json::from_str(input)?;
            vec![v.glucose_signal.map(IsletSecretionFeedbackCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.tissue.eicosanoid_path" => {
            let v: TissueEicosanoidPathInput = serde_json::from_str(input)?;
            vec![v.stage.map(TissueEicosanoidPathCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.tissue.adipokines" => {
            let v: TissueAdipokinesInput = serde_json::from_str(input)?;
            vec![v.hormone.map(TissueAdipokinesCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.tissue.musculoskeletal" => {
            let v: TissueMusculoskeletalInput = serde_json::from_str(input)?;
            vec![v.factor.map(TissueMusculoskeletalCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.tissue.organ_origin" => {
            let v: TissueOrganOriginInput = serde_json::from_str(input)?;
            vec![v.organ.map(TissueOrganOriginCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "endocrine.general.binding_partition" => {
            let v: GeneralBindingPartitionInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_known_partition),
                 arg(v.total_arbitrary_units),
                 arg(v.bound_basis_points)]
        }
        "endocrine.general.signal_gain" => {
            let v: GeneralSignalGainInput = serde_json::from_str(input)?;
            vec![arg(v.same_counting_model),
                 arg(v.input_count),
                 arg(v.output_count)]
        }
        "endocrine.thyroid.nis_stoichiometry" => {
            let v: ThyroidNisStoichiometryInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_two_na_one_i_cycle),
                 arg(v.cycles)]
        }
        "endocrine.thyroid.iodine_bookkeeping" => {
            let v: ThyroidIodineBookkeepingInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_molecular_count),
                 arg(v.t3_count),
                 arg(v.t4_count)]
        }
        "endocrine.islet.c_peptide_count" => {
            let v: IsletCPeptideCountInput = serde_json::from_str(input)?;
            vec![arg(v.complete_ideal_processing),
                 arg(v.proinsulin_count)]
        }
        _ => return Err("unknown endocrine rule".into()),
    };
    Ok(args)
}
