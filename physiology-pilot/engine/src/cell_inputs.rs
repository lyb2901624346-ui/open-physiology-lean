use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Diffusion {
    confirmed_neutral_permeable_same_units: Option<bool>,
    inside: Option<i32>,
    outside: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Pump {
    cycles: Option<i32>,
}

#[derive(Deserialize)]
#[serde(rename_all = "snake_case")]
enum AcFamily {
    Gs,
    Gi,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AcInputs {
    family: Option<AcFamily>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Nernst {
    same_units: Option<bool>,
    inside: Option<i32>,
    outside: Option<i32>,
    valence: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Goldman {
    same_units: Option<bool>,
    k_inside: Option<i32>,
    k_outside: Option<i32>,
    na_inside: Option<i32>,
    na_outside: Option<i32>,
    p_k: Option<i32>,
    p_na: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ChannelCurrent {
    conductance_ns: Option<i32>,
    vm_mv: Option<i32>,
    equilibrium_mv: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PopulationCurrent {
    channel_count: Option<i32>,
    open_probability_bp: Option<i32>,
    single_current_pa: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Capacitor {
    capacitance_pf: Option<i32>,
    voltage_mv: Option<i32>,
}

#[derive(Deserialize)]
#[serde(rename_all = "snake_case")]
enum RefractoryPhase {
    Absolute,
    Relative,
    Resting,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Refractory {
    phase: Option<RefractoryPhase>,
    adequate_stimulus: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Sarcomere {
    before_nm: Option<i32>,
    after_nm: Option<i32>,
    thick_nm: Option<i32>,
    thin_nm: Option<i32>,
}

#[derive(Deserialize)]
#[serde(rename_all = "snake_case")]
enum MuscleType {
    Skeletal,
    Cardiac,
    Smooth,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Muscle {
    muscle_type: Option<MuscleType>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "cell.transport.diffusion" => {
            let v: Diffusion = serde_json::from_str(input)?;
            vec![arg(v.confirmed_neutral_permeable_same_units), arg(v.inside), arg(v.outside)]
        }
        "cell.transport.sodium_pump" => {
            let v: Pump = serde_json::from_str(input)?;
            vec![arg(v.cycles)]
        }
        "cell.signal.ac_camp" => {
            let v: AcInputs = serde_json::from_str(input)?;
            vec![match v.family {
                Some(AcFamily::Gs) => "gs",
                Some(AcFamily::Gi) => "gi",
                None => "missing",
            }.into()]
        }
        "cell.electric.nernst" => {
            let v: Nernst = serde_json::from_str(input)?;
            vec![arg(v.same_units), arg(v.inside), arg(v.outside), arg(v.valence)]
        }
        "cell.electric.goldman" => {
            let v: Goldman = serde_json::from_str(input)?;
            vec![arg(v.same_units), arg(v.k_inside), arg(v.k_outside), arg(v.na_inside),
                 arg(v.na_outside), arg(v.p_k), arg(v.p_na)]
        }
        "cell.electric.channel_current" => {
            let v: ChannelCurrent = serde_json::from_str(input)?;
            vec![arg(v.conductance_ns), arg(v.vm_mv), arg(v.equilibrium_mv)]
        }
        "cell.electric.population_current" => {
            let v: PopulationCurrent = serde_json::from_str(input)?;
            vec![arg(v.channel_count), arg(v.open_probability_bp), arg(v.single_current_pa)]
        }
        "cell.electric.capacitor_charge" => {
            let v: Capacitor = serde_json::from_str(input)?;
            vec![arg(v.capacitance_pf), arg(v.voltage_mv)]
        }
        "cell.electric.refractory" => {
            let v: Refractory = serde_json::from_str(input)?;
            let phase = match v.phase {
                Some(RefractoryPhase::Absolute) => "absolute",
                Some(RefractoryPhase::Relative) => "relative",
                Some(RefractoryPhase::Resting) => "resting",
                None => "missing",
            };
            vec![phase.into(), arg(v.adequate_stimulus)]
        }
        "cell.muscle.sarcomere" => {
            let v: Sarcomere = serde_json::from_str(input)?;
            vec![arg(v.before_nm), arg(v.after_nm), arg(v.thick_nm), arg(v.thin_nm)]
        }
        "cell.muscle.calcium_sensor" => {
            let v: Muscle = serde_json::from_str(input)?;
            vec![match v.muscle_type {
                Some(MuscleType::Skeletal) => "skeletal",
                Some(MuscleType::Cardiac) => "cardiac",
                Some(MuscleType::Smooth) => "smooth",
                None => "missing",
            }.into()]
        }
        _ => return Err("unknown cell rule".into()),
    };
    Ok(args)
}
