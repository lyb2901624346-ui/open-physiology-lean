use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum NeuronRegionCase {
    #[serde(rename = "dendrite")]
    Dendrite,
    #[serde(rename = "soma")]
    Soma,
    #[serde(rename = "axon_initial_segment")]
    AxonInitialSegment,
    #[serde(rename = "axon")]
    Axon,
    #[serde(rename = "terminal")]
    Terminal,
}
impl NeuronRegionCase {
    fn argument(self) -> String {
        match self {
            Self::Dendrite => "dendrite",
            Self::Soma => "soma",
            Self::AxonInitialSegment => "axon_initial_segment",
            Self::Axon => "axon",
            Self::Terminal => "terminal",
        }.into()
    }
}

#[derive(Deserialize)]
enum NeuronFiberProfileCase {
    #[serde(rename = "a_alpha")]
    AAlpha,
    #[serde(rename = "a_beta")]
    ABeta,
    #[serde(rename = "a_gamma")]
    AGamma,
    #[serde(rename = "a_delta")]
    ADelta,
    #[serde(rename = "b")]
    B,
    #[serde(rename = "c_dorsal_root")]
    CDorsalRoot,
    #[serde(rename = "c_sympathetic")]
    CSympathetic,
}
impl NeuronFiberProfileCase {
    fn argument(self) -> String {
        match self {
            Self::AAlpha => "a_alpha",
            Self::ABeta => "a_beta",
            Self::AGamma => "a_gamma",
            Self::ADelta => "a_delta",
            Self::B => "b",
            Self::CDorsalRoot => "c_dorsal_root",
            Self::CSympathetic => "c_sympathetic",
        }.into()
    }
}

#[derive(Deserialize)]
enum NeuronConductionFactorCase {
    #[serde(rename = "larger_diameter")]
    LargerDiameter,
    #[serde(rename = "intact_myelin_vs_unmyelinated")]
    IntactMyelinVsUnmyelinated,
    #[serde(rename = "demyelination")]
    Demyelination,
}
impl NeuronConductionFactorCase {
    fn argument(self) -> String {
        match self {
            Self::LargerDiameter => "larger_diameter",
            Self::IntactMyelinVsUnmyelinated => "intact_myelin_vs_unmyelinated",
            Self::Demyelination => "demyelination",
        }.into()
    }
}

#[derive(Deserialize)]
enum NeuronAxonalTransportCase {
    #[serde(rename = "anterograde")]
    Anterograde,
    #[serde(rename = "retrograde")]
    Retrograde,
}
impl NeuronAxonalTransportCase {
    fn argument(self) -> String {
        match self {
            Self::Anterograde => "anterograde",
            Self::Retrograde => "retrograde",
        }.into()
    }
}

#[derive(Deserialize)]
enum GliaCellTypeCase {
    #[serde(rename = "astrocyte")]
    Astrocyte,
    #[serde(rename = "oligodendrocyte")]
    Oligodendrocyte,
    #[serde(rename = "schwann")]
    Schwann,
    #[serde(rename = "microglia")]
    Microglia,
}
impl GliaCellTypeCase {
    fn argument(self) -> String {
        match self {
            Self::Astrocyte => "astrocyte",
            Self::Oligodendrocyte => "oligodendrocyte",
            Self::Schwann => "schwann",
            Self::Microglia => "microglia",
        }.into()
    }
}

