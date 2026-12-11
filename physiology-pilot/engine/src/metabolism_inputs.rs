use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum ATPSource {
    #[serde(rename = "substrate_level")]
    SubstrateLevel,
    #[serde(rename = "oxidative")]
    Oxidative,
    #[serde(rename = "phosphocreatine")]
    Phosphocreatine,
    #[serde(rename = "atp_hydrolysis")]
    AtpHydrolysis,
}
impl ATPSource {
    fn argument(self) -> String {
        match self {
            Self::SubstrateLevel => "substrate_level",
            Self::Oxidative => "oxidative",
            Self::Phosphocreatine => "phosphocreatine",
            Self::AtpHydrolysis => "atp_hydrolysis",
        }.into()
    }
}

#[derive(Deserialize)]
enum Fuel {
    #[serde(rename = "glucose_aerobic")]
    GlucoseAerobic,
    #[serde(rename = "glucose_anaerobic")]
    GlucoseAnaerobic,
    #[serde(rename = "fatty_acid")]
    FattyAcid,
    #[serde(rename = "amino_acid")]
    AminoAcid,
}
impl Fuel {
    fn argument(self) -> String {
        match self {
            Self::GlucoseAerobic => "glucose_aerobic",
            Self::GlucoseAnaerobic => "glucose_anaerobic",
            Self::FattyAcid => "fatty_acid",
            Self::AminoAcid => "amino_acid",
        }.into()
    }
}

#[derive(Deserialize)]
enum Substrate {
    #[serde(rename = "carbohydrate")]
    Carbohydrate,
    #[serde(rename = "fat")]
    Fat,
    #[serde(rename = "protein")]
    Protein,
}
impl Substrate {
    fn argument(self) -> String {
        match self {
            Self::Carbohydrate => "carbohydrate",
            Self::Fat => "fat",
            Self::Protein => "protein",
        }.into()
    }
}

#[derive(Deserialize)]
enum Measurement {
    #[serde(rename = "direct")]
    Direct,
    #[serde(rename = "indirect")]
    Indirect,
    #[serde(rename = "open_circuit")]
    OpenCircuit,
    #[serde(rename = "closed_circuit")]
    ClosedCircuit,
    #[serde(rename = "doubly_labeled_water")]
    DoublyLabeledWater,
}
impl Measurement {
    fn argument(self) -> String {
        match self {
            Self::Direct => "direct",
            Self::Indirect => "indirect",
            Self::OpenCircuit => "open_circuit",
            Self::ClosedCircuit => "closed_circuit",
            Self::DoublyLabeledWater => "doubly_labeled_water",
        }.into()
    }
}

#[derive(Deserialize)]
enum MetabolicFactor {
    #[serde(rename = "muscle_activity")]
    MuscleActivity,
    #[serde(rename = "cold_below_thermoneutral")]
    ColdBelowThermoneutral,
    #[serde(rename = "heat_above_thermoneutral")]
    HeatAboveThermoneutral,
    #[serde(rename = "emotional_stress")]
    EmotionalStress,
    #[serde(rename = "postprandial")]
    Postprandial,
}
impl MetabolicFactor {
    fn argument(self) -> String {
        match self {
            Self::MuscleActivity => "muscle_activity",
            Self::ColdBelowThermoneutral => "cold_below_thermoneutral",
            Self::HeatAboveThermoneutral => "heat_above_thermoneutral",
            Self::EmotionalStress => "emotional_stress",
            Self::Postprandial => "postprandial",
        }.into()
    }
}

#[derive(Deserialize)]
enum FeedingSignal {
    #[serde(rename = "gastric_distension")]
    GastricDistension,
    #[serde(rename = "cck")]
    Cck,
    #[serde(rename = "ghrelin")]
    Ghrelin,
    #[serde(rename = "leptin")]
    Leptin,
    #[serde(rename = "npy")]
    Npy,
    #[serde(rename = "orexin")]
    Orexin,
    #[serde(rename = "msh")]
    Msh,
}
impl FeedingSignal {
    fn argument(self) -> String {
        match self {
            Self::GastricDistension => "gastric_distension",
            Self::Cck => "cck",
            Self::Ghrelin => "ghrelin",
            Self::Leptin => "leptin",
            Self::Npy => "npy",
            Self::Orexin => "orexin",
            Self::Msh => "msh",
        }.into()
    }
}

#[derive(Deserialize)]
enum TemperatureSite {
    #[serde(rename = "rectal")]
    Rectal,
    #[serde(rename = "oral")]
    Oral,
    #[serde(rename = "axillary")]
    Axillary,
}
impl TemperatureSite {
    fn argument(self) -> String {
        match self {
            Self::Rectal => "rectal",
            Self::Oral => "oral",
            Self::Axillary => "axillary",
        }.into()
    }
}

