use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum Phase {
    #[serde(rename = "isovolumic_contraction")]
    IsovolumicContraction,
    #[serde(rename = "rapid_ejection")]
    RapidEjection,
    #[serde(rename = "reduced_ejection")]
    ReducedEjection,
    #[serde(rename = "isovolumic_relaxation")]
    IsovolumicRelaxation,
    #[serde(rename = "rapid_filling")]
    RapidFilling,
    #[serde(rename = "reduced_filling")]
    ReducedFilling,
    #[serde(rename = "atrial_systole")]
    AtrialSystole,
}
impl Phase {
    fn argument(self) -> String {
        match self {
            Self::IsovolumicContraction => "isovolumic_contraction",
            Self::RapidEjection => "rapid_ejection",
            Self::ReducedEjection => "reduced_ejection",
            Self::IsovolumicRelaxation => "isovolumic_relaxation",
            Self::RapidFilling => "rapid_filling",
            Self::ReducedFilling => "reduced_filling",
            Self::AtrialSystole => "atrial_systole",
        }.into()
    }
}

#[derive(Deserialize)]
enum Load {
    #[serde(rename = "preload")]
    Preload,
    #[serde(rename = "afterload")]
    Afterload,
    #[serde(rename = "contractility")]
    Contractility,
}
impl Load {
    fn argument(self) -> String {
        match self {
            Self::Preload => "preload",
            Self::Afterload => "afterload",
            Self::Contractility => "contractility",
        }.into()
    }
}

#[derive(Deserialize)]
enum Change {
    #[serde(rename = "increase")]
    Increase,
    #[serde(rename = "decrease")]
    Decrease,
}
impl Change {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase",
            Self::Decrease => "decrease",
        }.into()
    }
}

#[derive(Deserialize)]
enum Sound {
    #[serde(rename = "s1")]
    S1,
    #[serde(rename = "s2")]
    S2,
    #[serde(rename = "s3")]
    S3,
    #[serde(rename = "s4")]
    S4,
}
impl Sound {
    fn argument(self) -> String {
        match self {
            Self::S1 => "s1",
            Self::S2 => "s2",
            Self::S3 => "s3",
            Self::S4 => "s4",
        }.into()
    }
}

#[derive(Deserialize)]
enum Myocyte {
    #[serde(rename = "ventricular")]
    Ventricular,
    #[serde(rename = "sinoatrial")]
    Sinoatrial,
    #[serde(rename = "purkinje")]
    Purkinje,
}
impl Myocyte {
    fn argument(self) -> String {
        match self {
            Self::Ventricular => "ventricular",
            Self::Sinoatrial => "sinoatrial",
            Self::Purkinje => "purkinje",
        }.into()
    }
}

#[derive(Deserialize)]
enum Refractory {
    #[serde(rename = "effective")]
    Effective,
    #[serde(rename = "relative")]
    Relative,
    #[serde(rename = "supernormal")]
    Supernormal,
    #[serde(rename = "recovered")]
    Recovered,
}
impl Refractory {
    fn argument(self) -> String {
        match self {
            Self::Effective => "effective",
            Self::Relative => "relative",
            Self::Supernormal => "supernormal",
            Self::Recovered => "recovered",
        }.into()
    }
}

#[derive(Deserialize)]
enum Ecg {
    #[serde(rename = "p")]
    P,
    #[serde(rename = "qrs")]
    Qrs,
    #[serde(rename = "t")]
    T,
    #[serde(rename = "u")]
    U,
    #[serde(rename = "pr_interval")]
    PrInterval,
    #[serde(rename = "pr_segment")]
    PrSegment,
    #[serde(rename = "qt")]
    Qt,
    #[serde(rename = "st")]
    St,
}
impl Ecg {
    fn argument(self) -> String {
        match self {
            Self::P => "p",
            Self::Qrs => "qrs",
            Self::T => "t",
            Self::U => "u",
            Self::PrInterval => "pr_interval",
            Self::PrSegment => "pr_segment",
            Self::Qt => "qt",
            Self::St => "st",
        }.into()
    }
}

