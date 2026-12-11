use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum NephronType {
    #[serde(rename = "cortical")]
    Cortical,
    #[serde(rename = "juxtamedullary")]
    Juxtamedullary,
}
impl NephronType {
    fn argument(self) -> String {
        match self {
            Self::Cortical => "cortical",
            Self::Juxtamedullary => "juxtamedullary",
        }.into()
    }
}

#[derive(Deserialize)]
enum JgaCell {
    #[serde(rename = "granular")]
    Granular,
    #[serde(rename = "macula_densa")]
    MaculaDensa,
    #[serde(rename = "extraglomerular_mesangial")]
    ExtraglomerularMesangial,
}
impl JgaCell {
    fn argument(self) -> String {
        match self {
            Self::Granular => "granular",
            Self::MaculaDensa => "macula_densa",
            Self::ExtraglomerularMesangial => "extraglomerular_mesangial",
        }.into()
    }
}

#[derive(Deserialize)]
enum FilterLayer {
    #[serde(rename = "endothelium")]
    Endothelium,
    #[serde(rename = "basement_membrane")]
    BasementMembrane,
    #[serde(rename = "podocyte")]
    Podocyte,
}
impl FilterLayer {
    fn argument(self) -> String {
        match self {
            Self::Endothelium => "endothelium",
            Self::BasementMembrane => "basement_membrane",
            Self::Podocyte => "podocyte",
        }.into()
    }
}

