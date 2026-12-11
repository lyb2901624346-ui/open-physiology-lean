use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum ReceptorKind {
    #[serde(rename = "mechanoreceptor")]
    Mechanoreceptor,
    #[serde(rename = "photoreceptor")]
    Photoreceptor,
    #[serde(rename = "chemoreceptor")]
    Chemoreceptor,
    #[serde(rename = "thermoreceptor")]
    Thermoreceptor,
    #[serde(rename = "nociceptor")]
    Nociceptor,
}
impl ReceptorKind {
    fn argument(self) -> String {
        match self {
            Self::Mechanoreceptor => "mechanoreceptor",
            Self::Photoreceptor => "photoreceptor",
            Self::Chemoreceptor => "chemoreceptor",
            Self::Thermoreceptor => "thermoreceptor",
            Self::Nociceptor => "nociceptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum Transducer {
    #[serde(rename = "sensory_ending")]
    SensoryEnding,
    #[serde(rename = "hair_cell")]
    HairCell,
    #[serde(rename = "photoreceptor")]
    Photoreceptor,
}
impl Transducer {
    fn argument(self) -> String {
        match self {
            Self::SensoryEnding => "sensory_ending",
            Self::HairCell => "hair_cell",
            Self::Photoreceptor => "photoreceptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum StimulusAttribute {
    #[serde(rename = "modality")]
    Modality,
    #[serde(rename = "location")]
    Location,
    #[serde(rename = "intensity")]
    Intensity,
    #[serde(rename = "duration")]
    Duration,
}
impl StimulusAttribute {
    fn argument(self) -> String {
        match self {
            Self::Modality => "modality",
            Self::Location => "location",
            Self::Intensity => "intensity",
            Self::Duration => "duration",
        }.into()
    }
}

#[derive(Deserialize)]
enum AdaptationType {
    #[serde(rename = "rapid")]
    Rapid,
    #[serde(rename = "slow")]
    Slow,
}
impl AdaptationType {
    fn argument(self) -> String {
        match self {
            Self::Rapid => "rapid",
            Self::Slow => "slow",
        }.into()
    }
}

#[derive(Deserialize)]
enum TouchReceptor {
    #[serde(rename = "meissner")]
    Meissner,
    #[serde(rename = "merkel")]
    Merkel,
    #[serde(rename = "pacinian")]
    Pacinian,
    #[serde(rename = "ruffini")]
    Ruffini,
}
impl TouchReceptor {
    fn argument(self) -> String {
        match self {
            Self::Meissner => "meissner",
            Self::Merkel => "merkel",
            Self::Pacinian => "pacinian",
            Self::Ruffini => "ruffini",
        }.into()
    }
}

#[derive(Deserialize)]
enum Proprioceptor {
    #[serde(rename = "muscle_spindle")]
    MuscleSpindle,
    #[serde(rename = "golgi_tendon")]
    GolgiTendon,
    #[serde(rename = "joint_receptor")]
    JointReceptor,
}
impl Proprioceptor {
    fn argument(self) -> String {
        match self {
            Self::MuscleSpindle => "muscle_spindle",
            Self::GolgiTendon => "golgi_tendon",
            Self::JointReceptor => "joint_receptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThermalChannel {
    #[serde(rename = "trpv1")]
    Trpv1,
    #[serde(rename = "trpm8")]
    Trpm8,
}
impl ThermalChannel {
    fn argument(self) -> String {
        match self {
            Self::Trpv1 => "trpv1",
            Self::Trpm8 => "trpm8",
        }.into()
    }
}

#[derive(Deserialize)]
enum PainFiber {
    #[serde(rename = "a_delta")]
    ADelta,
    #[serde(rename = "c")]
    C,
}
impl PainFiber {
    fn argument(self) -> String {
        match self {
            Self::ADelta => "a_delta",
            Self::C => "c",
        }.into()
    }
}

#[derive(Deserialize)]
enum GateInput {
    #[serde(rename = "non_noxious_a_beta")]
    NonNoxiousABeta,
    #[serde(rename = "noxious_a_delta_c")]
    NoxiousADeltaC,
}
impl GateInput {
    fn argument(self) -> String {
        match self {
            Self::NonNoxiousABeta => "non_noxious_a_beta",
            Self::NoxiousADeltaC => "noxious_a_delta_c",
        }.into()
    }
}

#[derive(Deserialize)]
enum RvmCell {
    #[serde(rename = "on_cell")]
    OnCell,
    #[serde(rename = "off_cell")]
    OffCell,
}
impl RvmCell {
    fn argument(self) -> String {
        match self {
            Self::OnCell => "on_cell",
            Self::OffCell => "off_cell",
        }.into()
    }
}

#[derive(Deserialize)]
enum PainOrigin {
    #[serde(rename = "true_visceral")]
    TrueVisceral,
    #[serde(rename = "parietal")]
    Parietal,
}
impl PainOrigin {
    fn argument(self) -> String {
        match self {
            Self::TrueVisceral => "true_visceral",
            Self::Parietal => "parietal",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReferredMechanism {
    #[serde(rename = "convergence")]
    Convergence,
    #[serde(rename = "facilitation")]
    Facilitation,
}
impl ReferredMechanism {
    fn argument(self) -> String {
        match self {
            Self::Convergence => "convergence",
            Self::Facilitation => "facilitation",
        }.into()
    }
}

#[derive(Deserialize)]
enum ObjectDistance {
    #[serde(rename = "near")]
    Near,
    #[serde(rename = "far")]
    Far,
}
impl ObjectDistance {
    fn argument(self) -> String {
        match self {
            Self::Near => "near",
            Self::Far => "far",
        }.into()
    }
}

#[derive(Deserialize)]
enum RefractiveState {
    #[serde(rename = "emmetropia")]
    Emmetropia,
    #[serde(rename = "myopia")]
    Myopia,
    #[serde(rename = "hyperopia")]
    Hyperopia,
    #[serde(rename = "astigmatism")]
    Astigmatism,
    #[serde(rename = "presbyopia")]
    Presbyopia,
}
impl RefractiveState {
    fn argument(self) -> String {
        match self {
            Self::Emmetropia => "emmetropia",
            Self::Myopia => "myopia",
            Self::Hyperopia => "hyperopia",
            Self::Astigmatism => "astigmatism",
            Self::Presbyopia => "presbyopia",
        }.into()
    }
}

#[derive(Deserialize)]
enum IlluminatedEye {
    #[serde(rename = "left")]
    Left,
    #[serde(rename = "right")]
    Right,
}
impl IlluminatedEye {
    fn argument(self) -> String {
        match self {
            Self::Left => "left",
            Self::Right => "right",
        }.into()
    }
}

#[derive(Deserialize)]
enum AqueousSite {
    #[serde(rename = "ciliary_process")]
    CiliaryProcess,
    #[serde(rename = "posterior_chamber")]
    PosteriorChamber,
    #[serde(rename = "pupil")]
    Pupil,
    #[serde(rename = "anterior_chamber")]
    AnteriorChamber,
    #[serde(rename = "trabecular_meshwork")]
    TrabecularMeshwork,
    #[serde(rename = "schlemm_canal")]
    SchlemmCanal,
}
impl AqueousSite {
    fn argument(self) -> String {
        match self {
            Self::CiliaryProcess => "ciliary_process",
            Self::PosteriorChamber => "posterior_chamber",
            Self::Pupil => "pupil",
            Self::AnteriorChamber => "anterior_chamber",
            Self::TrabecularMeshwork => "trabecular_meshwork",
            Self::SchlemmCanal => "schlemm_canal",
        }.into()
    }
}

#[derive(Deserialize)]
enum RetinalCell {
    #[serde(rename = "pigment_epithelium")]
    PigmentEpithelium,
    #[serde(rename = "photoreceptor")]
    Photoreceptor,
    #[serde(rename = "bipolar")]
    Bipolar,
    #[serde(rename = "horizontal")]
    Horizontal,
    #[serde(rename = "amacrine")]
    Amacrine,
    #[serde(rename = "ganglion")]
    Ganglion,
}
impl RetinalCell {
    fn argument(self) -> String {
        match self {
            Self::PigmentEpithelium => "pigment_epithelium",
            Self::Photoreceptor => "photoreceptor",
            Self::Bipolar => "bipolar",
            Self::Horizontal => "horizontal",
            Self::Amacrine => "amacrine",
            Self::Ganglion => "ganglion",
        }.into()
    }
}

#[derive(Deserialize)]
enum PhotoreceptorKind {
    #[serde(rename = "rod")]
    Rod,
    #[serde(rename = "cone")]
    Cone,
}
impl PhotoreceptorKind {
    fn argument(self) -> String {
        match self {
            Self::Rod => "rod",
            Self::Cone => "cone",
        }.into()
    }
}

#[derive(Deserialize)]
enum RetinalRegion {
    #[serde(rename = "foveal_center")]
    FovealCenter,
    #[serde(rename = "peripheral")]
    Peripheral,
    #[serde(rename = "optic_disc")]
    OpticDisc,
}
impl RetinalRegion {
    fn argument(self) -> String {
        match self {
            Self::FovealCenter => "foveal_center",
            Self::Peripheral => "peripheral",
            Self::OpticDisc => "optic_disc",
        }.into()
    }
}

#[derive(Deserialize)]
enum LightState {
    #[serde(rename = "dark")]
    Dark,
    #[serde(rename = "light")]
    Light,
}
impl LightState {
    fn argument(self) -> String {
        match self {
            Self::Dark => "dark",
            Self::Light => "light",
        }.into()
    }
}

#[derive(Deserialize)]
enum PhotoStep {
    #[serde(rename = "photon")]
    Photon,
    #[serde(rename = "retinal_11_cis_to_all_trans")]
    Retinal11CisToAllTrans,
    #[serde(rename = "rhodopsin_activation")]
    RhodopsinActivation,
    #[serde(rename = "transducin_activation")]
    TransducinActivation,
    #[serde(rename = "pde_activation")]
    PdeActivation,
    #[serde(rename = "cgmp_decrease")]
    CgmpDecrease,
    #[serde(rename = "cng_channel_closure")]
    CngChannelClosure,
    #[serde(rename = "hyperpolarization")]
    Hyperpolarization,
}
impl PhotoStep {
    fn argument(self) -> String {
        match self {
            Self::Photon => "photon",
            Self::Retinal11CisToAllTrans => "retinal_11_cis_to_all_trans",
            Self::RhodopsinActivation => "rhodopsin_activation",
            Self::TransducinActivation => "transducin_activation",
            Self::PdeActivation => "pde_activation",
            Self::CgmpDecrease => "cgmp_decrease",
            Self::CngChannelClosure => "cng_channel_closure",
            Self::Hyperpolarization => "hyperpolarization",
        }.into()
    }
}

#[derive(Deserialize)]
enum ConeClass {
    #[serde(rename = "l")]
    L,
    #[serde(rename = "m")]
    M,
    #[serde(rename = "s")]
    S,
}
impl ConeClass {
    fn argument(self) -> String {
        match self {
            Self::L => "l",
            Self::M => "m",
            Self::S => "s",
        }.into()
    }
}

#[derive(Deserialize)]
enum ColorLevel {
    #[serde(rename = "cone")]
    Cone,
    #[serde(rename = "postreceptor")]
    Postreceptor,
}
impl ColorLevel {
    fn argument(self) -> String {
        match self {
            Self::Cone => "cone",
            Self::Postreceptor => "postreceptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum CenterSurroundInput {
    #[serde(rename = "on_center_light")]
    OnCenterLight,
    #[serde(rename = "on_surround_light")]
    OnSurroundLight,
    #[serde(rename = "off_center_light")]
    OffCenterLight,
    #[serde(rename = "off_surround_light")]
    OffSurroundLight,
}
impl CenterSurroundInput {
    fn argument(self) -> String {
        match self {
            Self::OnCenterLight => "on_center_light",
            Self::OnSurroundLight => "on_surround_light",
            Self::OffCenterLight => "off_center_light",
            Self::OffSurroundLight => "off_surround_light",
        }.into()
    }
}

#[derive(Deserialize)]
enum RetinalSide {
    #[serde(rename = "left_nasal")]
    LeftNasal,
    #[serde(rename = "left_temporal")]
    LeftTemporal,
    #[serde(rename = "right_nasal")]
    RightNasal,
    #[serde(rename = "right_temporal")]
    RightTemporal,
}
impl RetinalSide {
    fn argument(self) -> String {
        match self {
            Self::LeftNasal => "left_nasal",
            Self::LeftTemporal => "left_temporal",
            Self::RightNasal => "right_nasal",
            Self::RightTemporal => "right_temporal",
        }.into()
    }
}

#[derive(Deserialize)]
enum VisualField {
    #[serde(rename = "left")]
    Left,
    #[serde(rename = "right")]
    Right,
}
impl VisualField {
    fn argument(self) -> String {
        match self {
            Self::Left => "left",
            Self::Right => "right",
        }.into()
    }
}

#[derive(Deserialize)]
enum IdealVisualLesion {
    #[serde(rename = "left_optic_nerve")]
    LeftOpticNerve,
    #[serde(rename = "right_optic_nerve")]
    RightOpticNerve,
    #[serde(rename = "midline_chiasm")]
    MidlineChiasm,
    #[serde(rename = "left_optic_tract")]
    LeftOpticTract,
    #[serde(rename = "right_optic_tract")]
    RightOpticTract,
}
impl IdealVisualLesion {
    fn argument(self) -> String {
        match self {
            Self::LeftOpticNerve => "left_optic_nerve",
            Self::RightOpticNerve => "right_optic_nerve",
            Self::MidlineChiasm => "midline_chiasm",
            Self::LeftOpticTract => "left_optic_tract",
            Self::RightOpticTract => "right_optic_tract",
        }.into()
    }
}

#[derive(Deserialize)]
enum LightTransition {
    #[serde(rename = "bright_to_dark")]
    BrightToDark,
    #[serde(rename = "dark_to_bright")]
    DarkToBright,
}
impl LightTransition {
    fn argument(self) -> String {
        match self {
            Self::BrightToDark => "bright_to_dark",
            Self::DarkToBright => "dark_to_bright",
        }.into()
    }
}

#[derive(Deserialize)]
enum DepthCue {
    #[serde(rename = "binocular")]
    Binocular,
    #[serde(rename = "monocular")]
    Monocular,
}
impl DepthCue {
    fn argument(self) -> String {
        match self {
            Self::Binocular => "binocular",
            Self::Monocular => "monocular",
        }.into()
    }
}

#[derive(Deserialize)]
enum MiddleEarPart {
    #[serde(rename = "tympanic_membrane")]
    TympanicMembrane,
    #[serde(rename = "ossicles")]
    Ossicles,
    #[serde(rename = "eustachian_tube")]
    EustachianTube,
    #[serde(rename = "round_window")]
    RoundWindow,
}
impl MiddleEarPart {
    fn argument(self) -> String {
        match self {
            Self::TympanicMembrane => "tympanic_membrane",
            Self::Ossicles => "ossicles",
            Self::EustachianTube => "eustachian_tube",
            Self::RoundWindow => "round_window",
        }.into()
    }
}

#[derive(Deserialize)]
enum SoundConduction {
    #[serde(rename = "air")]
    Air,
    #[serde(rename = "bone")]
    Bone,
}
impl SoundConduction {
    fn argument(self) -> String {
        match self {
            Self::Air => "air",
            Self::Bone => "bone",
        }.into()
    }
}

#[derive(Deserialize)]
enum IdealAuditorySite {
    #[serde(rename = "external_or_middle_ear")]
    ExternalOrMiddleEar,
    #[serde(rename = "hair_cell_or_auditory_nerve")]
    HairCellOrAuditoryNerve,
}
impl IdealAuditorySite {
    fn argument(self) -> String {
        match self {
            Self::ExternalOrMiddleEar => "external_or_middle_ear",
            Self::HairCellOrAuditoryNerve => "hair_cell_or_auditory_nerve",
        }.into()
    }
}

#[derive(Deserialize)]
enum CochlearChamber {
    #[serde(rename = "scala_vestibuli")]
    ScalaVestibuli,
    #[serde(rename = "scala_media")]
    ScalaMedia,
    #[serde(rename = "scala_tympani")]
    ScalaTympani,
}
impl CochlearChamber {
    fn argument(self) -> String {
        match self {
            Self::ScalaVestibuli => "scala_vestibuli",
            Self::ScalaMedia => "scala_media",
            Self::ScalaTympani => "scala_tympani",
        }.into()
    }
}

#[derive(Deserialize)]
enum CochlearFluid {
    #[serde(rename = "endolymph")]
    Endolymph,
    #[serde(rename = "perilymph")]
    Perilymph,
}
impl CochlearFluid {
    fn argument(self) -> String {
        match self {
            Self::Endolymph => "endolymph",
            Self::Perilymph => "perilymph",
        }.into()
    }
}

#[derive(Deserialize)]
enum SoundFrequency {
    #[serde(rename = "high")]
    High,
    #[serde(rename = "low")]
    Low,
}
impl SoundFrequency {
    fn argument(self) -> String {
        match self {
            Self::High => "high",
            Self::Low => "low",
        }.into()
    }
}

#[derive(Deserialize)]
enum HairDeflection {
    #[serde(rename = "toward_taller")]
    TowardTaller,
    #[serde(rename = "toward_shorter")]
    TowardShorter,
}
impl HairDeflection {
    fn argument(self) -> String {
        match self {
            Self::TowardTaller => "toward_taller",
            Self::TowardShorter => "toward_shorter",
        }.into()
    }
}

#[derive(Deserialize)]
enum HairCellType {
    #[serde(rename = "inner")]
    Inner,
    #[serde(rename = "outer")]
    Outer,
}
impl HairCellType {
    fn argument(self) -> String {
        match self {
            Self::Inner => "inner",
            Self::Outer => "outer",
        }.into()
    }
}

#[derive(Deserialize)]
enum VoltageChange {
    #[serde(rename = "depolarization")]
    Depolarization,
    #[serde(rename = "hyperpolarization")]
    Hyperpolarization,
}
impl VoltageChange {
    fn argument(self) -> String {
        match self {
            Self::Depolarization => "depolarization",
            Self::Hyperpolarization => "hyperpolarization",
        }.into()
    }
}

#[derive(Deserialize)]
enum AuditorySignal {
    #[serde(rename = "cmp")]
    Cmp,
    #[serde(rename = "cap")]
    Cap,
}
impl AuditorySignal {
    fn argument(self) -> String {
        match self {
            Self::Cmp => "cmp",
            Self::Cap => "cap",
        }.into()
    }
}

#[derive(Deserialize)]
enum AuditoryRelay {
    #[serde(rename = "auditory_nerve")]
    AuditoryNerve,
    #[serde(rename = "cochlear_nuclei")]
    CochlearNuclei,
    #[serde(rename = "brainstem_pathways")]
    BrainstemPathways,
    #[serde(rename = "inferior_colliculus")]
    InferiorColliculus,
    #[serde(rename = "medial_geniculate")]
    MedialGeniculate,
}
impl AuditoryRelay {
    fn argument(self) -> String {
        match self {
            Self::AuditoryNerve => "auditory_nerve",
            Self::CochlearNuclei => "cochlear_nuclei",
            Self::BrainstemPathways => "brainstem_pathways",
            Self::InferiorColliculus => "inferior_colliculus",
            Self::MedialGeniculate => "medial_geniculate",
        }.into()
    }
}

#[derive(Deserialize)]
enum VestibularSensor {
    #[serde(rename = "semicircular_canal")]
    SemicircularCanal,
    #[serde(rename = "utricle")]
    Utricle,
    #[serde(rename = "saccule")]
    Saccule,
}
impl VestibularSensor {
    fn argument(self) -> String {
        match self {
            Self::SemicircularCanal => "semicircular_canal",
            Self::Utricle => "utricle",
            Self::Saccule => "saccule",
        }.into()
    }
}

#[derive(Deserialize)]
enum VestibularDeflection {
    #[serde(rename = "toward_kinocilium")]
    TowardKinocilium,
    #[serde(rename = "away_from_kinocilium")]
    AwayFromKinocilium,
}
impl VestibularDeflection {
    fn argument(self) -> String {
        match self {
            Self::TowardKinocilium => "toward_kinocilium",
            Self::AwayFromKinocilium => "away_from_kinocilium",
        }.into()
    }
}

#[derive(Deserialize)]
enum RotationPhase {
    #[serde(rename = "start")]
    Start,
    #[serde(rename = "steady_after_adaptation")]
    SteadyAfterAdaptation,
    #[serde(rename = "stop")]
    Stop,
}
impl RotationPhase {
    fn argument(self) -> String {
        match self {
            Self::Start => "start",
            Self::SteadyAfterAdaptation => "steady_after_adaptation",
            Self::Stop => "stop",
        }.into()
    }
}

#[derive(Deserialize)]
enum IdealRotation {
    #[serde(rename = "start_left")]
    StartLeft,
    #[serde(rename = "start_right")]
    StartRight,
    #[serde(rename = "stop_after_left")]
    StopAfterLeft,
    #[serde(rename = "stop_after_right")]
    StopAfterRight,
}
impl IdealRotation {
    fn argument(self) -> String {
        match self {
            Self::StartLeft => "start_left",
            Self::StartRight => "start_right",
            Self::StopAfterLeft => "stop_after_left",
            Self::StopAfterRight => "stop_after_right",
        }.into()
    }
}

#[derive(Deserialize)]
enum OlfactoryCode {
    #[serde(rename = "receptor_cell")]
    ReceptorCell,
    #[serde(rename = "population")]
    Population,
}
impl OlfactoryCode {
    fn argument(self) -> String {
        match self {
            Self::ReceptorCell => "receptor_cell",
            Self::Population => "population",
        }.into()
    }
}

#[derive(Deserialize)]
enum TasteKind {
    #[serde(rename = "salty")]
    Salty,
    #[serde(rename = "sour")]
    Sour,
    #[serde(rename = "sweet")]
    Sweet,
    #[serde(rename = "bitter")]
    Bitter,
    #[serde(rename = "umami")]
    Umami,
}
impl TasteKind {
    fn argument(self) -> String {
        match self {
            Self::Salty => "salty",
            Self::Sour => "sour",
            Self::Sweet => "sweet",
            Self::Bitter => "bitter",
            Self::Umami => "umami",
        }.into()
    }
}

#[derive(Deserialize)]
enum TasteGpcrStep {
    #[serde(rename = "gpcr_activation")]
    GpcrActivation,
    #[serde(rename = "plc_activation")]
    PlcActivation,
    #[serde(rename = "ip3_increase")]
    Ip3Increase,
    #[serde(rename = "intracellular_calcium_release")]
    IntracellularCalciumRelease,
    #[serde(rename = "trpm5_activation")]
    Trpm5Activation,
}
impl TasteGpcrStep {
    fn argument(self) -> String {
        match self {
            Self::GpcrActivation => "gpcr_activation",
            Self::PlcActivation => "plc_activation",
            Self::Ip3Increase => "ip3_increase",
            Self::IntracellularCalciumRelease => "intracellular_calcium_release",
            Self::Trpm5Activation => "trpm5_activation",
        }.into()
    }
}

#[derive(Deserialize)]
enum ChemicalSense {
    #[serde(rename = "olfaction")]
    Olfaction,
    #[serde(rename = "gustation")]
    Gustation,
}
impl ChemicalSense {
    fn argument(self) -> String {
        match self {
            Self::Olfaction => "olfaction",
            Self::Gustation => "gustation",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralReceptorStimulusInput {
    kind: Option<ReceptorKind>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralTransductionInput {
    kind: Option<Transducer>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralEncodingInput {
    attribute: Option<StimulusAttribute>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralAdaptationInput {
    kind: Option<AdaptationType>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticTouchReceptorInput {
    kind: Option<TouchReceptor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticProprioceptorInput {
    kind: Option<Proprioceptor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticThermalSensorInput {
    channel: Option<ThermalChannel>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticPainFiberInput {
    fiber: Option<PainFiber>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticGateInput {
    input: Option<GateInput>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SomaticDescendingInput {
    cell: Option<RvmCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisceralPainTypeInput {
    origin: Option<PainOrigin>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisceralReferredPainInput {
    mechanism: Option<ReferredMechanism>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionOpticsAccommodationInput {
    distance: Option<ObjectDistance>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionOpticsRefractionInput {
    state: Option<RefractiveState>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPupilLightReflexInput {
    eye: Option<IlluminatedEye>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionAqueousFlowInput {
    site: Option<AqueousSite>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionRetinaCellInput {
    cell: Option<RetinalCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionRetinaRodConeInput {
    kind: Option<PhotoreceptorKind>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionRetinaRegionInput {
    region: Option<RetinalRegion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPhototransductionStateInput {
    state: Option<LightState>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPhototransductionStepInput {
    step: Option<PhotoStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionColorConePeakInput {
    kind: Option<ConeClass>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionColorEncodingInput {
    level: Option<ColorLevel>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionRetinaCenterSurroundInput {
    input: Option<CenterSurroundInput>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPathwayRetinalProjectionInput {
    region: Option<RetinalSide>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPathwayFieldProjectionInput {
    field: Option<VisualField>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionPathwayLesionInput {
    lesion: Option<IdealVisualLesion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionAdaptationInput {
    transition: Option<LightTransition>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionStereopsisInput {
    cue: Option<DepthCue>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingMiddleStructureInput {
    part: Option<MiddleEarPart>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingConductionPathInput {
    route: Option<SoundConduction>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingConductionImpairmentInput {
    site: Option<IdealAuditorySite>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaChamberInput {
    chamber: Option<CochlearChamber>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaFluidInput {
    fluid: Option<CochlearFluid>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaTonotopyInput {
    frequency: Option<SoundFrequency>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaHairDeflectionInput {
    direction: Option<HairDeflection>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaHairTypeInput {
    kind: Option<HairCellType>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaOhcVoltageInput {
    change: Option<VoltageChange>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingElectricSignalInput {
    signal: Option<AuditorySignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingPathwayRelayInput {
    stage: Option<AuditoryRelay>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BalanceSensorInput {
    sensor: Option<VestibularSensor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BalanceHairDirectionInput {
    direction: Option<VestibularDeflection>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BalanceAngularPhaseInput {
    phase: Option<RotationPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BalanceNystagmusInput {
    phase: Option<IdealRotation>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ChemicalOlfactionCodingInput {
    level: Option<OlfactoryCode>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ChemicalTasteModalitiesInput {
    taste: Option<TasteKind>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ChemicalTasteGpcrInput {
    step: Option<TasteGpcrStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ChemicalCentralPathInput {
    sense: Option<ChemicalSense>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GeneralThresholdInput {
    trigger_zone_model: Option<bool>,
    potential_mv: Option<i64>,
    threshold_mv: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionOpticsImageSizeInput {
    reduced_eye_geometry: Option<bool>,
    object_height_um: Option<i64>,
    object_distance_mm: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VisionOpticsAcuityInput {
    reciprocal_angle_model: Option<bool>,
    minimum_angle_milliarcmin: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingOuterResonanceInput {
    ideal_closed_tube: Option<bool>,
    length_mm: Option<i64>,
    sound_speed_mm_per_s: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingMiddleGainInput {
    ideal_area_lever_model: Option<bool>,
    tympanic_area_milli_mm2: Option<i64>,
    oval_area_milli_mm2: Option<i64>,
    lever_ratio_milli: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HearingCochleaApicalVoltageInput {
    same_perilymph_reference: Option<bool>,
    cell_mv: Option<i64>,
    endolymph_mv: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "sensation.general.receptor_stimulus" => {
            let v: GeneralReceptorStimulusInput = serde_json::from_str(input)?;
            vec![v.kind.map(ReceptorKind::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.general.transduction" => {
            let v: GeneralTransductionInput = serde_json::from_str(input)?;
            vec![v.kind.map(Transducer::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.general.encoding" => {
            let v: GeneralEncodingInput = serde_json::from_str(input)?;
            vec![v.attribute.map(StimulusAttribute::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.general.adaptation" => {
            let v: GeneralAdaptationInput = serde_json::from_str(input)?;
            vec![v.kind.map(AdaptationType::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.touch_receptor" => {
            let v: SomaticTouchReceptorInput = serde_json::from_str(input)?;
            vec![v.kind.map(TouchReceptor::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.proprioceptor" => {
            let v: SomaticProprioceptorInput = serde_json::from_str(input)?;
            vec![v.kind.map(Proprioceptor::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.thermal_sensor" => {
            let v: SomaticThermalSensorInput = serde_json::from_str(input)?;
            vec![v.channel.map(ThermalChannel::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.pain_fiber" => {
            let v: SomaticPainFiberInput = serde_json::from_str(input)?;
            vec![v.fiber.map(PainFiber::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.gate" => {
            let v: SomaticGateInput = serde_json::from_str(input)?;
            vec![v.input.map(GateInput::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.somatic.descending" => {
            let v: SomaticDescendingInput = serde_json::from_str(input)?;
            vec![v.cell.map(RvmCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.visceral.pain_type" => {
            let v: VisceralPainTypeInput = serde_json::from_str(input)?;
            vec![v.origin.map(PainOrigin::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.visceral.referred_pain" => {
            let v: VisceralReferredPainInput = serde_json::from_str(input)?;
            vec![v.mechanism.map(ReferredMechanism::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.optics.accommodation" => {
            let v: VisionOpticsAccommodationInput = serde_json::from_str(input)?;
            vec![v.distance.map(ObjectDistance::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.optics.refraction" => {
            let v: VisionOpticsRefractionInput = serde_json::from_str(input)?;
            vec![v.state.map(RefractiveState::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.pupil.light_reflex" => {
            let v: VisionPupilLightReflexInput = serde_json::from_str(input)?;
            vec![v.eye.map(IlluminatedEye::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.aqueous.flow" => {
            let v: VisionAqueousFlowInput = serde_json::from_str(input)?;
            vec![v.site.map(AqueousSite::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.retina.cell" => {
            let v: VisionRetinaCellInput = serde_json::from_str(input)?;
            vec![v.cell.map(RetinalCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.retina.rod_cone" => {
            let v: VisionRetinaRodConeInput = serde_json::from_str(input)?;
            vec![v.kind.map(PhotoreceptorKind::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.retina.region" => {
            let v: VisionRetinaRegionInput = serde_json::from_str(input)?;
            vec![v.region.map(RetinalRegion::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.phototransduction.state" => {
            let v: VisionPhototransductionStateInput = serde_json::from_str(input)?;
            vec![v.state.map(LightState::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.phototransduction.step" => {
            let v: VisionPhototransductionStepInput = serde_json::from_str(input)?;
            vec![v.step.map(PhotoStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.color.cone_peak" => {
            let v: VisionColorConePeakInput = serde_json::from_str(input)?;
            vec![v.kind.map(ConeClass::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.color.encoding" => {
            let v: VisionColorEncodingInput = serde_json::from_str(input)?;
            vec![v.level.map(ColorLevel::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.retina.center_surround" => {
            let v: VisionRetinaCenterSurroundInput = serde_json::from_str(input)?;
            vec![v.input.map(CenterSurroundInput::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.pathway.retinal_projection" => {
            let v: VisionPathwayRetinalProjectionInput = serde_json::from_str(input)?;
            vec![v.region.map(RetinalSide::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.pathway.field_projection" => {
            let v: VisionPathwayFieldProjectionInput = serde_json::from_str(input)?;
            vec![v.field.map(VisualField::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.pathway.lesion" => {
            let v: VisionPathwayLesionInput = serde_json::from_str(input)?;
            vec![v.lesion.map(IdealVisualLesion::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.adaptation" => {
            let v: VisionAdaptationInput = serde_json::from_str(input)?;
            vec![v.transition.map(LightTransition::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.vision.stereopsis" => {
            let v: VisionStereopsisInput = serde_json::from_str(input)?;
            vec![v.cue.map(DepthCue::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.middle.structure" => {
            let v: HearingMiddleStructureInput = serde_json::from_str(input)?;
            vec![v.part.map(MiddleEarPart::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.conduction.path" => {
            let v: HearingConductionPathInput = serde_json::from_str(input)?;
            vec![v.route.map(SoundConduction::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.conduction.impairment" => {
            let v: HearingConductionImpairmentInput = serde_json::from_str(input)?;
            vec![v.site.map(IdealAuditorySite::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.chamber" => {
            let v: HearingCochleaChamberInput = serde_json::from_str(input)?;
            vec![v.chamber.map(CochlearChamber::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.fluid" => {
            let v: HearingCochleaFluidInput = serde_json::from_str(input)?;
            vec![v.fluid.map(CochlearFluid::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.tonotopy" => {
            let v: HearingCochleaTonotopyInput = serde_json::from_str(input)?;
            vec![v.frequency.map(SoundFrequency::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.hair_deflection" => {
            let v: HearingCochleaHairDeflectionInput = serde_json::from_str(input)?;
            vec![v.direction.map(HairDeflection::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.hair_type" => {
            let v: HearingCochleaHairTypeInput = serde_json::from_str(input)?;
            vec![v.kind.map(HairCellType::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.cochlea.ohc_voltage" => {
            let v: HearingCochleaOhcVoltageInput = serde_json::from_str(input)?;
            vec![v.change.map(VoltageChange::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.electric.signal" => {
            let v: HearingElectricSignalInput = serde_json::from_str(input)?;
            vec![v.signal.map(AuditorySignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.hearing.pathway.relay" => {
            let v: HearingPathwayRelayInput = serde_json::from_str(input)?;
            vec![v.stage.map(AuditoryRelay::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.balance.sensor" => {
            let v: BalanceSensorInput = serde_json::from_str(input)?;
            vec![v.sensor.map(VestibularSensor::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.balance.hair_direction" => {
            let v: BalanceHairDirectionInput = serde_json::from_str(input)?;
            vec![v.direction.map(VestibularDeflection::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.balance.angular_phase" => {
            let v: BalanceAngularPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(RotationPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.balance.nystagmus" => {
            let v: BalanceNystagmusInput = serde_json::from_str(input)?;
            vec![v.phase.map(IdealRotation::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.chemical.olfaction_coding" => {
            let v: ChemicalOlfactionCodingInput = serde_json::from_str(input)?;
            vec![v.level.map(OlfactoryCode::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.chemical.taste_modalities" => {
            let v: ChemicalTasteModalitiesInput = serde_json::from_str(input)?;
            vec![v.taste.map(TasteKind::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.chemical.taste_gpcr" => {
            let v: ChemicalTasteGpcrInput = serde_json::from_str(input)?;
            vec![v.step.map(TasteGpcrStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.chemical.central_path" => {
            let v: ChemicalCentralPathInput = serde_json::from_str(input)?;
            vec![v.sense.map(ChemicalSense::argument).unwrap_or_else(|| "missing".into())]
        }
        "sensation.general.threshold" => {
            let v: GeneralThresholdInput = serde_json::from_str(input)?;
            vec![arg(v.trigger_zone_model),
                 arg(v.potential_mv),
                 arg(v.threshold_mv)]
        }
        "sensation.vision.optics.image_size" => {
            let v: VisionOpticsImageSizeInput = serde_json::from_str(input)?;
            vec![arg(v.reduced_eye_geometry),
                 arg(v.object_height_um),
                 arg(v.object_distance_mm)]
        }
        "sensation.vision.optics.acuity" => {
            let v: VisionOpticsAcuityInput = serde_json::from_str(input)?;
            vec![arg(v.reciprocal_angle_model),
                 arg(v.minimum_angle_milliarcmin)]
        }
        "sensation.hearing.outer.resonance" => {
            let v: HearingOuterResonanceInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_closed_tube),
                 arg(v.length_mm),
                 arg(v.sound_speed_mm_per_s)]
        }
        "sensation.hearing.middle.gain" => {
            let v: HearingMiddleGainInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_area_lever_model),
                 arg(v.tympanic_area_milli_mm2),
                 arg(v.oval_area_milli_mm2),
                 arg(v.lever_ratio_milli)]
        }
        "sensation.hearing.cochlea.apical_voltage" => {
            let v: HearingCochleaApicalVoltageInput = serde_json::from_str(input)?;
            vec![arg(v.same_perilymph_reference),
                 arg(v.cell_mv),
                 arg(v.endolymph_mv)]
        }
        _ => return Err("unknown sensation rule".into()),
    };
    Ok(args)
}