#[derive(Deserialize)]
enum Vessel {
    #[serde(rename = "elastic")]
    Elastic,
    #[serde(rename = "distribution")]
    Distribution,
    #[serde(rename = "pre_resistance")]
    PreResistance,
    #[serde(rename = "sphincter")]
    Sphincter,
    #[serde(rename = "exchange")]
    Exchange,
    #[serde(rename = "post_resistance")]
    PostResistance,
    #[serde(rename = "capacitance")]
    Capacitance,
    #[serde(rename = "shunt")]
    Shunt,
}
impl Vessel {
    fn argument(self) -> String {
        match self {
            Self::Elastic => "elastic",
            Self::Distribution => "distribution",
            Self::PreResistance => "pre_resistance",
            Self::Sphincter => "sphincter",
            Self::Exchange => "exchange",
            Self::PostResistance => "post_resistance",
            Self::Capacitance => "capacitance",
            Self::Shunt => "shunt",
        }.into()
    }
}

#[derive(Deserialize)]
enum Receptor {
    #[serde(rename = "cardiac_beta1")]
    CardiacBeta1,
    #[serde(rename = "cardiac_m")]
    CardiacM,
    #[serde(rename = "vascular_alpha1")]
    VascularAlpha1,
    #[serde(rename = "vascular_beta2")]
    VascularBeta2,
    #[serde(rename = "vascular_v1")]
    VascularV1,
    #[serde(rename = "renal_v2")]
    RenalV2,
}
impl Receptor {
    fn argument(self) -> String {
        match self {
            Self::CardiacBeta1 => "cardiac_beta1",
            Self::CardiacM => "cardiac_m",
            Self::VascularAlpha1 => "vascular_alpha1",
            Self::VascularBeta2 => "vascular_beta2",
            Self::VascularV1 => "vascular_v1",
            Self::RenalV2 => "renal_v2",
        }.into()
    }
}

#[derive(Deserialize)]
enum RasEnzyme {
    #[serde(rename = "renin")]
    Renin,
    #[serde(rename = "ace")]
    Ace,
}
impl RasEnzyme {
    fn argument(self) -> String {
        match self {
            Self::Renin => "renin",
            Self::Ace => "ace",
        }.into()
    }
}

#[derive(Deserialize)]
enum Bed {
    #[serde(rename = "systemic_local")]
    SystemicLocal,
    #[serde(rename = "pulmonary_local")]
    PulmonaryLocal,
}
impl Bed {
    fn argument(self) -> String {
        match self {
            Self::SystemicLocal => "systemic_local",
            Self::PulmonaryLocal => "pulmonary_local",
        }.into()
    }
}

