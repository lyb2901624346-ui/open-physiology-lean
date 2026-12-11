use crate::{AnyError, arg};
use serde::{Deserialize, Serialize};

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "snake_case")]
enum StudyFocus {
    Molecule, Cell, Organ, System, WholeOrganism,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct StudyInput {
    focus: Option<StudyFocus>,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "snake_case")]
enum ExperimentPhase {
    Acute, Chronic,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "snake_case")]
enum Preparation {
    IntactAwake, IntactAnesthetized, Isolated,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Experiment {
    phase: Option<ExperimentPhase>,
    preparation: Option<Preparation>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Integration {
    cellular_molecular_evidence: Option<bool>,
    organ_system_evidence: Option<bool>,
    whole_organism_evidence: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct StimulusConditions {
    adequate_strength: Option<bool>,
    adequate_duration: Option<bool>,
    appropriate_change_rate: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Stimulus {
    same_protocol: Option<bool>,
    strength: Option<i32>,
    threshold: Option<i32>,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "snake_case")]
enum FluidSite {
    Cytosol, Plasma, Interstitial, Lymph, Cerebrospinal,
    StomachLumen, IntestinalLumen, SweatDuct, UrethraLumen, BladderLumen,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FluidLocation {
    site: Option<FluidSite>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FluidMass {
    mass_g: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Interval {
    same_units: Option<bool>,
    lower: Option<i32>,
    upper: Option<i32>,
    observations: Option<Vec<Option<i32>>>,
}

#[derive(Deserialize, Serialize)]
#[serde(rename_all = "snake_case")]
enum Path {
    Blood, LocalDiffusion,
}

#[derive(Deserialize, Serialize)]
enum Relation {
    #[serde(rename = "self")]
    SameCell,
    #[serde(rename = "neighbor")]
    Neighbor,
    #[serde(rename = "distant")]
    Distant,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Humoral {
    path: Option<Path>,
    target_relation: Option<Relation>,
    neuron_blood_release: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Regulation {
    neural: Option<bool>,
    humoral: Option<bool>,
    intrinsic: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Control {
    uses_output_feedback: Option<bool>,
    anticipates_disturbance: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct Correction {
    same_units: Option<bool>,
    target: Option<i32>,
    current: Option<i32>,
    correction: Option<i32>,
}

fn enum_arg<T: Serialize>(value: Option<T>) -> Result<String, AnyError> {
    match value {
        Some(v) => serde_json::to_value(v)?.as_str()
            .map(str::to_owned).ok_or_else(|| "invalid enum serialization".into()),
        None => Ok("missing".into()),
    }
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "intro.research.study_level" => {
            let v: StudyInput = serde_json::from_str(input)?;
            vec![enum_arg(v.focus)?]
        }
        "intro.research.experiment_type" => {
            let v: Experiment = serde_json::from_str(input)?;
            vec![enum_arg(v.phase)?, enum_arg(v.preparation)?]
        }
        "intro.research.levels_evidence" => {
            let v: Integration = serde_json::from_str(input)?;
            vec![arg(v.cellular_molecular_evidence), arg(v.organ_system_evidence), arg(v.whole_organism_evidence)]
        }
        "intro.life.stimulus_conditions" => {
            let v: StimulusConditions = serde_json::from_str(input)?;
            vec![arg(v.adequate_strength), arg(v.adequate_duration), arg(v.appropriate_change_rate)]
        }
        "intro.life.stimulus_class" => {
            let v: Stimulus = serde_json::from_str(input)?;
            vec![arg(v.same_protocol), arg(v.strength), arg(v.threshold)]
        }
        "intro.fluid.compartment" => {
            let v: FluidLocation = serde_json::from_str(input)?;
            vec![enum_arg(v.site)?]
        }
        "intro.fluid.mass_partition" => {
            let v: FluidMass = serde_json::from_str(input)?;
            vec![arg(v.mass_g)]
        }
        "intro.homeostasis.range" => {
            let v: Interval = serde_json::from_str(input)?;
            let mut values = vec![arg(v.same_units), arg(v.lower), arg(v.upper)];
            values.extend(v.observations.unwrap_or_default().into_iter().map(arg));
            values
        }
        "intro.regulation.humoral_route" => {
            let v: Humoral = serde_json::from_str(input)?;
            vec![enum_arg(v.path)?, enum_arg(v.target_relation)?, arg(v.neuron_blood_release)]
        }
        "intro.regulation.modes" => {
            let v: Regulation = serde_json::from_str(input)?;
            vec![arg(v.neural),arg(v.humoral),arg(v.intrinsic)]
        }
        "intro.feedback.control_mode" => {
            let v: Control = serde_json::from_str(input)?;
            vec![arg(v.uses_output_feedback),arg(v.anticipates_disturbance)]
        }
        "intro.feedback.correction_step" => {
            let v: Correction = serde_json::from_str(input)?;
            vec![arg(v.same_units), arg(v.target), arg(v.current), arg(v.correction)]
        }
        _ => return Err("unknown introduction rule".into()),
    };
    Ok(args)
}