#[derive(Deserialize)]
enum HeatOrgan {
    #[serde(rename = "brain")]
    Brain,
    #[serde(rename = "viscera")]
    Viscera,
    #[serde(rename = "skeletal_muscle")]
    SkeletalMuscle,
    #[serde(rename = "other")]
    Other,
}
impl HeatOrgan {
    fn argument(self) -> String {
        match self {
            Self::Brain => "brain",
            Self::Viscera => "viscera",
            Self::SkeletalMuscle => "skeletal_muscle",
            Self::Other => "other",
        }.into()
    }
}

#[derive(Deserialize)]
enum Thermogenesis {
    #[serde(rename = "shivering")]
    Shivering,
    #[serde(rename = "nonshivering")]
    Nonshivering,
    #[serde(rename = "brown_adipose")]
    BrownAdipose,
}
impl Thermogenesis {
    fn argument(self) -> String {
        match self {
            Self::Shivering => "shivering",
            Self::Nonshivering => "nonshivering",
            Self::BrownAdipose => "brown_adipose",
        }.into()
    }
}

#[derive(Deserialize)]
enum TransferMode {
    #[serde(rename = "radiation")]
    Radiation,
    #[serde(rename = "conduction")]
    Conduction,
    #[serde(rename = "convection")]
    Convection,
    #[serde(rename = "evaporation")]
    Evaporation,
}
impl TransferMode {
    fn argument(self) -> String {
        match self {
            Self::Radiation => "radiation",
            Self::Conduction => "conduction",
            Self::Convection => "convection",
            Self::Evaporation => "evaporation",
        }.into()
    }
}

#[derive(Deserialize)]
enum Sweating {
    #[serde(rename = "thermal")]
    Thermal,
    #[serde(rename = "mental")]
    Mental,
    #[serde(rename = "gustatory")]
    Gustatory,
    #[serde(rename = "insensible")]
    Insensible,
}
impl Sweating {
    fn argument(self) -> String {
        match self {
            Self::Thermal => "thermal",
            Self::Mental => "mental",
            Self::Gustatory => "gustatory",
            Self::Insensible => "insensible",
        }.into()
    }
}

#[derive(Deserialize)]
enum SweatStage {
    #[serde(rename = "primary")]
    Primary,
    #[serde(rename = "final")]
    Final,
}
impl SweatStage {
    fn argument(self) -> String {
        match self {
            Self::Primary => "primary",
            Self::Final => "final",
        }.into()
    }
}

#[derive(Deserialize)]
enum ThermalEnvironment {
    #[serde(rename = "warm")]
    Warm,
    #[serde(rename = "cold")]
    Cold,
}
impl ThermalEnvironment {
    fn argument(self) -> String {
        match self {
            Self::Warm => "warm",
            Self::Cold => "cold",
        }.into()
    }
}

#[derive(Deserialize)]
enum CentralThermosensor {
    #[serde(rename = "warm_sensitive")]
    WarmSensitive,
    #[serde(rename = "cold_sensitive")]
    ColdSensitive,
}
impl CentralThermosensor {
    fn argument(self) -> String {
        match self {
            Self::WarmSensitive => "warm_sensitive",
            Self::ColdSensitive => "cold_sensitive",
        }.into()
    }
}

#[derive(Deserialize)]
enum ElevationMechanism {
    #[serde(rename = "pyrogenic_reset")]
    PyrogenicReset,
    #[serde(rename = "heat_dissipation_failure")]
    HeatDissipationFailure,
}
impl ElevationMechanism {
    fn argument(self) -> String {
        match self {
            Self::PyrogenicReset => "pyrogenic_reset",
            Self::HeatDissipationFailure => "heat_dissipation_failure",
        }.into()
    }
}

#[derive(Deserialize)]
enum Acclimatization {
    #[serde(rename = "heat")]
    Heat,
    #[serde(rename = "cold")]
    Cold,
}
impl Acclimatization {
    fn argument(self) -> String {
        match self {
            Self::Heat => "heat",
            Self::Cold => "cold",
        }.into()
    }
}