#[derive(Deserialize)]
enum GliaAstrocyteCase {
    #[serde(rename = "potassium_buffering")]
    PotassiumBuffering,
    #[serde(rename = "glutamate_recycling")]
    GlutamateRecycling,
    #[serde(rename = "barrier_support")]
    BarrierSupport,
}
impl GliaAstrocyteCase {
    fn argument(self) -> String {
        match self {
            Self::PotassiumBuffering => "potassium_buffering",
            Self::GlutamateRecycling => "glutamate_recycling",
            Self::BarrierSupport => "barrier_support",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseKindCase {
    #[serde(rename = "electrical")]
    Electrical,
    #[serde(rename = "chemical")]
    Chemical,
}
impl SynapseKindCase {
    fn argument(self) -> String {
        match self {
            Self::Electrical => "electrical",
            Self::Chemical => "chemical",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseDeliveryCase {
    #[serde(rename = "directed")]
    Directed,
    #[serde(rename = "nondirected")]
    Nondirected,
}
impl SynapseDeliveryCase {
    fn argument(self) -> String {
        match self {
            Self::Directed => "directed",
            Self::Nondirected => "nondirected",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseReleaseStageCase {
    #[serde(rename = "action_potential")]
    ActionPotential,
    #[serde(rename = "presynaptic_depolarization")]
    PresynapticDepolarization,
    #[serde(rename = "voltage_gated_calcium_channel_opening")]
    VoltageGatedCalciumChannelOpening,
    #[serde(rename = "calcium_influx")]
    CalciumInflux,
    #[serde(rename = "vesicle_fusion")]
    VesicleFusion,
    #[serde(rename = "transmitter_release")]
    TransmitterRelease,
}
impl SynapseReleaseStageCase {
    fn argument(self) -> String {
        match self {
            Self::ActionPotential => "action_potential",
            Self::PresynapticDepolarization => "presynaptic_depolarization",
            Self::VoltageGatedCalciumChannelOpening => "voltage_gated_calcium_channel_opening",
            Self::CalciumInflux => "calcium_influx",
            Self::VesicleFusion => "vesicle_fusion",
            Self::TransmitterRelease => "transmitter_release",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseVesicleProteinsCase {
    #[serde(rename = "synapsin")]
    Synapsin,
    #[serde(rename = "rab")]
    Rab,
    #[serde(rename = "snare")]
    Snare,
    #[serde(rename = "synaptotagmin")]
    Synaptotagmin,
}
impl SynapseVesicleProteinsCase {
    fn argument(self) -> String {
        match self {
            Self::Synapsin => "synapsin",
            Self::Rab => "rab",
            Self::Snare => "snare",
            Self::Synaptotagmin => "synaptotagmin",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseCalciumEffectCase {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl SynapseCalciumEffectCase {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseClearanceCase {
    #[serde(rename = "acetylcholine")]
    Acetylcholine,
    #[serde(rename = "glutamate")]
    Glutamate,
    #[serde(rename = "norepinephrine")]
    Norepinephrine,
}
impl SynapseClearanceCase {
    fn argument(self) -> String {
        match self {
            Self::Acetylcholine => "acetylcholine",
            Self::Glutamate => "glutamate",
            Self::Norepinephrine => "norepinephrine",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapsePspCase {
    #[serde(rename = "fast_epsp")]
    FastEpsp,
    #[serde(rename = "slow_epsp")]
    SlowEpsp,
    #[serde(rename = "fast_ipsp")]
    FastIpsp,
    #[serde(rename = "slow_ipsp")]
    SlowIpsp,
}
impl SynapsePspCase {
    fn argument(self) -> String {
        match self {
            Self::FastEpsp => "fast_epsp",
            Self::SlowEpsp => "slow_epsp",
            Self::FastIpsp => "fast_ipsp",
            Self::SlowIpsp => "slow_ipsp",
        }.into()
    }
}

#[derive(Deserialize)]
enum SynapseNmdaCase {
    #[serde(rename = "agonists_absent")]
    AgonistsAbsent,
    #[serde(rename = "agonists_present_mg_blocked")]
    AgonistsPresentMgBlocked,
    #[serde(rename = "agonists_present_block_relieved")]
    AgonistsPresentBlockRelieved,
}
impl SynapseNmdaCase {
    fn argument(self) -> String {
        match self {
            Self::AgonistsAbsent => "agonists_absent",
            Self::AgonistsPresentMgBlocked => "agonists_present_mg_blocked",
            Self::AgonistsPresentBlockRelieved => "agonists_present_block_relieved",
        }.into()
    }
}

#[derive(Deserialize)]
enum PlasticityKindCase {
    #[serde(rename = "facilitation")]
    Facilitation,
    #[serde(rename = "depression")]
    Depression,
    #[serde(rename = "post_tetanic_potentiation")]
    PostTetanicPotentiation,
    #[serde(rename = "ltp")]
    Ltp,
    #[serde(rename = "ltd")]
    Ltd,
}
impl PlasticityKindCase {
    fn argument(self) -> String {
        match self {
            Self::Facilitation => "facilitation",
            Self::Depression => "depression",
            Self::PostTetanicPotentiation => "post_tetanic_potentiation",
            Self::Ltp => "ltp",
            Self::Ltd => "ltd",
        }.into()
    }
}

#[derive(Deserialize)]
enum PlasticityCa1Case {
    #[serde(rename = "strong")]
    Strong,
    #[serde(rename = "moderate_sustained")]
    ModerateSustained,
}
impl PlasticityCa1Case {
    fn argument(self) -> String {
        match self {
            Self::Strong => "strong",
            Self::ModerateSustained => "moderate_sustained",
        }.into()
    }
}

#[derive(Deserialize)]
enum PlasticityHabituationCase {
    #[serde(rename = "habituation")]
    Habituation,
    #[serde(rename = "sensitization")]
    Sensitization,
}
impl PlasticityHabituationCase {
    fn argument(self) -> String {
        match self {
            Self::Habituation => "habituation",
            Self::Sensitization => "sensitization",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransmitterFamilyCase {
    #[serde(rename = "acetylcholine")]
    Acetylcholine,
    #[serde(rename = "dopamine")]
    Dopamine,
    #[serde(rename = "norepinephrine")]
    Norepinephrine,
    #[serde(rename = "serotonin")]
    Serotonin,
    #[serde(rename = "glutamate")]
    Glutamate,
    #[serde(rename = "gaba")]
    Gaba,
    #[serde(rename = "glycine")]
    Glycine,
    #[serde(rename = "substance_p")]
    SubstanceP,
    #[serde(rename = "atp")]
    Atp,
    #[serde(rename = "adenosine")]
    Adenosine,
    #[serde(rename = "nitric_oxide")]
    NitricOxide,
    #[serde(rename = "endocannabinoid")]
    Endocannabinoid,
}
impl TransmitterFamilyCase {
    fn argument(self) -> String {
        match self {
            Self::Acetylcholine => "acetylcholine",
            Self::Dopamine => "dopamine",
            Self::Norepinephrine => "norepinephrine",
            Self::Serotonin => "serotonin",
            Self::Glutamate => "glutamate",
            Self::Gaba => "gaba",
            Self::Glycine => "glycine",
            Self::SubstanceP => "substance_p",
            Self::Atp => "atp",
            Self::Adenosine => "adenosine",
            Self::NitricOxide => "nitric_oxide",
            Self::Endocannabinoid => "endocannabinoid",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransmitterReceptorKindCase {
    #[serde(rename = "ionotropic")]
    Ionotropic,
    #[serde(rename = "metabotropic")]
    Metabotropic,
}
impl TransmitterReceptorKindCase {
    fn argument(self) -> String {
        match self {
            Self::Ionotropic => "ionotropic",
            Self::Metabotropic => "metabotropic",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransmitterSignalingCase {
    #[serde(rename = "nicotinic")]
    Nicotinic,
    #[serde(rename = "m1_m3_m5")]
    M1M3M5,
    #[serde(rename = "m2_m4")]
    M2M4,
    #[serde(rename = "d1_d5")]
    D1D5,
    #[serde(rename = "d2_d3_d4")]
    D2D3D4,
    #[serde(rename = "alpha1")]
    Alpha1,
    #[serde(rename = "alpha2")]
    Alpha2,
    #[serde(rename = "beta1_beta2_beta3")]
    Beta1Beta2Beta3,
    #[serde(rename = "ht1")]
    Ht1,
    #[serde(rename = "ht2")]
    Ht2,
    #[serde(rename = "ht3")]
    Ht3,
    #[serde(rename = "ht4_ht6_ht7")]
    Ht4Ht6Ht7,
    #[serde(rename = "ht5")]
    Ht5,
    #[serde(rename = "a1_a3")]
    A1A3,
    #[serde(rename = "a2a_a2b")]
    A2AA2B,
    #[serde(rename = "p2x")]
    P2X,
    #[serde(rename = "p2y")]
    P2Y,
    #[serde(rename = "mglur1_mglur5")]
    Mglur1Mglur5,
    #[serde(rename = "mglur2_mglur3")]
    Mglur2Mglur3,
    #[serde(rename = "mglur4_mglur6_mglur7_mglur8")]
    Mglur4Mglur6Mglur7Mglur8,
    #[serde(rename = "ampa_kainate")]
    AmpaKainate,
    #[serde(rename = "nmda")]
    Nmda,
    #[serde(rename = "gabaa")]
    Gabaa,
    #[serde(rename = "gabab")]
    Gabab,
    #[serde(rename = "glycine")]
    Glycine,
}
impl TransmitterSignalingCase {
    fn argument(self) -> String {
        match self {
            Self::Nicotinic => "nicotinic",
            Self::M1M3M5 => "m1_m3_m5",
            Self::M2M4 => "m2_m4",
            Self::D1D5 => "d1_d5",
            Self::D2D3D4 => "d2_d3_d4",
            Self::Alpha1 => "alpha1",
            Self::Alpha2 => "alpha2",
            Self::Beta1Beta2Beta3 => "beta1_beta2_beta3",
            Self::Ht1 => "ht1",
            Self::Ht2 => "ht2",
            Self::Ht3 => "ht3",
            Self::Ht4Ht6Ht7 => "ht4_ht6_ht7",
            Self::Ht5 => "ht5",
            Self::A1A3 => "a1_a3",
            Self::A2AA2B => "a2a_a2b",
            Self::P2X => "p2x",
            Self::P2Y => "p2y",
            Self::Mglur1Mglur5 => "mglur1_mglur5",
            Self::Mglur2Mglur3 => "mglur2_mglur3",
            Self::Mglur4Mglur6Mglur7Mglur8 => "mglur4_mglur6_mglur7_mglur8",
            Self::AmpaKainate => "ampa_kainate",
            Self::Nmda => "nmda",
            Self::Gabaa => "gabaa",
            Self::Gabab => "gabab",
            Self::Glycine => "glycine",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransmitterCatecholamineCase {
    #[serde(rename = "tyrosine")]
    Tyrosine,
    #[serde(rename = "l_dopa")]
    LDopa,
    #[serde(rename = "dopamine")]
    Dopamine,
    #[serde(rename = "norepinephrine")]
    Norepinephrine,
}
impl TransmitterCatecholamineCase {
    fn argument(self) -> String {
        match self {
            Self::Tyrosine => "tyrosine",
            Self::LDopa => "l_dopa",
            Self::Dopamine => "dopamine",
            Self::Norepinephrine => "norepinephrine",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransmitterPresynapticCase {
    #[serde(rename = "autoreceptor")]
    Autoreceptor,
    #[serde(rename = "heteroreceptor")]
    Heteroreceptor,
}
impl TransmitterPresynapticCase {
    fn argument(self) -> String {
        match self {
            Self::Autoreceptor => "autoreceptor",
            Self::Heteroreceptor => "heteroreceptor",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReflexCircuitCase {
    #[serde(rename = "serial")]
    Serial,
    #[serde(rename = "divergence")]
    Divergence,
    #[serde(rename = "convergence")]
    Convergence,
    #[serde(rename = "recurrent")]
    Recurrent,
}
impl ReflexCircuitCase {
    fn argument(self) -> String {
        match self {
            Self::Serial => "serial",
            Self::Divergence => "divergence",
            Self::Convergence => "convergence",
            Self::Recurrent => "recurrent",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReflexInhibitionCase {
    #[serde(rename = "collateral")]
    Collateral,
    #[serde(rename = "recurrent")]
    Recurrent,
}
impl ReflexInhibitionCase {
    fn argument(self) -> String {
        match self {
            Self::Collateral => "collateral",
            Self::Recurrent => "recurrent",
        }.into()
    }
}

#[derive(Deserialize)]
enum ReflexPresynapticModulationCase {
    #[serde(rename = "inhibition")]
    Inhibition,
    #[serde(rename = "facilitation")]
    Facilitation,
}
impl ReflexPresynapticModulationCase {
    fn argument(self) -> String {
        match self {
            Self::Inhibition => "inhibition",
            Self::Facilitation => "facilitation",
        }.into()
    }
}

#[derive(Deserialize)]
enum SensoryAscendingRouteCase {
    #[serde(rename = "fine_touch")]
    FineTouch,
    #[serde(rename = "conscious_proprioception")]
    ConsciousProprioception,
    #[serde(rename = "vibration")]
    Vibration,
    #[serde(rename = "pain")]
    Pain,
    #[serde(rename = "temperature")]
    Temperature,
    #[serde(rename = "crude_touch")]
    CrudeTouch,
}
impl SensoryAscendingRouteCase {
    fn argument(self) -> String {
        match self {
            Self::FineTouch => "fine_touch",
            Self::ConsciousProprioception => "conscious_proprioception",
            Self::Vibration => "vibration",
            Self::Pain => "pain",
            Self::Temperature => "temperature",
            Self::CrudeTouch => "crude_touch",
        }.into()
    }
}

#[derive(Deserialize)]
enum SensoryHypotheticalHemicordCase {
    #[serde(rename = "left")]
    Left,
    #[serde(rename = "right")]
    Right,
}
impl SensoryHypotheticalHemicordCase {
    fn argument(self) -> String {
        match self {
            Self::Left => "left",
            Self::Right => "right",
        }.into()
    }
}

#[derive(Deserialize)]
enum SensoryCortexMapCase {
    #[serde(rename = "leg_foot")]
    LegFoot,
    #[serde(rename = "trunk_arm")]
    TrunkArm,
    #[serde(rename = "face")]
    Face,
}
impl SensoryCortexMapCase {
    fn argument(self) -> String {
        match self {
            Self::LegFoot => "leg_foot",
            Self::TrunkArm => "trunk_arm",
            Self::Face => "face",
        }.into()
    }
}

#[derive(Deserialize)]
enum SensoryThalamicProjectionCase {
    #[serde(rename = "specific")]
    Specific,
    #[serde(rename = "nonspecific")]
    Nonspecific,
}
impl SensoryThalamicProjectionCase {
    fn argument(self) -> String {
        match self {
            Self::Specific => "specific",
            Self::Nonspecific => "nonspecific",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorMovementTypeCase {
    #[serde(rename = "reflex")]
    Reflex,
    #[serde(rename = "voluntary")]
    Voluntary,
    #[serde(rename = "rhythmic")]
    Rhythmic,
}
impl MotorMovementTypeCase {
    fn argument(self) -> String {
        match self {
            Self::Reflex => "reflex",
            Self::Voluntary => "voluntary",
            Self::Rhythmic => "rhythmic",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorControlLevelCase {
    #[serde(rename = "planning_network")]
    PlanningNetwork,
    #[serde(rename = "program_network")]
    ProgramNetwork,
    #[serde(rename = "execution_network")]
    ExecutionNetwork,
}
impl MotorControlLevelCase {
    fn argument(self) -> String {
        match self {
            Self::PlanningNetwork => "planning_network",
            Self::ProgramNetwork => "program_network",
            Self::ExecutionNetwork => "execution_network",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorMotorNeuronCase {
    #[serde(rename = "alpha")]
    Alpha,
    #[serde(rename = "gamma")]
    Gamma,
}
impl MotorMotorNeuronCase {
    fn argument(self) -> String {
        match self {
            Self::Alpha => "alpha",
            Self::Gamma => "gamma",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorSpindleResponseCase {
    #[serde(rename = "passive_stretch")]
    PassiveStretch,
    #[serde(rename = "gamma_at_fixed_muscle_length")]
    GammaAtFixedMuscleLength,
    #[serde(rename = "alpha_only_with_spindle_unloading")]
    AlphaOnlyWithSpindleUnloading,
    #[serde(rename = "alpha_gamma_coactivation")]
    AlphaGammaCoactivation,
}
impl MotorSpindleResponseCase {
    fn argument(self) -> String {
        match self {
            Self::PassiveStretch => "passive_stretch",
            Self::GammaAtFixedMuscleLength => "gamma_at_fixed_muscle_length",
            Self::AlphaOnlyWithSpindleUnloading => "alpha_only_with_spindle_unloading",
            Self::AlphaGammaCoactivation => "alpha_gamma_coactivation",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorStretchReflexCase {
    #[serde(rename = "tendon_reflex")]
    TendonReflex,
    #[serde(rename = "muscle_tone")]
    MuscleTone,
}
impl MotorStretchReflexCase {
    fn argument(self) -> String {
        match self {
            Self::TendonReflex => "tendon_reflex",
            Self::MuscleTone => "muscle_tone",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorCrossedExtensorCase {
    #[serde(rename = "left")]
    Left,
    #[serde(rename = "right")]
    Right,
}
impl MotorCrossedExtensorCase {
    fn argument(self) -> String {
        match self {
            Self::Left => "left",
            Self::Right => "right",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorReciprocalCase {
    #[serde(rename = "homonymous_motor")]
    HomonymousMotor,
    #[serde(rename = "antagonist_motor")]
    AntagonistMotor,
}
impl MotorReciprocalCase {
    fn argument(self) -> String {
        match self {
            Self::HomonymousMotor => "homonymous_motor",
            Self::AntagonistMotor => "antagonist_motor",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorSpinalShockCase {
    #[serde(rename = "early")]
    Early,
    #[serde(rename = "after_recovery")]
    AfterRecovery,
}
impl MotorSpinalShockCase {
    fn argument(self) -> String {
        match self {
            Self::Early => "early",
            Self::AfterRecovery => "after_recovery",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorRigidityCase {
    #[serde(rename = "alpha")]
    Alpha,
    #[serde(rename = "gamma")]
    Gamma,
}
impl MotorRigidityCase {
    fn argument(self) -> String {
        match self {
            Self::Alpha => "alpha",
            Self::Gamma => "gamma",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorBasalPathwayCase {
    #[serde(rename = "direct")]
    Direct,
    #[serde(rename = "indirect")]
    Indirect,
}
impl MotorBasalPathwayCase {
    fn argument(self) -> String {
        match self {
            Self::Direct => "direct",
            Self::Indirect => "indirect",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorBasalDopamineCase {
    #[serde(rename = "d1")]
    D1,
    #[serde(rename = "d2")]
    D2,
}
impl MotorBasalDopamineCase {
    fn argument(self) -> String {
        match self {
            Self::D1 => "d1",
            Self::D2 => "d2",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorCerebellarZoneCase {
    #[serde(rename = "vestibulocerebellum")]
    Vestibulocerebellum,
    #[serde(rename = "spinocerebellum")]
    Spinocerebellum,
    #[serde(rename = "cerebrocerebellum")]
    Cerebrocerebellum,
}
impl MotorCerebellarZoneCase {
    fn argument(self) -> String {
        match self {
            Self::Vestibulocerebellum => "vestibulocerebellum",
            Self::Spinocerebellum => "spinocerebellum",
            Self::Cerebrocerebellum => "cerebrocerebellum",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorCorticalRegionCase {
    #[serde(rename = "primary_motor")]
    PrimaryMotor,
    #[serde(rename = "premotor")]
    Premotor,
    #[serde(rename = "supplementary_motor")]
    SupplementaryMotor,
}
impl MotorCorticalRegionCase {
    fn argument(self) -> String {
        match self {
            Self::PrimaryMotor => "primary_motor",
            Self::Premotor => "premotor",
            Self::SupplementaryMotor => "supplementary_motor",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorCorticospinalCase {
    #[serde(rename = "lateral")]
    Lateral,
    #[serde(rename = "anterior")]
    Anterior,
}
impl MotorCorticospinalCase {
    fn argument(self) -> String {
        match self {
            Self::Lateral => "lateral",
            Self::Anterior => "anterior",
        }.into()
    }
}

#[derive(Deserialize)]
enum MotorIdealLesionCase {
    #[serde(rename = "upper_after_acute_phase")]
    UpperAfterAcutePhase,
    #[serde(rename = "lower")]
    Lower,
}
impl MotorIdealLesionCase {
    fn argument(self) -> String {
        match self {
            Self::UpperAfterAcutePhase => "upper_after_acute_phase",
            Self::Lower => "lower",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicBranchCase {
    #[serde(rename = "sympathetic")]
    Sympathetic,
    #[serde(rename = "parasympathetic")]
    Parasympathetic,
}
impl AutonomicBranchCase {
    fn argument(self) -> String {
        match self {
            Self::Sympathetic => "sympathetic",
            Self::Parasympathetic => "parasympathetic",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicTransmitterCase {
    #[serde(rename = "sympathetic_preganglionic")]
    SympatheticPreganglionic,
    #[serde(rename = "parasympathetic_preganglionic")]
    ParasympatheticPreganglionic,
    #[serde(rename = "parasympathetic_postganglionic")]
    ParasympatheticPostganglionic,
    #[serde(rename = "typical_sympathetic_postganglionic")]
    TypicalSympatheticPostganglionic,
    #[serde(rename = "sweat_gland_thermoregulatory")]
    SweatGlandThermoregulatory,
    #[serde(rename = "adrenal_medulla_preganglionic")]
    AdrenalMedullaPreganglionic,
}
impl AutonomicTransmitterCase {
    fn argument(self) -> String {
        match self {
            Self::SympatheticPreganglionic => "sympathetic_preganglionic",
            Self::ParasympatheticPreganglionic => "parasympathetic_preganglionic",
            Self::ParasympatheticPostganglionic => "parasympathetic_postganglionic",
            Self::TypicalSympatheticPostganglionic => "typical_sympathetic_postganglionic",
            Self::SweatGlandThermoregulatory => "sweat_gland_thermoregulatory",
            Self::AdrenalMedullaPreganglionic => "adrenal_medulla_preganglionic",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicCardiacCase {
    #[serde(rename = "sa_muscarinic")]
    SaMuscarinic,
    #[serde(rename = "sa_beta1")]
    SaBeta1,
    #[serde(rename = "av_muscarinic")]
    AvMuscarinic,
    #[serde(rename = "av_beta1")]
    AvBeta1,
    #[serde(rename = "myocardial_beta1")]
    MyocardialBeta1,
    #[serde(rename = "atrial_muscarinic")]
    AtrialMuscarinic,
}
impl AutonomicCardiacCase {
    fn argument(self) -> String {
        match self {
            Self::SaMuscarinic => "sa_muscarinic",
            Self::SaBeta1 => "sa_beta1",
            Self::AvMuscarinic => "av_muscarinic",
            Self::AvBeta1 => "av_beta1",
            Self::MyocardialBeta1 => "myocardial_beta1",
            Self::AtrialMuscarinic => "atrial_muscarinic",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicSmoothMuscleCase {
    #[serde(rename = "vascular_alpha1")]
    VascularAlpha1,
    #[serde(rename = "vascular_beta2")]
    VascularBeta2,
    #[serde(rename = "bronchial_muscarinic")]
    BronchialMuscarinic,
    #[serde(rename = "bronchial_beta2")]
    BronchialBeta2,
    #[serde(rename = "gi_wall_muscarinic")]
    GiWallMuscarinic,
    #[serde(rename = "gi_sphincter_alpha1")]
    GiSphincterAlpha1,
    #[serde(rename = "bladder_detrusor_muscarinic")]
    BladderDetrusorMuscarinic,
    #[serde(rename = "bladder_outlet_alpha1")]
    BladderOutletAlpha1,
    #[serde(rename = "iris_sphincter_muscarinic")]
    IrisSphincterMuscarinic,
    #[serde(rename = "iris_radial_alpha1")]
    IrisRadialAlpha1,
}
impl AutonomicSmoothMuscleCase {
    fn argument(self) -> String {
        match self {
            Self::VascularAlpha1 => "vascular_alpha1",
            Self::VascularBeta2 => "vascular_beta2",
            Self::BronchialMuscarinic => "bronchial_muscarinic",
            Self::BronchialBeta2 => "bronchial_beta2",
            Self::GiWallMuscarinic => "gi_wall_muscarinic",
            Self::GiSphincterAlpha1 => "gi_sphincter_alpha1",
            Self::BladderDetrusorMuscarinic => "bladder_detrusor_muscarinic",
            Self::BladderOutletAlpha1 => "bladder_outlet_alpha1",
            Self::IrisSphincterMuscarinic => "iris_sphincter_muscarinic",
            Self::IrisRadialAlpha1 => "iris_radial_alpha1",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicGlandCase {
    #[serde(rename = "salivary_parasympathetic")]
    SalivaryParasympathetic,
    #[serde(rename = "salivary_sympathetic")]
    SalivarySympathetic,
    #[serde(rename = "gi_gland_muscarinic")]
    GiGlandMuscarinic,
    #[serde(rename = "thermoregulatory_sweat_muscarinic")]
    ThermoregulatorySweatMuscarinic,
    #[serde(rename = "adrenal_medulla_nicotinic")]
    AdrenalMedullaNicotinic,
}
impl AutonomicGlandCase {
    fn argument(self) -> String {
        match self {
            Self::SalivaryParasympathetic => "salivary_parasympathetic",
            Self::SalivarySympathetic => "salivary_sympathetic",
            Self::GiGlandMuscarinic => "gi_gland_muscarinic",
            Self::ThermoregulatorySweatMuscarinic => "thermoregulatory_sweat_muscarinic",
            Self::AdrenalMedullaNicotinic => "adrenal_medulla_nicotinic",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicPupilCase {
    #[serde(rename = "parasympathetic")]
    Parasympathetic,
    #[serde(rename = "sympathetic")]
    Sympathetic,
}
impl AutonomicPupilCase {
    fn argument(self) -> String {
        match self {
            Self::Parasympathetic => "parasympathetic",
            Self::Sympathetic => "sympathetic",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicControlLevelCase {
    #[serde(rename = "spinal_cord")]
    SpinalCord,
    #[serde(rename = "brainstem")]
    Brainstem,
    #[serde(rename = "hypothalamus")]
    Hypothalamus,
    #[serde(rename = "limbic_cortex")]
    LimbicCortex,
}
impl AutonomicControlLevelCase {
    fn argument(self) -> String {
        match self {
            Self::SpinalCord => "spinal_cord",
            Self::Brainstem => "brainstem",
            Self::Hypothalamus => "hypothalamus",
            Self::LimbicCortex => "limbic_cortex",
        }.into()
    }
}

#[derive(Deserialize)]
enum AutonomicThirstCase {
    #[serde(rename = "reduced_effective_volume")]
    ReducedEffectiveVolume,
    #[serde(rename = "increased_plasma_osmolality")]
    IncreasedPlasmaOsmolality,
}
impl AutonomicThirstCase {
    fn argument(self) -> String {
        match self {
            Self::ReducedEffectiveVolume => "reduced_effective_volume",
            Self::IncreasedPlasmaOsmolality => "increased_plasma_osmolality",
        }.into()
    }
}

#[derive(Deserialize)]
enum EegBandReferenceCase {
    #[serde(rename = "alpha")]
    Alpha,
    #[serde(rename = "beta")]
    Beta,
    #[serde(rename = "theta")]
    Theta,
    #[serde(rename = "delta")]
    Delta,
}
impl EegBandReferenceCase {
    fn argument(self) -> String {
        match self {
            Self::Alpha => "alpha",
            Self::Beta => "beta",
            Self::Theta => "theta",
            Self::Delta => "delta",
        }.into()
    }
}

#[derive(Deserialize)]
enum EegAlphaBlockCase {
    #[serde(rename = "relaxed_eyes_closed")]
    RelaxedEyesClosed,
    #[serde(rename = "eyes_open_attention")]
    EyesOpenAttention,
}
impl EegAlphaBlockCase {
    fn argument(self) -> String {
        match self {
            Self::RelaxedEyesClosed => "relaxed_eyes_closed",
            Self::EyesOpenAttention => "eyes_open_attention",
        }.into()
    }
}

#[derive(Deserialize)]
enum SleepStageCase {
    #[serde(rename = "n1")]
    N1,
    #[serde(rename = "n2")]
    N2,
    #[serde(rename = "n3")]
    N3,
    #[serde(rename = "rem")]
    Rem,
}
impl SleepStageCase {
    fn argument(self) -> String {
        match self {
            Self::N1 => "n1",
            Self::N2 => "n2",
            Self::N3 => "n3",
            Self::Rem => "rem",
        }.into()
    }
}

#[derive(Deserialize)]
enum SleepNremRemCase {
    #[serde(rename = "nrem")]
    Nrem,
    #[serde(rename = "rem")]
    Rem,
}
impl SleepNremRemCase {
    fn argument(self) -> String {
        match self {
            Self::Nrem => "nrem",
            Self::Rem => "rem",
        }.into()
    }
}

#[derive(Deserialize)]
enum SleepWakeControllerCase {
    #[serde(rename = "aras")]
    Aras,
    #[serde(rename = "orexin_neurons")]
    OrexinNeurons,
    #[serde(rename = "locus_coeruleus")]
    LocusCoeruleus,
    #[serde(rename = "tuberomammillary")]
    Tuberomammillary,
    #[serde(rename = "vlpo")]
    Vlpo,
    #[serde(rename = "scn")]
    Scn,
}
impl SleepWakeControllerCase {
    fn argument(self) -> String {
        match self {
            Self::Aras => "aras",
            Self::OrexinNeurons => "orexin_neurons",
            Self::LocusCoeruleus => "locus_coeruleus",
            Self::Tuberomammillary => "tuberomammillary",
            Self::Vlpo => "vlpo",
            Self::Scn => "scn",
        }.into()
    }
}

#[derive(Deserialize)]
enum LearningTypeCase {
    #[serde(rename = "habituation")]
    Habituation,
    #[serde(rename = "sensitization")]
    Sensitization,
    #[serde(rename = "classical_conditioning")]
    ClassicalConditioning,
    #[serde(rename = "operant_conditioning")]
    OperantConditioning,
}
impl LearningTypeCase {
    fn argument(self) -> String {
        match self {
            Self::Habituation => "habituation",
            Self::Sensitization => "sensitization",
            Self::ClassicalConditioning => "classical_conditioning",
            Self::OperantConditioning => "operant_conditioning",
        }.into()
    }
}

#[derive(Deserialize)]
enum MemoryTypeCase {
    #[serde(rename = "episodic")]
    Episodic,
    #[serde(rename = "semantic")]
    Semantic,
    #[serde(rename = "procedural")]
    Procedural,
}
impl MemoryTypeCase {
    fn argument(self) -> String {
        match self {
            Self::Episodic => "episodic",
            Self::Semantic => "semantic",
            Self::Procedural => "procedural",
        }.into()
    }
}

#[derive(Deserialize)]
enum MemoryTimeScaleCase {
    #[serde(rename = "working")]
    Working,
    #[serde(rename = "long_term")]
    LongTerm,
}
impl MemoryTimeScaleCase {
    fn argument(self) -> String {
        match self {
            Self::Working => "working",
            Self::LongTerm => "long_term",
        }.into()
    }
}

#[derive(Deserialize)]
enum LanguageRegionCase {
    #[serde(rename = "broca")]
    Broca,
    #[serde(rename = "wernicke")]
    Wernicke,
    #[serde(rename = "angular_gyrus")]
    AngularGyrus,
    #[serde(rename = "posterior_middle_frontal")]
    PosteriorMiddleFrontal,
}
impl LanguageRegionCase {
    fn argument(self) -> String {
        match self {
            Self::Broca => "broca",
            Self::Wernicke => "wernicke",
            Self::AngularGyrus => "angular_gyrus",
            Self::PosteriorMiddleFrontal => "posterior_middle_frontal",
        }.into()
    }
}

#[derive(Deserialize)]
enum LanguageIdealProfileCase {
    #[serde(rename = "broca")]
    Broca,
    #[serde(rename = "wernicke")]
    Wernicke,
    #[serde(rename = "angular_gyrus")]
    AngularGyrus,
    #[serde(rename = "posterior_middle_frontal")]
    PosteriorMiddleFrontal,
}
impl LanguageIdealProfileCase {
    fn argument(self) -> String {
        match self {
            Self::Broca => "broca",
            Self::Wernicke => "wernicke",
            Self::AngularGyrus => "angular_gyrus",
            Self::PosteriorMiddleFrontal => "posterior_middle_frontal",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuronRegionInput {
    region: Option<NeuronRegionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuronFiberProfileInput {
    fiber: Option<NeuronFiberProfileCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuronConductionFactorInput {
    factor: Option<NeuronConductionFactorCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuronAxonalTransportInput {
    direction: Option<NeuronAxonalTransportCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GliaCellTypeInput {
    cell: Option<GliaCellTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GliaAstrocyteInput {
    task: Option<GliaAstrocyteCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseKindInput {
    kind: Option<SynapseKindCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseDeliveryInput {
    kind: Option<SynapseDeliveryCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseReleaseStageInput {
    stage: Option<SynapseReleaseStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseVesicleProteinsInput {
    protein: Option<SynapseVesicleProteinsCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseCalciumEffectInput {
    calcium_influx: Option<SynapseCalciumEffectCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseClearanceInput {
    transmitter: Option<SynapseClearanceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapsePspInput {
    kind: Option<SynapsePspCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseNmdaInput {
    state: Option<SynapseNmdaCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlasticityKindInput {
    kind: Option<PlasticityKindCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlasticityCa1Input {
    calcium_pattern: Option<PlasticityCa1Case>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlasticityHabituationInput {
    kind: Option<PlasticityHabituationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransmitterFamilyInput {
    transmitter: Option<TransmitterFamilyCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransmitterReceptorKindInput {
    kind: Option<TransmitterReceptorKindCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransmitterSignalingInput {
    receptor: Option<TransmitterSignalingCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransmitterCatecholamineInput {
    substrate: Option<TransmitterCatecholamineCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransmitterPresynapticInput {
    kind: Option<TransmitterPresynapticCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReflexCircuitInput {
    kind: Option<ReflexCircuitCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReflexInhibitionInput {
    kind: Option<ReflexInhibitionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReflexPresynapticModulationInput {
    kind: Option<ReflexPresynapticModulationCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SensoryAscendingRouteInput {
    modality: Option<SensoryAscendingRouteCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SensoryHypotheticalHemicordInput {
    side: Option<SensoryHypotheticalHemicordCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SensoryCortexMapInput {
    body_region: Option<SensoryCortexMapCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SensoryThalamicProjectionInput {
    kind: Option<SensoryThalamicProjectionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorMovementTypeInput {
    kind: Option<MotorMovementTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorControlLevelInput {
    level: Option<MotorControlLevelCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorMotorNeuronInput {
    kind: Option<MotorMotorNeuronCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorSpindleResponseInput {
    condition: Option<MotorSpindleResponseCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorStretchReflexInput {
    kind: Option<MotorStretchReflexCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorCrossedExtensorInput {
    stimulated_side: Option<MotorCrossedExtensorCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorReciprocalInput {
    target: Option<MotorReciprocalCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorSpinalShockInput {
    phase: Option<MotorSpinalShockCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorRigidityInput {
    kind: Option<MotorRigidityCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorBasalPathwayInput {
    path: Option<MotorBasalPathwayCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorBasalDopamineInput {
    receptor: Option<MotorBasalDopamineCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorCerebellarZoneInput {
    zone: Option<MotorCerebellarZoneCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorCorticalRegionInput {
    region: Option<MotorCorticalRegionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorCorticospinalInput {
    tract: Option<MotorCorticospinalCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotorIdealLesionInput {
    site: Option<MotorIdealLesionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicBranchInput {
    branch: Option<AutonomicBranchCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicTransmitterInput {
    site: Option<AutonomicTransmitterCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicCardiacInput {
    target: Option<AutonomicCardiacCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicSmoothMuscleInput {
    target: Option<AutonomicSmoothMuscleCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicGlandInput {
    target: Option<AutonomicGlandCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicPupilInput {
    target: Option<AutonomicPupilCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicControlLevelInput {
    level: Option<AutonomicControlLevelCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AutonomicThirstInput {
    stimulus: Option<AutonomicThirstCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EegBandReferenceInput {
    band: Option<EegBandReferenceCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EegAlphaBlockInput {
    state: Option<EegAlphaBlockCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SleepStageInput {
    stage: Option<SleepStageCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SleepNremRemInput {
    state: Option<SleepNremRemCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SleepWakeControllerInput {
    node: Option<SleepWakeControllerCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct LearningTypeInput {
    kind: Option<LearningTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MemoryTypeInput {
    kind: Option<MemoryTypeCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MemoryTimeScaleInput {
    kind: Option<MemoryTimeScaleCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct LanguageRegionInput {
    region: Option<LanguageRegionCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct LanguageIdealProfileInput {
    region: Option<LanguageIdealProfileCase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuronTransitTimeInput {
    constant_speed_path: Option<bool>,
    distance_mm: Option<i64>,
    speed_mm_per_s: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseTriggerSumInput {
    linear_trigger_zone_model: Option<bool>,
    baseline_uv: Option<i64>,
    first_delta_uv: Option<i64>,
    second_delta_uv: Option<i64>,
    threshold_uv: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct SynapseChlorideDirectionInput {
    passive_chloride_only: Option<bool>,
    vm_uv: Option<i64>,
    ecl_uv: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReflexCentralDelayInput {
    complete_additive_delay_model: Option<bool>,
    reaction_us: Option<i64>,
    afferent_us: Option<i64>,
    efferent_us: Option<i64>,
    effector_us: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EegBandAtFrequencyInput {
    printed_frequency_ranges: Option<bool>,
    frequency_millihz: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "neural.neuron.region" => {
            let v: NeuronRegionInput = serde_json::from_str(input)?;
            vec![v.region.map(NeuronRegionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.neuron.fiber_profile" => {
            let v: NeuronFiberProfileInput = serde_json::from_str(input)?;
            vec![v.fiber.map(NeuronFiberProfileCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.neuron.conduction_factor" => {
            let v: NeuronConductionFactorInput = serde_json::from_str(input)?;
            vec![v.factor.map(NeuronConductionFactorCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.neuron.axonal_transport" => {
            let v: NeuronAxonalTransportInput = serde_json::from_str(input)?;
            vec![v.direction.map(NeuronAxonalTransportCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.glia.cell_type" => {
            let v: GliaCellTypeInput = serde_json::from_str(input)?;
            vec![v.cell.map(GliaCellTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.glia.astrocyte" => {
            let v: GliaAstrocyteInput = serde_json::from_str(input)?;
            vec![v.task.map(GliaAstrocyteCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.kind" => {
            let v: SynapseKindInput = serde_json::from_str(input)?;
            vec![v.kind.map(SynapseKindCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.delivery" => {
            let v: SynapseDeliveryInput = serde_json::from_str(input)?;
            vec![v.kind.map(SynapseDeliveryCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.release_stage" => {
            let v: SynapseReleaseStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(SynapseReleaseStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.vesicle_proteins" => {
            let v: SynapseVesicleProteinsInput = serde_json::from_str(input)?;
            vec![v.protein.map(SynapseVesicleProteinsCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.calcium_effect" => {
            let v: SynapseCalciumEffectInput = serde_json::from_str(input)?;
            vec![v.calcium_influx.map(SynapseCalciumEffectCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.clearance" => {
            let v: SynapseClearanceInput = serde_json::from_str(input)?;
            vec![v.transmitter.map(SynapseClearanceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.psp" => {
            let v: SynapsePspInput = serde_json::from_str(input)?;
            vec![v.kind.map(SynapsePspCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.synapse.nmda" => {
            let v: SynapseNmdaInput = serde_json::from_str(input)?;
            vec![v.state.map(SynapseNmdaCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.plasticity.kind" => {
            let v: PlasticityKindInput = serde_json::from_str(input)?;
            vec![v.kind.map(PlasticityKindCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.plasticity.ca1" => {
            let v: PlasticityCa1Input = serde_json::from_str(input)?;
            vec![v.calcium_pattern.map(PlasticityCa1Case::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.plasticity.habituation" => {
            let v: PlasticityHabituationInput = serde_json::from_str(input)?;
            vec![v.kind.map(PlasticityHabituationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.transmitter.family" => {
            let v: TransmitterFamilyInput = serde_json::from_str(input)?;
            vec![v.transmitter.map(TransmitterFamilyCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.transmitter.receptor_kind" => {
            let v: TransmitterReceptorKindInput = serde_json::from_str(input)?;
            vec![v.kind.map(TransmitterReceptorKindCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.transmitter.signaling" => {
            let v: TransmitterSignalingInput = serde_json::from_str(input)?;
            vec![v.receptor.map(TransmitterSignalingCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.transmitter.catecholamine" => {
            let v: TransmitterCatecholamineInput = serde_json::from_str(input)?;
            vec![v.substrate.map(TransmitterCatecholamineCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.transmitter.presynaptic" => {
            let v: TransmitterPresynapticInput = serde_json::from_str(input)?;
            vec![v.kind.map(TransmitterPresynapticCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.reflex.circuit" => {
            let v: ReflexCircuitInput = serde_json::from_str(input)?;
            vec![v.kind.map(ReflexCircuitCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.reflex.inhibition" => {
            let v: ReflexInhibitionInput = serde_json::from_str(input)?;
            vec![v.kind.map(ReflexInhibitionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.reflex.presynaptic_modulation" => {
            let v: ReflexPresynapticModulationInput = serde_json::from_str(input)?;
            vec![v.kind.map(ReflexPresynapticModulationCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sensory.ascending_route" => {
            let v: SensoryAscendingRouteInput = serde_json::from_str(input)?;
            vec![v.modality.map(SensoryAscendingRouteCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sensory.hypothetical_hemicord" => {
            let v: SensoryHypotheticalHemicordInput = serde_json::from_str(input)?;
            vec![v.side.map(SensoryHypotheticalHemicordCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sensory.cortex_map" => {
            let v: SensoryCortexMapInput = serde_json::from_str(input)?;
            vec![v.body_region.map(SensoryCortexMapCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sensory.thalamic_projection" => {
            let v: SensoryThalamicProjectionInput = serde_json::from_str(input)?;
            vec![v.kind.map(SensoryThalamicProjectionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.movement_type" => {
            let v: MotorMovementTypeInput = serde_json::from_str(input)?;
            vec![v.kind.map(MotorMovementTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.control_level" => {
            let v: MotorControlLevelInput = serde_json::from_str(input)?;
            vec![v.level.map(MotorControlLevelCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.motor_neuron" => {
            let v: MotorMotorNeuronInput = serde_json::from_str(input)?;
            vec![v.kind.map(MotorMotorNeuronCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.spindle_response" => {
            let v: MotorSpindleResponseInput = serde_json::from_str(input)?;
            vec![v.condition.map(MotorSpindleResponseCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.stretch_reflex" => {
            let v: MotorStretchReflexInput = serde_json::from_str(input)?;
            vec![v.kind.map(MotorStretchReflexCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.crossed_extensor" => {
            let v: MotorCrossedExtensorInput = serde_json::from_str(input)?;
            vec![v.stimulated_side.map(MotorCrossedExtensorCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.reciprocal" => {
            let v: MotorReciprocalInput = serde_json::from_str(input)?;
            vec![v.target.map(MotorReciprocalCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.spinal_shock" => {
            let v: MotorSpinalShockInput = serde_json::from_str(input)?;
            vec![v.phase.map(MotorSpinalShockCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.rigidity" => {
            let v: MotorRigidityInput = serde_json::from_str(input)?;
            vec![v.kind.map(MotorRigidityCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.basal_pathway" => {
            let v: MotorBasalPathwayInput = serde_json::from_str(input)?;
            vec![v.path.map(MotorBasalPathwayCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.basal_dopamine" => {
            let v: MotorBasalDopamineInput = serde_json::from_str(input)?;
            vec![v.receptor.map(MotorBasalDopamineCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.cerebellar_zone" => {
            let v: MotorCerebellarZoneInput = serde_json::from_str(input)?;
            vec![v.zone.map(MotorCerebellarZoneCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.cortical_region" => {
            let v: MotorCorticalRegionInput = serde_json::from_str(input)?;
            vec![v.region.map(MotorCorticalRegionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.corticospinal" => {
            let v: MotorCorticospinalInput = serde_json::from_str(input)?;
            vec![v.tract.map(MotorCorticospinalCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.motor.ideal_lesion" => {
            let v: MotorIdealLesionInput = serde_json::from_str(input)?;
            vec![v.site.map(MotorIdealLesionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.branch" => {
            let v: AutonomicBranchInput = serde_json::from_str(input)?;
            vec![v.branch.map(AutonomicBranchCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.transmitter" => {
            let v: AutonomicTransmitterInput = serde_json::from_str(input)?;
            vec![v.site.map(AutonomicTransmitterCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.cardiac" => {
            let v: AutonomicCardiacInput = serde_json::from_str(input)?;
            vec![v.target.map(AutonomicCardiacCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.smooth_muscle" => {
            let v: AutonomicSmoothMuscleInput = serde_json::from_str(input)?;
            vec![v.target.map(AutonomicSmoothMuscleCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.gland" => {
            let v: AutonomicGlandInput = serde_json::from_str(input)?;
            vec![v.target.map(AutonomicGlandCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.pupil" => {
            let v: AutonomicPupilInput = serde_json::from_str(input)?;
            vec![v.target.map(AutonomicPupilCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.control_level" => {
            let v: AutonomicControlLevelInput = serde_json::from_str(input)?;
            vec![v.level.map(AutonomicControlLevelCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.autonomic.thirst" => {
            let v: AutonomicThirstInput = serde_json::from_str(input)?;
            vec![v.stimulus.map(AutonomicThirstCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.eeg.band_reference" => {
            let v: EegBandReferenceInput = serde_json::from_str(input)?;
            vec![v.band.map(EegBandReferenceCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.eeg.alpha_block" => {
            let v: EegAlphaBlockInput = serde_json::from_str(input)?;
            vec![v.state.map(EegAlphaBlockCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sleep.stage" => {
            let v: SleepStageInput = serde_json::from_str(input)?;
            vec![v.stage.map(SleepStageCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sleep.nrem_rem" => {
            let v: SleepNremRemInput = serde_json::from_str(input)?;
            vec![v.state.map(SleepNremRemCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.sleep.wake_controller" => {
            let v: SleepWakeControllerInput = serde_json::from_str(input)?;
            vec![v.node.map(SleepWakeControllerCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.learning.type" => {
            let v: LearningTypeInput = serde_json::from_str(input)?;
            vec![v.kind.map(LearningTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.memory.type" => {
            let v: MemoryTypeInput = serde_json::from_str(input)?;
            vec![v.kind.map(MemoryTypeCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.memory.time_scale" => {
            let v: MemoryTimeScaleInput = serde_json::from_str(input)?;
            vec![v.kind.map(MemoryTimeScaleCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.language.region" => {
            let v: LanguageRegionInput = serde_json::from_str(input)?;
            vec![v.region.map(LanguageRegionCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.language.ideal_profile" => {
            let v: LanguageIdealProfileInput = serde_json::from_str(input)?;
            vec![v.region.map(LanguageIdealProfileCase::argument).unwrap_or_else(|| "missing".into())]
        }
        "neural.neuron.transit_time" => {
            let v: NeuronTransitTimeInput = serde_json::from_str(input)?;
            vec![arg(v.constant_speed_path),
                 arg(v.distance_mm),
                 arg(v.speed_mm_per_s)]
        }
        "neural.synapse.trigger_sum" => {
            let v: SynapseTriggerSumInput = serde_json::from_str(input)?;
            vec![arg(v.linear_trigger_zone_model),
                 arg(v.baseline_uv),
                 arg(v.first_delta_uv),
                 arg(v.second_delta_uv),
                 arg(v.threshold_uv)]
        }
        "neural.synapse.chloride_direction" => {
            let v: SynapseChlorideDirectionInput = serde_json::from_str(input)?;
            vec![arg(v.passive_chloride_only),
                 arg(v.vm_uv),
                 arg(v.ecl_uv)]
        }
        "neural.reflex.central_delay" => {
            let v: ReflexCentralDelayInput = serde_json::from_str(input)?;
            vec![arg(v.complete_additive_delay_model),
                 arg(v.reaction_us),
                 arg(v.afferent_us),
                 arg(v.efferent_us),
                 arg(v.effector_us)]
        }
        "neural.eeg.band_at_frequency" => {
            let v: EegBandAtFrequencyInput = serde_json::from_str(input)?;
            vec![arg(v.printed_frequency_ranges),
                 arg(v.frequency_millihz)]
        }
        _ => return Err("unknown neural rule".into()),
    };
    Ok(args)
}