#[derive(Deserialize)]
enum Ventricle {
    #[serde(rename = "left")]
    Left,
    #[serde(rename = "right")]
    Right,
}
impl Ventricle {
    fn argument(self) -> String {
        match self {
            Self::Left => "left",
            Self::Right => "right",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpCycleDurationInput {
    heart_rate_bpm: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpPhaseInput {
    phase: Option<Phase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpStrokeMetricsInput {
    edv_ml: Option<i64>,
    esv_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpCardiacOutputInput {
    stroke_volume_ml: Option<i64>,
    heart_rate_bpm: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpCardiacIndexInput {
    output_ml_per_min: Option<i64>,
    body_surface_cm2: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpReserveInput {
    rest_output_ml_per_min: Option<i64>,
    max_output_ml_per_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpLoadEffectInput {
    controlled_ascending_model: Option<bool>,
    factor: Option<Load>,
    change: Option<Change>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpWorkInput {
    pressure_work_only: Option<bool>,
    stroke_volume_ml: Option<i64>,
    mean_arterial_mmhg: Option<i64>,
    mean_atrial_mmhg: Option<i64>,
    heart_rate_bpm: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PumpHeartSoundInput {
    sound: Option<Sound>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ElectricPhaseCurrentInput {
    cell: Option<Myocyte>,
    phase: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ElectricPhase4RampInput {
    linear_ramp_model: Option<bool>,
    maximum_diastolic_mv: Option<i64>,
    threshold_mv: Option<i64>,
    depolarization_mv_per_s: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ElectricConductionPathInput {
    normal_conduction_model: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ElectricRefractoryInput {
    phase: Option<Refractory>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ElectricEcgInput {
    component: Option<Ecg>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VascularFunctionInput {
    kind: Option<Vessel>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FlowVelocityInput {
    flow_ul_per_s: Option<i64>,
    total_area_mm2: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FlowResistanceInput {
    linear_pressure_flow_model: Option<bool>,
    upstream_mmhg: Option<i64>,
    downstream_mmhg: Option<i64>,
    resistance_mmhg_min_per_l: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FlowRadiusRatioInput {
    rigid_laminar_same_other_factors: Option<bool>,
    before_radius_um: Option<i64>,
    after_radius_um: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FlowReynoldsInput {
    pipe_model: Option<bool>,
    density_kg_per_m3: Option<i64>,
    mean_speed_mm_per_s: Option<i64>,
    diameter_mm: Option<i64>,
    viscosity_micro_pa_s: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PressureMetricsInput {
    systolic_mmhg: Option<i64>,
    diastolic_mmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MicrocirculationFiltrationInput {
    classical_four_pressure_model: Option<bool>,
    capillary_mmhg: Option<i64>,
    interstitial_mmhg: Option<i64>,
    plasma_oncotic_mmhg: Option<i64>,
    interstitial_oncotic_mmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationBaroreflexInput {
    intact_acute_reflex_model: Option<bool>,
    pressure_change: Option<Change>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationReceptorInput {
    receptor: Option<Receptor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationRasStepInput {
    enzyme: Option<RasEnzyme>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OrganLocalHypoxiaInput {
    local_response_model: Option<bool>,
    bed: Option<Bed>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OrganCerebralPerfusionInput {
    map_mmhg: Option<i64>,
    icp_mmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OrganCoronaryPhaseInput {
    ventricle: Option<Ventricle>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "circulation.pump.cycle_duration" => {
            let v: PumpCycleDurationInput = serde_json::from_str(input)?;
            vec![arg(v.heart_rate_bpm)]
        }
        "circulation.pump.phase" => {
            let v: PumpPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(Phase::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.pump.stroke_metrics" => {
            let v: PumpStrokeMetricsInput = serde_json::from_str(input)?;
            vec![arg(v.edv_ml),
                 arg(v.esv_ml)]
        }
        "circulation.pump.cardiac_output" => {
            let v: PumpCardiacOutputInput = serde_json::from_str(input)?;
            vec![arg(v.stroke_volume_ml),
                 arg(v.heart_rate_bpm)]
        }
        "circulation.pump.cardiac_index" => {
            let v: PumpCardiacIndexInput = serde_json::from_str(input)?;
            vec![arg(v.output_ml_per_min),
                 arg(v.body_surface_cm2)]
        }
        "circulation.pump.reserve" => {
            let v: PumpReserveInput = serde_json::from_str(input)?;
            vec![arg(v.rest_output_ml_per_min),
                 arg(v.max_output_ml_per_min)]
        }
        "circulation.pump.load_effect" => {
            let v: PumpLoadEffectInput = serde_json::from_str(input)?;
            vec![arg(v.controlled_ascending_model),
                 v.factor.map(Load::argument).unwrap_or_else(|| "missing".into()),
                 v.change.map(Change::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.pump.work" => {
            let v: PumpWorkInput = serde_json::from_str(input)?;
            vec![arg(v.pressure_work_only),
                 arg(v.stroke_volume_ml),
                 arg(v.mean_arterial_mmhg),
                 arg(v.mean_atrial_mmhg),
                 arg(v.heart_rate_bpm)]
        }
        "circulation.pump.heart_sound" => {
            let v: PumpHeartSoundInput = serde_json::from_str(input)?;
            vec![v.sound.map(Sound::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.electric.phase_current" => {
            let v: ElectricPhaseCurrentInput = serde_json::from_str(input)?;
            vec![v.cell.map(Myocyte::argument).unwrap_or_else(|| "missing".into()),
                 arg(v.phase)]
        }
        "circulation.electric.phase4_ramp" => {
            let v: ElectricPhase4RampInput = serde_json::from_str(input)?;
            vec![arg(v.linear_ramp_model),
                 arg(v.maximum_diastolic_mv),
                 arg(v.threshold_mv),
                 arg(v.depolarization_mv_per_s)]
        }
        "circulation.electric.conduction_path" => {
            let v: ElectricConductionPathInput = serde_json::from_str(input)?;
            vec![arg(v.normal_conduction_model)]
        }
        "circulation.electric.refractory" => {
            let v: ElectricRefractoryInput = serde_json::from_str(input)?;
            vec![v.phase.map(Refractory::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.electric.ecg" => {
            let v: ElectricEcgInput = serde_json::from_str(input)?;
            vec![v.component.map(Ecg::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.vascular.function" => {
            let v: VascularFunctionInput = serde_json::from_str(input)?;
            vec![v.kind.map(Vessel::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.flow.velocity" => {
            let v: FlowVelocityInput = serde_json::from_str(input)?;
            vec![arg(v.flow_ul_per_s),
                 arg(v.total_area_mm2)]
        }
        "circulation.flow.resistance" => {
            let v: FlowResistanceInput = serde_json::from_str(input)?;
            vec![arg(v.linear_pressure_flow_model),
                 arg(v.upstream_mmhg),
                 arg(v.downstream_mmhg),
                 arg(v.resistance_mmhg_min_per_l)]
        }
        "circulation.flow.radius_ratio" => {
            let v: FlowRadiusRatioInput = serde_json::from_str(input)?;
            vec![arg(v.rigid_laminar_same_other_factors),
                 arg(v.before_radius_um),
                 arg(v.after_radius_um)]
        }
        "circulation.flow.reynolds" => {
            let v: FlowReynoldsInput = serde_json::from_str(input)?;
            vec![arg(v.pipe_model),
                 arg(v.density_kg_per_m3),
                 arg(v.mean_speed_mm_per_s),
                 arg(v.diameter_mm),
                 arg(v.viscosity_micro_pa_s)]
        }
        "circulation.pressure.metrics" => {
            let v: PressureMetricsInput = serde_json::from_str(input)?;
            vec![arg(v.systolic_mmhg),
                 arg(v.diastolic_mmhg)]
        }
        "circulation.microcirculation.filtration" => {
            let v: MicrocirculationFiltrationInput = serde_json::from_str(input)?;
            vec![arg(v.classical_four_pressure_model),
                 arg(v.capillary_mmhg),
                 arg(v.interstitial_mmhg),
                 arg(v.plasma_oncotic_mmhg),
                 arg(v.interstitial_oncotic_mmhg)]
        }
        "circulation.regulation.baroreflex" => {
            let v: RegulationBaroreflexInput = serde_json::from_str(input)?;
            vec![arg(v.intact_acute_reflex_model),
                 v.pressure_change.map(Change::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.regulation.receptor" => {
            let v: RegulationReceptorInput = serde_json::from_str(input)?;
            vec![v.receptor.map(Receptor::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.regulation.ras_step" => {
            let v: RegulationRasStepInput = serde_json::from_str(input)?;
            vec![v.enzyme.map(RasEnzyme::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.organ.local_hypoxia" => {
            let v: OrganLocalHypoxiaInput = serde_json::from_str(input)?;
            vec![arg(v.local_response_model),
                 v.bed.map(Bed::argument).unwrap_or_else(|| "missing".into())]
        }
        "circulation.organ.cerebral_perfusion" => {
            let v: OrganCerebralPerfusionInput = serde_json::from_str(input)?;
            vec![arg(v.map_mmhg),
                 arg(v.icp_mmhg)]
        }
        "circulation.organ.coronary_phase" => {
            let v: OrganCoronaryPhaseInput = serde_json::from_str(input)?;
            vec![v.ventricle.map(Ventricle::argument).unwrap_or_else(|| "missing".into())]
        }
        _ => return Err("unknown circulation rule".into()),
    };
    Ok(args)
}