#[derive(Deserialize)]
enum OxygenMode {
    #[serde(rename = "aerobic")]
    Aerobic,
    #[serde(rename = "anaerobic")]
    Anaerobic,
}
impl OxygenMode {
    fn argument(self) -> String {
        match self {
            Self::Aerobic => "aerobic",
            Self::Anaerobic => "anaerobic",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EnergyAtpSourceInput {
    process: Option<ATPSource>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EnergyFuelPathwayInput {
    fuel: Option<Fuel>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetrySubstrateProfileInput {
    substrate: Option<Substrate>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryMeasurementInput {
    method: Option<Measurement>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationMetabolicFactorsInput {
    factor: Option<MetabolicFactor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RegulationFeedingSignalsInput {
    signal: Option<FeedingSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct TemperatureSiteReferenceInput {
    site: Option<TemperatureSite>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatOrganProfileInput {
    organ: Option<HeatOrgan>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatThermogenesisInput {
    kind: Option<Thermogenesis>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatTransferModesInput {
    mode: Option<TransferMode>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatSweatingInput {
    kind: Option<Sweating>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatSweatDuctInput {
    stage: Option<SweatStage>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatSkinFlowInput {
    environment: Option<ThermalEnvironment>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ControlCentralSensorInput {
    sensor: Option<CentralThermosensor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ControlTemperatureElevationInput {
    mechanism: Option<ElevationMechanism>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ControlAcclimatizationInput {
    kind: Option<Acclimatization>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EnergyGlucoseAtpInput {
    ideal_textbook_model: Option<bool>,
    glucose_mol: Option<i64>,
    oxygen_mode: Option<OxygenMode>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryGlucoseOxidationInput {
    complete_oxidation: Option<bool>,
    glucose_mol: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryEnergyConservationInput {
    complete_energy_accounting: Option<bool>,
    heat_j: Option<i64>,
    external_work_j: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryRqInput {
    same_interval_gas_basis: Option<bool>,
    co2_produced_ml: Option<i64>,
    o2_consumed_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryNprqReferenceInput {
    nprq_hundredths: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryOxygenHeatInput {
    steady_nonprotein_model: Option<bool>,
    oxygen_consumed_ml: Option<i64>,
    nprq_hundredths: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CalorimetryProteinNitrogenInput {
    urinary_nitrogen_model: Option<bool>,
    urinary_nitrogen_mg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BasalSurfaceAreaInput {
    stevenson_model: Option<bool>,
    height_cm: Option<i64>,
    mass_kg: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BasalNormalizedRateInput {
    basal_nprq_082_model: Option<bool>,
    oxygen_ml_per_hour: Option<i64>,
    area_1e4_m2: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BasalRelativeRateInput {
    comparable_reference: Option<bool>,
    measured_rate_tenths: Option<i64>,
    reference_rate_tenths: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatDryDirectionInput {
    passive_exchange_model: Option<bool>,
    skin_millidegc: Option<i64>,
    counterpart_millidegc: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatEvaporationInput {
    textbook_latent_heat_model: Option<bool>,
    evaporated_water_g: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HeatStorageInput {
    complete_heat_accounting: Option<bool>,
    generated_heat_j: Option<i64>,
    net_loss_j: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ControlSetpointInput {
    intact_setpoint_model: Option<bool>,
    core_millidegc: Option<i64>,
    setpoint_millidegc: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "metabolism.energy.atp_source" => {
            let v: EnergyAtpSourceInput = serde_json::from_str(input)?;
            vec![v.process.map(ATPSource::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.energy.fuel_pathway" => {
            let v: EnergyFuelPathwayInput = serde_json::from_str(input)?;
            vec![v.fuel.map(Fuel::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.calorimetry.substrate_profile" => {
            let v: CalorimetrySubstrateProfileInput = serde_json::from_str(input)?;
            vec![v.substrate.map(Substrate::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.calorimetry.measurement" => {
            let v: CalorimetryMeasurementInput = serde_json::from_str(input)?;
            vec![v.method.map(Measurement::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.regulation.metabolic_factors" => {
            let v: RegulationMetabolicFactorsInput = serde_json::from_str(input)?;
            vec![v.factor.map(MetabolicFactor::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.regulation.feeding_signals" => {
            let v: RegulationFeedingSignalsInput = serde_json::from_str(input)?;
            vec![v.signal.map(FeedingSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.temperature.site_reference" => {
            let v: TemperatureSiteReferenceInput = serde_json::from_str(input)?;
            vec![v.site.map(TemperatureSite::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.organ_profile" => {
            let v: HeatOrganProfileInput = serde_json::from_str(input)?;
            vec![v.organ.map(HeatOrgan::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.thermogenesis" => {
            let v: HeatThermogenesisInput = serde_json::from_str(input)?;
            vec![v.kind.map(Thermogenesis::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.transfer_modes" => {
            let v: HeatTransferModesInput = serde_json::from_str(input)?;
            vec![v.mode.map(TransferMode::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.sweating" => {
            let v: HeatSweatingInput = serde_json::from_str(input)?;
            vec![v.kind.map(Sweating::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.sweat_duct" => {
            let v: HeatSweatDuctInput = serde_json::from_str(input)?;
            vec![v.stage.map(SweatStage::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.heat.skin_flow" => {
            let v: HeatSkinFlowInput = serde_json::from_str(input)?;
            vec![v.environment.map(ThermalEnvironment::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.control.central_sensor" => {
            let v: ControlCentralSensorInput = serde_json::from_str(input)?;
            vec![v.sensor.map(CentralThermosensor::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.control.temperature_elevation" => {
            let v: ControlTemperatureElevationInput = serde_json::from_str(input)?;
            vec![v.mechanism.map(ElevationMechanism::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.control.acclimatization" => {
            let v: ControlAcclimatizationInput = serde_json::from_str(input)?;
            vec![v.kind.map(Acclimatization::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.energy.glucose_atp" => {
            let v: EnergyGlucoseAtpInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_textbook_model),
                 arg(v.glucose_mol),
                 v.oxygen_mode.map(OxygenMode::argument).unwrap_or_else(|| "missing".into())]
        }
        "metabolism.calorimetry.glucose_oxidation" => {
            let v: CalorimetryGlucoseOxidationInput = serde_json::from_str(input)?;
            vec![arg(v.complete_oxidation),
                 arg(v.glucose_mol)]
        }
        "metabolism.calorimetry.energy_conservation" => {
            let v: CalorimetryEnergyConservationInput = serde_json::from_str(input)?;
            vec![arg(v.complete_energy_accounting),
                 arg(v.heat_j),
                 arg(v.external_work_j)]
        }
        "metabolism.calorimetry.rq" => {
            let v: CalorimetryRqInput = serde_json::from_str(input)?;
            vec![arg(v.same_interval_gas_basis),
                 arg(v.co2_produced_ml),
                 arg(v.o2_consumed_ml)]
        }
        "metabolism.calorimetry.nprq_reference" => {
            let v: CalorimetryNprqReferenceInput = serde_json::from_str(input)?;
            vec![arg(v.nprq_hundredths)]
        }
        "metabolism.calorimetry.oxygen_heat" => {
            let v: CalorimetryOxygenHeatInput = serde_json::from_str(input)?;
            vec![arg(v.steady_nonprotein_model),
                 arg(v.oxygen_consumed_ml),
                 arg(v.nprq_hundredths)]
        }
        "metabolism.calorimetry.protein_nitrogen" => {
            let v: CalorimetryProteinNitrogenInput = serde_json::from_str(input)?;
            vec![arg(v.urinary_nitrogen_model),
                 arg(v.urinary_nitrogen_mg)]
        }
        "metabolism.basal.surface_area" => {
            let v: BasalSurfaceAreaInput = serde_json::from_str(input)?;
            vec![arg(v.stevenson_model),
                 arg(v.height_cm),
                 arg(v.mass_kg)]
        }
        "metabolism.basal.normalized_rate" => {
            let v: BasalNormalizedRateInput = serde_json::from_str(input)?;
            vec![arg(v.basal_nprq_082_model),
                 arg(v.oxygen_ml_per_hour),
                 arg(v.area_1e4_m2)]
        }
        "metabolism.basal.relative_rate" => {
            let v: BasalRelativeRateInput = serde_json::from_str(input)?;
            vec![arg(v.comparable_reference),
                 arg(v.measured_rate_tenths),
                 arg(v.reference_rate_tenths)]
        }
        "metabolism.heat.dry_direction" => {
            let v: HeatDryDirectionInput = serde_json::from_str(input)?;
            vec![arg(v.passive_exchange_model),
                 arg(v.skin_millidegc),
                 arg(v.counterpart_millidegc)]
        }
        "metabolism.heat.evaporation" => {
            let v: HeatEvaporationInput = serde_json::from_str(input)?;
            vec![arg(v.textbook_latent_heat_model),
                 arg(v.evaporated_water_g)]
        }
        "metabolism.heat.storage" => {
            let v: HeatStorageInput = serde_json::from_str(input)?;
            vec![arg(v.complete_heat_accounting),
                 arg(v.generated_heat_j),
                 arg(v.net_loss_j)]
        }
        "metabolism.control.setpoint" => {
            let v: ControlSetpointInput = serde_json::from_str(input)?;
            vec![arg(v.intact_setpoint_model),
                 arg(v.core_millidegc),
                 arg(v.setpoint_millidegc)]
        }
        _ => return Err("unknown metabolism rule".into()),
    };
    Ok(args)
}
