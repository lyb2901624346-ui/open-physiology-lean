use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum BreathPhase {
    #[serde(rename = "quiet_inspiration")]
    QuietInspiration,
    #[serde(rename = "quiet_expiration")]
    QuietExpiration,
    #[serde(rename = "forced_inspiration")]
    ForcedInspiration,
    #[serde(rename = "forced_expiration")]
    ForcedExpiration,
}
impl BreathPhase {
    fn argument(self) -> String {
        match self {
            Self::QuietInspiration => "quiet_inspiration",
            Self::QuietExpiration => "quiet_expiration",
            Self::ForcedInspiration => "forced_inspiration",
            Self::ForcedExpiration => "forced_expiration",
        }.into()
    }
}

#[derive(Deserialize)]
enum Factor {
    #[serde(rename = "ph")]
    Ph,
    #[serde(rename = "pco2")]
    Pco2,
    #[serde(rename = "temperature")]
    Temperature,
    #[serde(rename = "dpg")]
    Dpg,
}
impl Factor {
    fn argument(self) -> String {
        match self {
            Self::Ph => "ph",
            Self::Pco2 => "pco2",
            Self::Temperature => "temperature",
            Self::Dpg => "dpg",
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
enum Location {
    #[serde(rename = "tissues")]
    Tissues,
    #[serde(rename = "lungs")]
    Lungs,
}
impl Location {
    fn argument(self) -> String {
        match self {
            Self::Tissues => "tissues",
            Self::Lungs => "lungs",
        }.into()
    }
}

#[derive(Deserialize)]
enum Stimulus {
    #[serde(rename = "arterial_low_po2")]
    ArterialLowPo2,
    #[serde(rename = "arterial_high_pco2")]
    ArterialHighPco2,
    #[serde(rename = "arterial_high_h")]
    ArterialHighH,
    #[serde(rename = "central_high_h")]
    CentralHighH,
}
impl Stimulus {
    fn argument(self) -> String {
        match self {
            Self::ArterialLowPo2 => "arterial_low_po2",
            Self::ArterialHighPco2 => "arterial_high_pco2",
            Self::ArterialHighH => "arterial_high_h",
            Self::CentralHighH => "central_high_h",
        }.into()
    }
}

#[derive(Deserialize)]
enum Stretch {
    #[serde(rename = "inflation")]
    Inflation,
    #[serde(rename = "deflation")]
    Deflation,
}
impl Stretch {
    fn argument(self) -> String {
        match self {
            Self::Inflation => "inflation",
            Self::Deflation => "deflation",
        }.into()
    }
}

#[derive(Deserialize)]
enum DefensiveReflex {
    #[serde(rename = "cough")]
    Cough,
    #[serde(rename = "sneeze")]
    Sneeze,
}
impl DefensiveReflex {
    fn argument(self) -> String {
        match self {
            Self::Cough => "cough",
            Self::Sneeze => "sneeze",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VentilationPressureFlowInput {
    open_passive_airway_model: Option<bool>,
    atmospheric_mcmh2o: Option<i64>,
    alveolar_mcmh2o: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VentilationMusclePhaseInput {
    phase: Option<BreathPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VentilationTranspulmonaryInput {
    alveolar_mcmh2o: Option<i64>,
    pleural_mcmh2o: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MechanicsComplianceInput {
    delta_volume_ml: Option<i64>,
    delta_pressure_mcmh2o: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MechanicsSpecificComplianceInput {
    compliance_ml_per_cmh2o: Option<i64>,
    frc_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MechanicsCombinedComplianceInput {
    lung_ml_per_cmh2o: Option<i64>,
    chest_ml_per_cmh2o: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MechanicsLaplaceInput {
    single_spherical_interface: Option<bool>,
    tension_mn_per_m: Option<i64>,
    radius_um: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MechanicsAirwayResistanceInput {
    pressure_drop_mcmh2o: Option<i64>,
    flow_ml_per_s: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VolumeCapacitiesInput {
    tv_ml: Option<i64>,
    irv_ml: Option<i64>,
    erv_ml: Option<i64>,
    rv_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VolumeFevRatioInput {
    fev1_ml: Option<i64>,
    fvc_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VentilationMinuteAlveolarInput {
    conventional_breathing_model: Option<bool>,
    tv_ml: Option<i64>,
    frequency_per_min: Option<i64>,
    dead_space_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VentilationReserveInput {
    maximum_ml_per_min: Option<i64>,
    resting_ml_per_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ExchangePartialPressureInput {
    total_mmhg: Option<i64>,
    fraction_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ExchangeDiffusionDirectionInput {
    passive_same_gas_model: Option<bool>,
    source_mmhg: Option<i64>,
    target_mmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ExchangeDiffusionRatioInput {
    same_gas_temperature_solubility: Option<bool>,
    before_gradient_mmhg: Option<i64>,
    before_area_cm2: Option<i64>,
    before_distance_um: Option<i64>,
    after_gradient_mmhg: Option<i64>,
    after_area_cm2: Option<i64>,
    after_distance_um: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ExchangeDiffusingCapacityInput {
    gas_transfer_ml_per_min: Option<i64>,
    mean_alveolar_mmhg: Option<i64>,
    mean_capillary_mmhg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ExchangeVqInput {
    alveolar_ventilation_ml_per_min: Option<i64>,
    perfusion_ml_per_min: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransportHbOxygenInput {
    nominal_hb_binding_model: Option<bool>,
    hb_mg_per_dl: Option<i64>,
    saturation_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransportOxygenSaturationInput {
    bound_oxygen_ul_per_dl: Option<i64>,
    capacity_ul_per_dl: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransportCurveShiftInput {
    one_factor_ordinary_hb: Option<bool>,
    factor: Option<Factor>,
    change: Option<Change>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransportChlorideShiftInput {
    location: Option<Location>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TransportHaldaneInput {
    location: Option<Location>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationChemoreceptorInput {
    stimulus: Option<Stimulus>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationStretchReflexInput {
    kind: Option<Stretch>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationProtectiveReflexInput {
    kind: Option<DefensiveReflex>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "respiration.ventilation.pressure_flow" => {
            let v: VentilationPressureFlowInput = serde_json::from_str(input)?;
            vec![arg(v.open_passive_airway_model),
                 arg(v.atmospheric_mcmh2o),
                 arg(v.alveolar_mcmh2o)]
        }
        "respiration.ventilation.muscle_phase" => {
            let v: VentilationMusclePhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(BreathPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.ventilation.transpulmonary" => {
            let v: VentilationTranspulmonaryInput = serde_json::from_str(input)?;
            vec![arg(v.alveolar_mcmh2o),
                 arg(v.pleural_mcmh2o)]
        }
        "respiration.mechanics.compliance" => {
            let v: MechanicsComplianceInput = serde_json::from_str(input)?;
            vec![arg(v.delta_volume_ml),
                 arg(v.delta_pressure_mcmh2o)]
        }
        "respiration.mechanics.specific_compliance" => {
            let v: MechanicsSpecificComplianceInput = serde_json::from_str(input)?;
            vec![arg(v.compliance_ml_per_cmh2o),
                 arg(v.frc_ml)]
        }
        "respiration.mechanics.combined_compliance" => {
            let v: MechanicsCombinedComplianceInput = serde_json::from_str(input)?;
            vec![arg(v.lung_ml_per_cmh2o),
                 arg(v.chest_ml_per_cmh2o)]
        }
        "respiration.mechanics.laplace" => {
            let v: MechanicsLaplaceInput = serde_json::from_str(input)?;
            vec![arg(v.single_spherical_interface),
                 arg(v.tension_mn_per_m),
                 arg(v.radius_um)]
        }
        "respiration.mechanics.airway_resistance" => {
            let v: MechanicsAirwayResistanceInput = serde_json::from_str(input)?;
            vec![arg(v.pressure_drop_mcmh2o),
                 arg(v.flow_ml_per_s)]
        }
        "respiration.volume.capacities" => {
            let v: VolumeCapacitiesInput = serde_json::from_str(input)?;
            vec![arg(v.tv_ml),
                 arg(v.irv_ml),
                 arg(v.erv_ml),
                 arg(v.rv_ml)]
        }
        "respiration.volume.fev_ratio" => {
            let v: VolumeFevRatioInput = serde_json::from_str(input)?;
            vec![arg(v.fev1_ml),
                 arg(v.fvc_ml)]
        }
        "respiration.ventilation.minute_alveolar" => {
            let v: VentilationMinuteAlveolarInput = serde_json::from_str(input)?;
            vec![arg(v.conventional_breathing_model),
                 arg(v.tv_ml),
                 arg(v.frequency_per_min),
                 arg(v.dead_space_ml)]
        }
        "respiration.ventilation.reserve" => {
            let v: VentilationReserveInput = serde_json::from_str(input)?;
            vec![arg(v.maximum_ml_per_min),
                 arg(v.resting_ml_per_min)]
        }
        "respiration.exchange.partial_pressure" => {
            let v: ExchangePartialPressureInput = serde_json::from_str(input)?;
            vec![arg(v.total_mmhg),
                 arg(v.fraction_bp)]
        }
        "respiration.exchange.diffusion_direction" => {
            let v: ExchangeDiffusionDirectionInput = serde_json::from_str(input)?;
            vec![arg(v.passive_same_gas_model),
                 arg(v.source_mmhg),
                 arg(v.target_mmhg)]
        }
        "respiration.exchange.diffusion_ratio" => {
            let v: ExchangeDiffusionRatioInput = serde_json::from_str(input)?;
            vec![arg(v.same_gas_temperature_solubility),
                 arg(v.before_gradient_mmhg),
                 arg(v.before_area_cm2),
                 arg(v.before_distance_um),
                 arg(v.after_gradient_mmhg),
                 arg(v.after_area_cm2),
                 arg(v.after_distance_um)]
        }
        "respiration.exchange.diffusing_capacity" => {
            let v: ExchangeDiffusingCapacityInput = serde_json::from_str(input)?;
            vec![arg(v.gas_transfer_ml_per_min),
                 arg(v.mean_alveolar_mmhg),
                 arg(v.mean_capillary_mmhg)]
        }
        "respiration.exchange.vq" => {
            let v: ExchangeVqInput = serde_json::from_str(input)?;
            vec![arg(v.alveolar_ventilation_ml_per_min),
                 arg(v.perfusion_ml_per_min)]
        }
        "respiration.transport.hb_oxygen" => {
            let v: TransportHbOxygenInput = serde_json::from_str(input)?;
            vec![arg(v.nominal_hb_binding_model),
                 arg(v.hb_mg_per_dl),
                 arg(v.saturation_bp)]
        }
        "respiration.transport.oxygen_saturation" => {
            let v: TransportOxygenSaturationInput = serde_json::from_str(input)?;
            vec![arg(v.bound_oxygen_ul_per_dl),
                 arg(v.capacity_ul_per_dl)]
        }
        "respiration.transport.curve_shift" => {
            let v: TransportCurveShiftInput = serde_json::from_str(input)?;
            vec![arg(v.one_factor_ordinary_hb),
                 v.factor.map(Factor::argument).unwrap_or_else(|| "missing".into()),
                 v.change.map(Change::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.transport.chloride_shift" => {
            let v: TransportChlorideShiftInput = serde_json::from_str(input)?;
            vec![v.location.map(Location::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.transport.haldane" => {
            let v: TransportHaldaneInput = serde_json::from_str(input)?;
            vec![v.location.map(Location::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.regulation.chemoreceptor" => {
            let v: RegulationChemoreceptorInput = serde_json::from_str(input)?;
            vec![v.stimulus.map(Stimulus::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.regulation.stretch_reflex" => {
            let v: RegulationStretchReflexInput = serde_json::from_str(input)?;
            vec![v.kind.map(Stretch::argument).unwrap_or_else(|| "missing".into())]
        }
        "respiration.regulation.protective_reflex" => {
            let v: RegulationProtectiveReflexInput = serde_json::from_str(input)?;
            vec![v.kind.map(DefensiveReflex::argument).unwrap_or_else(|| "missing".into())]
        }
        _ => return Err("unknown respiration rule".into()),
    };
    Ok(args)
}