#[derive(Deserialize)]
enum PressureChange {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl PressureChange {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum MaculaSignal {
    #[serde(rename = "low_nacl_delivery")]
    LowNaclDelivery,
    #[serde(rename = "high_nacl_delivery")]
    HighNaclDelivery,
}
impl MaculaSignal {
    fn argument(self) -> String {
        match self {
            Self::LowNaclDelivery => "low_nacl_delivery",
            Self::HighNaclDelivery => "high_nacl_delivery",
        }.into()
    }
}

#[derive(Deserialize)]
enum FiltrationFactor {
    #[serde(rename = "glomerular_pressure_increase")]
    GlomerularPressureIncrease,
    #[serde(rename = "capsular_pressure_increase")]
    CapsularPressureIncrease,
    #[serde(rename = "plasma_oncotic_pressure_increase")]
    PlasmaOncoticPressureIncrease,
    #[serde(rename = "kf_decrease")]
    KfDecrease,
    #[serde(rename = "afferent_constriction")]
    AfferentConstriction,
    #[serde(rename = "moderate_efferent_constriction")]
    ModerateEfferentConstriction,
    #[serde(rename = "plasma_flow_increase")]
    PlasmaFlowIncrease,
}
impl FiltrationFactor {
    fn argument(self) -> String {
        match self {
            Self::GlomerularPressureIncrease => "glomerular_pressure_increase",
            Self::CapsularPressureIncrease => "capsular_pressure_increase",
            Self::PlasmaOncoticPressureIncrease => "plasma_oncotic_pressure_increase",
            Self::KfDecrease => "kf_decrease",
            Self::AfferentConstriction => "afferent_constriction",
            Self::ModerateEfferentConstriction => "moderate_efferent_constriction",
            Self::PlasmaFlowIncrease => "plasma_flow_increase",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransportPath {
    #[serde(rename = "primary_active")]
    PrimaryActive,
    #[serde(rename = "secondary_active")]
    SecondaryActive,
    #[serde(rename = "passive_solute")]
    PassiveSolute,
    #[serde(rename = "water")]
    Water,
    #[serde(rename = "protein_endocytosis")]
    ProteinEndocytosis,
}
impl TransportPath {
    fn argument(self) -> String {
        match self {
            Self::PrimaryActive => "primary_active",
            Self::SecondaryActive => "secondary_active",
            Self::PassiveSolute => "passive_solute",
            Self::Water => "water",
            Self::ProteinEndocytosis => "protein_endocytosis",
        }.into()
    }
}

#[derive(Deserialize)]
enum ProximalRegion {
    #[serde(rename = "early")]
    Early,
    #[serde(rename = "late")]
    Late,
}
impl ProximalRegion {
    fn argument(self) -> String {
        match self {
            Self::Early => "early",
            Self::Late => "late",
        }.into()
    }
}

#[derive(Deserialize)]
enum Segment {
    #[serde(rename = "proximal")]
    Proximal,
    #[serde(rename = "thin_descending")]
    ThinDescending,
    #[serde(rename = "thin_ascending")]
    ThinAscending,
    #[serde(rename = "thick_ascending")]
    ThickAscending,
    #[serde(rename = "early_distal")]
    EarlyDistal,
    #[serde(rename = "cortical_outer_medullary_collecting")]
    CorticalOuterMedullaryCollecting,
    #[serde(rename = "inner_medullary_collecting")]
    InnerMedullaryCollecting,
}
impl Segment {
    fn argument(self) -> String {
        match self {
            Self::Proximal => "proximal",
            Self::ThinDescending => "thin_descending",
            Self::ThinAscending => "thin_ascending",
            Self::ThickAscending => "thick_ascending",
            Self::EarlyDistal => "early_distal",
            Self::CorticalOuterMedullaryCollecting => "cortical_outer_medullary_collecting",
            Self::InnerMedullaryCollecting => "inner_medullary_collecting",
        }.into()
    }
}

#[derive(Deserialize)]
enum Transporter {
    #[serde(rename = "nhe")]
    Nhe,
    #[serde(rename = "aqp1")]
    Aqp1,
    #[serde(rename = "nkcc2")]
    Nkcc2,
    #[serde(rename = "ncc")]
    Ncc,
    #[serde(rename = "enac")]
    Enac,
    #[serde(rename = "romk")]
    Romk,
    #[serde(rename = "aqp2")]
    Aqp2,
    #[serde(rename = "aqp3_4")]
    Aqp34,
    #[serde(rename = "na_k_atpase")]
    NaKAtpase,
    #[serde(rename = "h_atpase")]
    HAtpase,
    #[serde(rename = "h_k_atpase")]
    HKAtpase,
}
impl Transporter {
    fn argument(self) -> String {
        match self {
            Self::Nhe => "nhe",
            Self::Aqp1 => "aqp1",
            Self::Nkcc2 => "nkcc2",
            Self::Ncc => "ncc",
            Self::Enac => "enac",
            Self::Romk => "romk",
            Self::Aqp2 => "aqp2",
            Self::Aqp34 => "aqp3_4",
            Self::NaKAtpase => "na_k_atpase",
            Self::HAtpase => "h_atpase",
            Self::HKAtpase => "h_k_atpase",
        }.into()
    }
}

#[derive(Deserialize)]
enum CollectingCell {
    #[serde(rename = "principal")]
    Principal,
    #[serde(rename = "type_a_intercalated")]
    TypeAIntercalated,
}
impl CollectingCell {
    fn argument(self) -> String {
        match self {
            Self::Principal => "principal",
            Self::TypeAIntercalated => "type_a_intercalated",
        }.into()
    }
}

#[derive(Deserialize)]
enum GlucoseRegion {
    #[serde(rename = "s1_s2")]
    S1S2,
    #[serde(rename = "s3")]
    S3,
}
impl GlucoseRegion {
    fn argument(self) -> String {
        match self {
            Self::S1S2 => "s1_s2",
            Self::S3 => "s3",
        }.into()
    }
}

#[derive(Deserialize)]
enum AcidStep {
    #[serde(rename = "apical_h_secretion")]
    ApicalHSecretion,
    #[serde(rename = "luminal_bicarbonate_conversion")]
    LuminalBicarbonateConversion,
    #[serde(rename = "co2_diffusion")]
    Co2Diffusion,
    #[serde(rename = "intracellular_reaction")]
    IntracellularReaction,
    #[serde(rename = "basolateral_bicarbonate_exit")]
    BasolateralBicarbonateExit,
}
impl AcidStep {
    fn argument(self) -> String {
        match self {
            Self::ApicalHSecretion => "apical_h_secretion",
            Self::LuminalBicarbonateConversion => "luminal_bicarbonate_conversion",
            Self::Co2Diffusion => "co2_diffusion",
            Self::IntracellularReaction => "intracellular_reaction",
            Self::BasolateralBicarbonateExit => "basolateral_bicarbonate_exit",
        }.into()
    }
}

#[derive(Deserialize)]
enum AcidBuffer {
    #[serde(rename = "bicarbonate")]
    Bicarbonate,
    #[serde(rename = "phosphate")]
    Phosphate,
    #[serde(rename = "ammonia")]
    Ammonia,
}
impl AcidBuffer {
    fn argument(self) -> String {
        match self {
            Self::Bicarbonate => "bicarbonate",
            Self::Phosphate => "phosphate",
            Self::Ammonia => "ammonia",
        }.into()
    }
}

#[derive(Deserialize)]
enum KFactor {
    #[serde(rename = "higher_distal_flow")]
    HigherDistalFlow,
    #[serde(rename = "more_negative_lumen")]
    MoreNegativeLumen,
    #[serde(rename = "enac_inhibition")]
    EnacInhibition,
    #[serde(rename = "aldosterone_increase")]
    AldosteroneIncrease,
}
impl KFactor {
    fn argument(self) -> String {
        match self {
            Self::HigherDistalFlow => "higher_distal_flow",
            Self::MoreNegativeLumen => "more_negative_lumen",
            Self::EnacInhibition => "enac_inhibition",
            Self::AldosteroneIncrease => "aldosterone_increase",
        }.into()
    }
}

#[derive(Deserialize)]
enum UreaStage {
    #[serde(rename = "inner_collecting_lumen")]
    InnerCollectingLumen,
    #[serde(rename = "inner_medullary_interstitium")]
    InnerMedullaryInterstitium,
    #[serde(rename = "thin_descending_lumen")]
    ThinDescendingLumen,
}
impl UreaStage {
    fn argument(self) -> String {
        match self {
            Self::InnerCollectingLumen => "inner_collecting_lumen",
            Self::InnerMedullaryInterstitium => "inner_medullary_interstitium",
            Self::ThinDescendingLumen => "thin_descending_lumen",
        }.into()
    }
}

#[derive(Deserialize)]
enum InhibitionTarget {
    #[serde(rename = "nkcc2")]
    Nkcc2,
    #[serde(rename = "ncc")]
    Ncc,
    #[serde(rename = "enac")]
    Enac,
    #[serde(rename = "carbonic_anhydrase")]
    CarbonicAnhydrase,
    #[serde(rename = "sglt2")]
    Sglt2,
}
impl InhibitionTarget {
    fn argument(self) -> String {
        match self {
            Self::Nkcc2 => "nkcc2",
            Self::Ncc => "ncc",
            Self::Enac => "enac",
            Self::CarbonicAnhydrase => "carbonic_anhydrase",
            Self::Sglt2 => "sglt2",
        }.into()
    }
}

#[derive(Deserialize)]
enum CountercurrentSystem {
    #[serde(rename = "loop_of_henle")]
    LoopOfHenle,
    #[serde(rename = "vasa_recta")]
    VasaRecta,
    #[serde(rename = "urea_recycling")]
    UreaRecycling,
    #[serde(rename = "collecting_duct")]
    CollectingDuct,
}
impl CountercurrentSystem {
    fn argument(self) -> String {
        match self {
            Self::LoopOfHenle => "loop_of_henle",
            Self::VasaRecta => "vasa_recta",
            Self::UreaRecycling => "urea_recycling",
            Self::CollectingDuct => "collecting_duct",
        }.into()
    }
}

#[derive(Deserialize)]
enum VasaLimb {
    #[serde(rename = "descending")]
    Descending,
    #[serde(rename = "ascending")]
    Ascending,
}
impl VasaLimb {
    fn argument(self) -> String {
        match self {
            Self::Descending => "descending",
            Self::Ascending => "ascending",
        }.into()
    }
}

#[derive(Deserialize)]
enum GradientFactor {
    #[serde(rename = "nkcc2_impairment")]
    Nkcc2Impairment,
    #[serde(rename = "less_urea_recycling")]
    LessUreaRecycling,
    #[serde(rename = "excess_medullary_blood_flow")]
    ExcessMedullaryBloodFlow,
    #[serde(rename = "markedly_reduced_medullary_oxygen_delivery")]
    MarkedlyReducedMedullaryOxygenDelivery,
    #[serde(rename = "long_loop_intact")]
    LongLoopIntact,
}
impl GradientFactor {
    fn argument(self) -> String {
        match self {
            Self::Nkcc2Impairment => "nkcc2_impairment",
            Self::LessUreaRecycling => "less_urea_recycling",
            Self::ExcessMedullaryBloodFlow => "excess_medullary_blood_flow",
            Self::MarkedlyReducedMedullaryOxygenDelivery => "markedly_reduced_medullary_oxygen_delivery",
            Self::LongLoopIntact => "long_loop_intact",
        }.into()
    }
}

#[derive(Deserialize)]
enum SympatheticTarget {
    #[serde(rename = "renal_vascular_smooth_muscle")]
    RenalVascularSmoothMuscle,
    #[serde(rename = "granular_cell")]
    GranularCell,
    #[serde(rename = "proximal_tubule")]
    ProximalTubule,
}
impl SympatheticTarget {
    fn argument(self) -> String {
        match self {
            Self::RenalVascularSmoothMuscle => "renal_vascular_smooth_muscle",
            Self::GranularCell => "granular_cell",
            Self::ProximalTubule => "proximal_tubule",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdhReceptor {
    #[serde(rename = "v1")]
    V1,
    #[serde(rename = "v2")]
    V2,
}
impl AdhReceptor {
    fn argument(self) -> String {
        match self {
            Self::V1 => "v1",
            Self::V2 => "v2",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdhSignal {
    #[serde(rename = "effective_osmolality_increase")]
    EffectiveOsmolalityIncrease,
    #[serde(rename = "effective_osmolality_decrease")]
    EffectiveOsmolalityDecrease,
    #[serde(rename = "effective_circulating_volume_decrease")]
    EffectiveCirculatingVolumeDecrease,
    #[serde(rename = "effective_circulating_volume_increase")]
    EffectiveCirculatingVolumeIncrease,
    #[serde(rename = "nausea")]
    Nausea,
}
impl AdhSignal {
    fn argument(self) -> String {
        match self {
            Self::EffectiveOsmolalityIncrease => "effective_osmolality_increase",
            Self::EffectiveOsmolalityDecrease => "effective_osmolality_decrease",
            Self::EffectiveCirculatingVolumeDecrease => "effective_circulating_volume_decrease",
            Self::EffectiveCirculatingVolumeIncrease => "effective_circulating_volume_increase",
            Self::Nausea => "nausea",
        }.into()
    }
}

#[derive(Deserialize)]
enum RaasStep {
    #[serde(rename = "angiotensinogen_to_i")]
    AngiotensinogenToI,
    #[serde(rename = "angiotensin_i_to_ii")]
    AngiotensinIToIi,
    #[serde(rename = "adrenal_response")]
    AdrenalResponse,
}
impl RaasStep {
    fn argument(self) -> String {
        match self {
            Self::AngiotensinogenToI => "angiotensinogen_to_i",
            Self::AngiotensinIToIi => "angiotensin_i_to_ii",
            Self::AdrenalResponse => "adrenal_response",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReninTrigger {
    #[serde(rename = "low_renal_perfusion")]
    LowRenalPerfusion,
    #[serde(rename = "low_macula_nacl")]
    LowMaculaNacl,
    #[serde(rename = "beta_sympathetic")]
    BetaSympathetic,
    #[serde(rename = "angiotensin_ii_feedback")]
    AngiotensinIiFeedback,
}
impl ReninTrigger {
    fn argument(self) -> String {
        match self {
            Self::LowRenalPerfusion => "low_renal_perfusion",
            Self::LowMaculaNacl => "low_macula_nacl",
            Self::BetaSympathetic => "beta_sympathetic",
            Self::AngiotensinIiFeedback => "angiotensin_ii_feedback",
        }.into()
    }
}

#[derive(Deserialize)]
enum AngiiEffect {
    #[serde(rename = "proximal_tubule")]
    ProximalTubule,
    #[serde(rename = "physiologic_lower_concentration")]
    PhysiologicLowerConcentration,
    #[serde(rename = "high_concentration")]
    HighConcentration,
    #[serde(rename = "adrenal_cortex")]
    AdrenalCortex,
}
impl AngiiEffect {
    fn argument(self) -> String {
        match self {
            Self::ProximalTubule => "proximal_tubule",
            Self::PhysiologicLowerConcentration => "physiologic_lower_concentration",
            Self::HighConcentration => "high_concentration",
            Self::AdrenalCortex => "adrenal_cortex",
        }.into()
    }
}

#[derive(Deserialize)]
enum AldoTarget {
    #[serde(rename = "enac")]
    Enac,
    #[serde(rename = "na_k_atpase")]
    NaKAtpase,
    #[serde(rename = "metabolic_enzymes")]
    MetabolicEnzymes,
    #[serde(rename = "distal_potassium")]
    DistalPotassium,
}
impl AldoTarget {
    fn argument(self) -> String {
        match self {
            Self::Enac => "enac",
            Self::NaKAtpase => "na_k_atpase",
            Self::MetabolicEnzymes => "metabolic_enzymes",
            Self::DistalPotassium => "distal_potassium",
        }.into()
    }
}

#[derive(Deserialize)]
enum AnpTarget {
    #[serde(rename = "glomerulus")]
    Glomerulus,
    #[serde(rename = "collecting_duct")]
    CollectingDuct,
    #[serde(rename = "renin")]
    Renin,
    #[serde(rename = "aldosterone")]
    Aldosterone,
    #[serde(rename = "adh")]
    Adh,
}
impl AnpTarget {
    fn argument(self) -> String {
        match self {
            Self::Glomerulus => "glomerulus",
            Self::CollectingDuct => "collecting_duct",
            Self::Renin => "renin",
            Self::Aldosterone => "aldosterone",
            Self::Adh => "adh",
        }.into()
    }
}

#[derive(Deserialize)]
enum LocalMediator {
    #[serde(rename = "no")]
    No,
    #[serde(rename = "pge2")]
    Pge2,
    #[serde(rename = "pgi2")]
    Pgi2,
    #[serde(rename = "bradykinin")]
    Bradykinin,
    #[serde(rename = "adenosine")]
    Adenosine,
}
impl LocalMediator {
    fn argument(self) -> String {
        match self {
            Self::No => "no",
            Self::Pge2 => "pge2",
            Self::Pgi2 => "pgi2",
            Self::Bradykinin => "bradykinin",
            Self::Adenosine => "adenosine",
        }.into()
    }
}

#[derive(Deserialize)]
enum HomeostaticSignal {
    #[serde(rename = "plasma_K_increase")]
    PlasmaKIncrease,
    #[serde(rename = "plasma_Ca_decrease")]
    PlasmaCaDecrease,
    #[serde(rename = "pth_increase")]
    PthIncrease,
    #[serde(rename = "sustained_acid_load")]
    SustainedAcidLoad,
}
impl HomeostaticSignal {
    fn argument(self) -> String {
        match self {
            Self::PlasmaKIncrease => "plasma_K_increase",
            Self::PlasmaCaDecrease => "plasma_Ca_decrease",
            Self::PthIncrease => "pth_increase",
            Self::SustainedAcidLoad => "sustained_acid_load",
        }.into()
    }
}

#[derive(Deserialize)]
enum ClearanceMarker {
    #[serde(rename = "inulin")]
    Inulin,
    #[serde(rename = "creatinine")]
    Creatinine,
    #[serde(rename = "pah")]
    Pah,
}
impl ClearanceMarker {
    fn argument(self) -> String {
        match self {
            Self::Inulin => "inulin",
            Self::Creatinine => "creatinine",
            Self::Pah => "pah",
        }.into()
    }
}

#[derive(Deserialize)]
enum BladderNerve {
    #[serde(rename = "pelvic")]
    Pelvic,
    #[serde(rename = "hypogastric")]
    Hypogastric,
    #[serde(rename = "pudendal")]
    Pudendal,
}
impl BladderNerve {
    fn argument(self) -> String {
        match self {
            Self::Pelvic => "pelvic",
            Self::Hypogastric => "hypogastric",
            Self::Pudendal => "pudendal",
        }.into()
    }
}

#[derive(Deserialize)]
enum BladderPhase {
    #[serde(rename = "storage")]
    Storage,
    #[serde(rename = "voiding")]
    Voiding,
}
impl BladderPhase {
    fn argument(self) -> String {
        match self {
            Self::Storage => "storage",
            Self::Voiding => "voiding",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReflexStep {
    #[serde(rename = "wall_stretch")]
    WallStretch,
    #[serde(rename = "pelvic_afferent")]
    PelvicAfferent,
    #[serde(rename = "sacral_and_higher_centers")]
    SacralAndHigherCenters,
    #[serde(rename = "pelvic_efferent_and_outlet_coordination")]
    PelvicEfferentAndOutletCoordination,
    #[serde(rename = "urethral_flow")]
    UrethralFlow,
}
impl ReflexStep {
    fn argument(self) -> String {
        match self {
            Self::WallStretch => "wall_stretch",
            Self::PelvicAfferent => "pelvic_afferent",
            Self::SacralAndHigherCenters => "sacral_and_higher_centers",
            Self::PelvicEfferentAndOutletCoordination => "pelvic_efferent_and_outlet_coordination",
            Self::UrethralFlow => "urethral_flow",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AnatomyNephronTypeInput {
    kind: Option<NephronType>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AnatomyJgaInput {
    cell: Option<JgaCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AnatomyFilterLayerInput {
    layer: Option<FilterLayer>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationMyogenicInput {
    change: Option<PressureChange>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationTgfInput {
    signal: Option<MaculaSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationFactorInput {
    factor: Option<FiltrationFactor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleTransportPathInput {
    path: Option<TransportPath>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleProximalRegionInput {
    region: Option<ProximalRegion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleSegmentProfileInput {
    segment: Option<Segment>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleTransporterSiteInput {
    transporter: Option<Transporter>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleCollectingCellInput {
    cell: Option<CollectingCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleGlucoseSiteInput {
    region: Option<GlucoseRegion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleAcidStepInput {
    step: Option<AcidStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleAcidBufferInput {
    buffer: Option<AcidBuffer>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleKSecretionInput {
    factor: Option<KFactor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleUreaRecyclingInput {
    stage: Option<UreaStage>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleInhibitionSiteInput {
    target: Option<InhibitionTarget>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConcentrationCountercurrentInput {
    system: Option<CountercurrentSystem>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConcentrationVasaRectaInput {
    limb: Option<VasaLimb>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConcentrationGradientFactorInput {
    factor: Option<GradientFactor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationSympatheticInput {
    target: Option<SympatheticTarget>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationAdhReceptorInput {
    receptor: Option<AdhReceptor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationAdhSignalInput {
    signal: Option<AdhSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationRaasStepInput {
    step: Option<RaasStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationReninTriggerInput {
    trigger: Option<ReninTrigger>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationAngiotensinInput {
    context: Option<AngiiEffect>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationAldosteroneInput {
    target: Option<AldoTarget>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationAnpInput {
    target: Option<AnpTarget>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationLocalMediatorInput {
    mediator: Option<LocalMediator>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationHomeostasisInput {
    signal: Option<HomeostaticSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceMarkerInput {
    marker: Option<ClearanceMarker>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MicturitionNerveInput {
    nerve: Option<BladderNerve>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MicturitionPhaseInput {
    phase: Option<BladderPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MicturitionReflexStepInput {
    step: Option<ReflexStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationEfpInput {
    same_local_starling_model: Option<bool>,
    capillary_mmmhg: Option<i64>,
    capsular_oncotic_mmmhg: Option<i64>,
    plasma_oncotic_mmmhg: Option<i64>,
    capsular_mmmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationGfrKfInput {
    mean_efp_kf_model: Option<bool>,
    kf_ul_min_mmhg: Option<i64>,
    mean_efp_mmmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationFfInput {
    same_renal_interval: Option<bool>,
    gfr_ml_min: Option<i64>,
    rpf_ml_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationVolumeIntervalInput {
    constant_gfr_model: Option<bool>,
    gfr_ml_min: Option<i64>,
    duration_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FiltrationRpfInput {
    same_flow_hematocrit_model: Option<bool>,
    rbf_ml_min: Option<i64>,
    hematocrit_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleExcretionBalanceInput {
    steady_mass_balance: Option<bool>,
    filtered_ug_min: Option<i64>,
    reabsorbed_ug_min: Option<i64>,
    secreted_ug_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleFilteredLoadInput {
    freely_filterable_solute: Option<bool>,
    gfr_ml_min: Option<i64>,
    plasma_ug_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleGlucoseTmInput {
    ideal_saturation_no_splay: Option<bool>,
    filtered_ug_min: Option<i64>,
    tm_ug_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleNkcc2StoichInput {
    ideal_coupled_events: Option<bool>,
    events: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleAmmoniumStoichInput {
    ideal_glutamine_metabolism: Option<bool>,
    glutamine_units: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TubuleProximalFractionInput {
    constant_fraction_model: Option<bool>,
    filtered_ug_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceRateInput {
    same_concentration_units_interval: Option<bool>,
    urine_concentration: Option<i64>,
    plasma_concentration: Option<i64>,
    urine_flow_ul_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceTimedInput {
    complete_timed_sample: Option<bool>,
    urine_concentration: Option<i64>,
    plasma_concentration: Option<i64>,
    urine_volume_ml: Option<i64>,
    duration_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearancePahRpfInput {
    known_extraction_model: Option<bool>,
    pah_clearance_ml_min: Option<i64>,
    extraction_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceRbfInput {
    same_flow_hematocrit_model: Option<bool>,
    rpf_ml_min: Option<i64>,
    hematocrit_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceNetTransportInput {
    freely_filtered_steady_model: Option<bool>,
    clearance_ul_min: Option<i64>,
    gfr_ul_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ClearanceOsmFreeWaterInput {
    same_osmotic_basis: Option<bool>,
    urine_osmolality: Option<i64>,
    plasma_osmolality: Option<i64>,
    urine_flow_ul_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConcentrationOsmClassInput {
    same_osmotic_basis: Option<bool>,
    urine_osmolality: Option<i64>,
    plasma_osmolality: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ConcentrationPrerequisitesInput {
    medullary_gradient_present: Option<bool>,
    collecting_water_permeable: Option<bool>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "renal.anatomy.nephron_type" => {
            let v: AnatomyNephronTypeInput = serde_json::from_str(input)?;
            vec![v.kind.map(NephronType::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.anatomy.jga" => {
            let v: AnatomyJgaInput = serde_json::from_str(input)?;
            vec![v.cell.map(JgaCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.anatomy.filter_layer" => {
            let v: AnatomyFilterLayerInput = serde_json::from_str(input)?;
            vec![v.layer.map(FilterLayer::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.filtration.myogenic" => {
            let v: FiltrationMyogenicInput = serde_json::from_str(input)?;
            vec![v.change.map(PressureChange::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.filtration.tgf" => {
            let v: FiltrationTgfInput = serde_json::from_str(input)?;
            vec![v.signal.map(MaculaSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.filtration.factor" => {
            let v: FiltrationFactorInput = serde_json::from_str(input)?;
            vec![v.factor.map(FiltrationFactor::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.transport_path" => {
            let v: TubuleTransportPathInput = serde_json::from_str(input)?;
            vec![v.path.map(TransportPath::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.proximal_region" => {
            let v: TubuleProximalRegionInput = serde_json::from_str(input)?;
            vec![v.region.map(ProximalRegion::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.segment_profile" => {
            let v: TubuleSegmentProfileInput = serde_json::from_str(input)?;
            vec![v.segment.map(Segment::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.transporter_site" => {
            let v: TubuleTransporterSiteInput = serde_json::from_str(input)?;
            vec![v.transporter.map(Transporter::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.collecting_cell" => {
            let v: TubuleCollectingCellInput = serde_json::from_str(input)?;
            vec![v.cell.map(CollectingCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.glucose_site" => {
            let v: TubuleGlucoseSiteInput = serde_json::from_str(input)?;
            vec![v.region.map(GlucoseRegion::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.acid_step" => {
            let v: TubuleAcidStepInput = serde_json::from_str(input)?;
            vec![v.step.map(AcidStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.acid_buffer" => {
            let v: TubuleAcidBufferInput = serde_json::from_str(input)?;
            vec![v.buffer.map(AcidBuffer::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.k_secretion" => {
            let v: TubuleKSecretionInput = serde_json::from_str(input)?;
            vec![v.factor.map(KFactor::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.urea_recycling" => {
            let v: TubuleUreaRecyclingInput = serde_json::from_str(input)?;
            vec![v.stage.map(UreaStage::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.tubule.inhibition_site" => {
            let v: TubuleInhibitionSiteInput = serde_json::from_str(input)?;
            vec![v.target.map(InhibitionTarget::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.concentration.countercurrent" => {
            let v: ConcentrationCountercurrentInput = serde_json::from_str(input)?;
            vec![v.system.map(CountercurrentSystem::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.concentration.vasa_recta" => {
            let v: ConcentrationVasaRectaInput = serde_json::from_str(input)?;
            vec![v.limb.map(VasaLimb::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.concentration.gradient_factor" => {
            let v: ConcentrationGradientFactorInput = serde_json::from_str(input)?;
            vec![v.factor.map(GradientFactor::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.sympathetic" => {
            let v: RegulationSympatheticInput = serde_json::from_str(input)?;
            vec![v.target.map(SympatheticTarget::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.adh_receptor" => {
            let v: RegulationAdhReceptorInput = serde_json::from_str(input)?;
            vec![v.receptor.map(AdhReceptor::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.adh_signal" => {
            let v: RegulationAdhSignalInput = serde_json::from_str(input)?;
            vec![v.signal.map(AdhSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.raas_step" => {
            let v: RegulationRaasStepInput = serde_json::from_str(input)?;
            vec![v.step.map(RaasStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.renin_trigger" => {
            let v: RegulationReninTriggerInput = serde_json::from_str(input)?;
            vec![v.trigger.map(ReninTrigger::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.angiotensin" => {
            let v: RegulationAngiotensinInput = serde_json::from_str(input)?;
            vec![v.context.map(AngiiEffect::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.aldosterone" => {
            let v: RegulationAldosteroneInput = serde_json::from_str(input)?;
            vec![v.target.map(AldoTarget::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.anp" => {
            let v: RegulationAnpInput = serde_json::from_str(input)?;
            vec![v.target.map(AnpTarget::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.local_mediator" => {
            let v: RegulationLocalMediatorInput = serde_json::from_str(input)?;
            vec![v.mediator.map(LocalMediator::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.regulation.homeostasis" => {
            let v: RegulationHomeostasisInput = serde_json::from_str(input)?;
            vec![v.signal.map(HomeostaticSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.clearance.marker" => {
            let v: ClearanceMarkerInput = serde_json::from_str(input)?;
            vec![v.marker.map(ClearanceMarker::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.micturition.nerve" => {
            let v: MicturitionNerveInput = serde_json::from_str(input)?;
            vec![v.nerve.map(BladderNerve::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.micturition.phase" => {
            let v: MicturitionPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(BladderPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.micturition.reflex_step" => {
            let v: MicturitionReflexStepInput = serde_json::from_str(input)?;
            vec![v.step.map(ReflexStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "renal.filtration.efp" => {
            let v: FiltrationEfpInput = serde_json::from_str(input)?;
            vec![arg(v.same_local_starling_model),
                 arg(v.capillary_mmmhg),
                 arg(v.capsular_oncotic_mmmhg),
                 arg(v.plasma_oncotic_mmmhg),
                 arg(v.capsular_mmmhg)]
        }
        "renal.filtration.gfr_kf" => {
            let v: FiltrationGfrKfInput = serde_json::from_str(input)?;
            vec![arg(v.mean_efp_kf_model),
                 arg(v.kf_ul_min_mmhg),
                 arg(v.mean_efp_mmmhg)]
        }
        "renal.filtration.ff" => {
            let v: FiltrationFfInput = serde_json::from_str(input)?;
            vec![arg(v.same_renal_interval),
                 arg(v.gfr_ml_min),
                 arg(v.rpf_ml_min)]
        }
        "renal.filtration.volume_interval" => {
            let v: FiltrationVolumeIntervalInput = serde_json::from_str(input)?;
            vec![arg(v.constant_gfr_model),
                 arg(v.gfr_ml_min),
                 arg(v.duration_min)]
        }
        "renal.filtration.rpf" => {
            let v: FiltrationRpfInput = serde_json::from_str(input)?;
            vec![arg(v.same_flow_hematocrit_model),
                 arg(v.rbf_ml_min),
                 arg(v.hematocrit_bp)]
        }
        "renal.tubule.excretion_balance" => {
            let v: TubuleExcretionBalanceInput = serde_json::from_str(input)?;
            vec![arg(v.steady_mass_balance),
                 arg(v.filtered_ug_min),
                 arg(v.reabsorbed_ug_min),
                 arg(v.secreted_ug_min)]
        }
        "renal.tubule.filtered_load" => {
            let v: TubuleFilteredLoadInput = serde_json::from_str(input)?;
            vec![arg(v.freely_filterable_solute),
                 arg(v.gfr_ml_min),
                 arg(v.plasma_ug_ml)]
        }
        "renal.tubule.glucose_tm" => {
            let v: TubuleGlucoseTmInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_saturation_no_splay),
                 arg(v.filtered_ug_min),
                 arg(v.tm_ug_min)]
        }
        "renal.tubule.nkcc2_stoich" => {
            let v: TubuleNkcc2StoichInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_coupled_events),
                 arg(v.events)]
        }
        "renal.tubule.ammonium_stoich" => {
            let v: TubuleAmmoniumStoichInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_glutamine_metabolism),
                 arg(v.glutamine_units)]
        }
        "renal.tubule.proximal_fraction" => {
            let v: TubuleProximalFractionInput = serde_json::from_str(input)?;
            vec![arg(v.constant_fraction_model),
                 arg(v.filtered_ug_min)]
        }
        "renal.clearance.rate" => {
            let v: ClearanceRateInput = serde_json::from_str(input)?;
            vec![arg(v.same_concentration_units_interval),
                 arg(v.urine_concentration),
                 arg(v.plasma_concentration),
                 arg(v.urine_flow_ul_min)]
        }
        "renal.clearance.timed" => {
            let v: ClearanceTimedInput = serde_json::from_str(input)?;
            vec![arg(v.complete_timed_sample),
                 arg(v.urine_concentration),
                 arg(v.plasma_concentration),
                 arg(v.urine_volume_ml),
                 arg(v.duration_min)]
        }
        "renal.clearance.pah_rpf" => {
            let v: ClearancePahRpfInput = serde_json::from_str(input)?;
            vec![arg(v.known_extraction_model),
                 arg(v.pah_clearance_ml_min),
                 arg(v.extraction_bp)]
        }
        "renal.clearance.rbf" => {
            let v: ClearanceRbfInput = serde_json::from_str(input)?;
            vec![arg(v.same_flow_hematocrit_model),
                 arg(v.rpf_ml_min),
                 arg(v.hematocrit_bp)]
        }
        "renal.clearance.net_transport" => {
            let v: ClearanceNetTransportInput = serde_json::from_str(input)?;
            vec![arg(v.freely_filtered_steady_model),
                 arg(v.clearance_ul_min),
                 arg(v.gfr_ul_min)]
        }
        "renal.clearance.osm_free_water" => {
            let v: ClearanceOsmFreeWaterInput = serde_json::from_str(input)?;
            vec![arg(v.same_osmotic_basis),
                 arg(v.urine_osmolality),
                 arg(v.plasma_osmolality),
                 arg(v.urine_flow_ul_min)]
        }
        "renal.concentration.osm_class" => {
            let v: ConcentrationOsmClassInput = serde_json::from_str(input)?;
            vec![arg(v.same_osmotic_basis),
                 arg(v.urine_osmolality),
                 arg(v.plasma_osmolality)]
        }
        "renal.concentration.prerequisites" => {
            let v: ConcentrationPrerequisitesInput = serde_json::from_str(input)?;
            vec![arg(v.medullary_gradient_present),
                 arg(v.collecting_water_permeable)]
        }
        _ => return Err("unknown renal rule".into()),
    };
    Ok(args)
}
