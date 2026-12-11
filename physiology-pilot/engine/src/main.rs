mod cell_inputs;
mod intro_inputs;
mod blood_inputs;
mod circulation_inputs;
mod respiration_inputs;
mod digestion_inputs;
mod metabolism_inputs;
mod renal_inputs;
mod sensation_inputs;
mod neural_inputs;
mod endocrine_inputs;
mod reproduction_inputs;
mod lifespan_inputs;

use serde::Deserialize;
use serde_json::{Value, json};
use std::{env, error::Error, fs, path::PathBuf, process::Command};

type AnyError = Box<dyn Error>;

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct DemoInputs {
    left: Option<i32>,
    right: Option<i32>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ThresholdInputs {
    same_protocol: Option<bool>,
    first: Option<i32>,
    second: Option<i32>,
}

#[derive(Deserialize)]
#[serde(rename_all = "snake_case")]
enum Direction {
    Increase,
    Decrease,
}

impl Direction {
    fn argument(self) -> String {
        match self {
            Self::Increase => "increase".into(),
            Self::Decrease => "decrease".into(),
        }
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FeedbackInputs {
    closed_loop: Option<bool>,
    initial: Option<Direction>,
    effect: Option<Direction>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct ReflexInputs {
    receptor: Option<bool>,
    afferent: Option<bool>,
    center: Option<bool>,
    efferent: Option<bool>,
    effector: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FluidInputs {
    total_ml: Option<i32>,
}

fn root() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("..")
}

fn knowledge() -> Result<Vec<Value>, AnyError> {
    let file = env::var_os("PHYSIO_KNOWLEDGE")
        .map(PathBuf::from)
        .unwrap_or_else(|| root().join("knowledge/entries.json"));
    Ok(serde_json::from_str(&fs::read_to_string(file)?)?)
}

fn source_index() -> Result<Value, AnyError> {
    let file = env::var_os("PHYSIO_SOURCE_INDEX")
        .map(PathBuf::from)
        .unwrap_or_else(|| root().join("knowledge/source_index.json"));
    Ok(serde_json::from_str(&fs::read_to_string(file)?)?)
}

fn find_entry(id: &str) -> Result<Value, AnyError> {
    knowledge()?
        .into_iter()
        .find(|entry| entry["id"].as_str() == Some(id))
        .ok_or_else(|| "unknown entry".into())
}

fn arg<T: ToString>(value: Option<T>) -> String {
    value.map(|v| v.to_string()).unwrap_or_else(|| "missing".into())
}

fn direction_arg(value: Option<Direction>) -> String {
    value.map(Direction::argument).unwrap_or_else(|| "missing".into())
}

fn rule_arguments(rule: &str, inputs: &str) -> Result<Vec<String>, AnyError> {
    let arguments = match rule {
        "demo.sum" => {
            let v: DemoInputs = serde_json::from_str(inputs)?;
            vec![arg(v.left), arg(v.right)]
        }
        "excitability.compare_thresholds" => {
            let v: ThresholdInputs = serde_json::from_str(inputs)?;
            vec![arg(v.same_protocol), arg(v.first), arg(v.second)]
        }
        "feedback.classify_direction" => {
            let v: FeedbackInputs = serde_json::from_str(inputs)?;
            vec![arg(v.closed_loop), direction_arg(v.initial), direction_arg(v.effect)]
        }
        "reflex.check_structure" => {
            let v: ReflexInputs = serde_json::from_str(inputs)?;
            vec![arg(v.receptor), arg(v.afferent), arg(v.center), arg(v.efferent), arg(v.effector)]
        }
        "fluid.model_partition" => {
            let v: FluidInputs = serde_json::from_str(inputs)?;
            vec![arg(v.total_ml)]
        }
        _ if rule.starts_with("cell.") => return cell_inputs::arguments(rule, inputs),
        _ if rule.starts_with("intro.") => return intro_inputs::arguments(rule, inputs),
        _ if rule.starts_with("blood.") => return blood_inputs::arguments(rule, inputs),
        _ if rule.starts_with("circulation.") => return circulation_inputs::arguments(rule, inputs),
        _ if rule.starts_with("reproduction.") => return reproduction_inputs::arguments(rule, inputs),
        _ if rule.starts_with("lifespan.") => return lifespan_inputs::arguments(rule, inputs),
        _ if rule.starts_with("endocrine.") => return endocrine_inputs::arguments(rule, inputs),
        _ if rule.starts_with("neural.") => return neural_inputs::arguments(rule, inputs),
        _ if rule.starts_with("sensation.") => return sensation_inputs::arguments(rule, inputs),
        _ if rule.starts_with("renal.") => return renal_inputs::arguments(rule, inputs),
        _ if rule.starts_with("metabolism.") => return metabolism_inputs::arguments(rule, inputs),
        _ if rule.starts_with("digestion.") => return digestion_inputs::arguments(rule, inputs),
        _ if rule.starts_with("respiration.") => return respiration_inputs::arguments(rule, inputs),
        _ => return Err("unknown executable rule".into()),
    };
    Ok(arguments)
}

fn evaluate(rule: &str, inputs: &str) -> Result<Value, AnyError> {
    let arguments = rule_arguments(rule, inputs)?;
    let verifier = env::var_os("PHYSIO_VERIFIER")
        .map(PathBuf::from)
        .unwrap_or_else(|| root().join("proofs/.lake/build/bin/verify_rule"));
    let output = Command::new(verifier).arg(rule).args(arguments).output()?;
    if !output.status.success() {
        return Err(format!(
            "Lean evaluator failed: {}",
            String::from_utf8_lossy(&output.stderr)
        ).into());
    }
    let result: Value = serde_json::from_slice(&output.stdout)?;
    let entry = knowledge()?.into_iter().find(|entry| entry["executable_rule"].as_str() == Some(rule));
    let (review, source) = match entry {
        Some(entry) => (entry["status"].clone(), entry["source"].clone()),
        None if rule == "demo.sum" => (json!("demo"), Value::Null),
        None => return Err("missing provenance for executable rule".into()),
    };
    Ok(json!({
        "rule": rule,
        "implementation": "lean",
        "source_review": review,
        "source": source,
        "result": result
    }))
}

fn chapter(number: u64) -> Result<Value, AnyError> {
    let index = source_index()?;
    let metadata = index["chapters"].as_array()
        .ok_or("invalid source index")?
        .iter()
        .find(|record| record["chapter"].as_u64() == Some(number))
        .ok_or("unknown chapter")?;
    let entries: Vec<_> = knowledge()?.into_iter()
        .filter(|entry| entry["source"]["chapter"].as_u64() == Some(number))
        .collect();
    let executable_rules = entries.iter()
        .filter(|entry| entry["executable_rule"].is_string())
        .count();
    let visual_checks = entries.iter()
        .filter(|entry| entry["status"] == "pdf_visual_checked")
        .count();
    let aligned = entries.iter()
        .filter(|entry| entry["status"] == "pdf_text_aligned")
        .count();
    let review_status = if entries.is_empty() {
        "not_formalized"
    } else if visual_checks == entries.len() {
        "pdf_visual_checked"
    } else if visual_checks + aligned == entries.len() {
        "pdf_aligned_with_visual_checks"
    } else {
        "pdf_pending"
    };
    Ok(json!({
        "chapter": metadata,
        "structured_entries": entries.len(),
        "executable_rules": executable_rules,
        "entries": entries,
        "visual_checked_entries": visual_checks,
        "pdf_text_aligned_entries": aligned,
        "review_status": review_status
    }))
}

// Lightweight chapter discovery for agents with small context budgets.
fn outline(number: u64) -> Result<Value, AnyError> {
    let chapter = chapter(number)?;
    let concepts: Vec<_> = chapter["entries"].as_array().ok_or("invalid chapter entries")?
        .iter().map(|entry| json!({
            "id": entry["id"],
            "title": entry["title"],
            "section": entry["source"]["section"],
            "printed_pages": entry["source"]["printed_pages"],
            "executable": entry["executable_rule"].is_string()
        })).collect();
    Ok(json!({
        "chapter": chapter["chapter"]["chapter"],
        "title": chapter["chapter"]["title"],
        "structured_entries": chapter["structured_entries"],
        "executable_rules": chapter["executable_rules"],
        "concepts": concepts
    }))
}

fn run() -> Result<Value, AnyError> {
    let args: Vec<String> = env::args().skip(1).collect();
    match args.as_slice() {
        [action, query] if action == "search" => {
            if query.trim().is_empty() {
                return Err("search query is empty".into());
            }
            let query = query.to_lowercase();
            let results: Vec<_> = knowledge()?.into_iter()
                .filter(|entry| entry.to_string().to_lowercase().contains(&query))
                .collect();
            Ok(json!({"results": results}))
        }
        [action, id] if action == "get" => find_entry(id),
        [action, rule, inputs] if action == "evaluate" => evaluate(rule, inputs),
        [action] if action == "chapters" => Ok(source_index()?["chapters"].clone()),
        [action, number] if action == "chapter" => chapter(number.parse()?),
        [action, number] if action == "outline" => outline(number.parse()?),
        [action] if action == "audit" => source_index(),
        [action, number] if action == "audit" && matches!(number.as_str(), "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9" | "10" | "11" | "12" | "13") => {
            let file = root().join(format!("knowledge/chapter{number}_alignment.json"));
            Ok(serde_json::from_str(&fs::read_to_string(file)?)?)
        }
        [action, number] if action == "corrections" && matches!(number.as_str(), "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9" | "10" | "11" | "12" | "13") => {
            let file = root().join(format!("knowledge/chapter{number}_corrections.json"));
            Ok(serde_json::from_str(&fs::read_to_string(file)?)?)
        }
        _ => Err("usage: physio search QUERY | get ID | evaluate RULE INPUT_JSON | chapters | chapter NUMBER | outline NUMBER | audit [1|2|3|4|5|6|7|8|9|10|11|12|13] | corrections 1|2|3|4|5|6|7|8|9|10|11|12|13".into()),
    }
}

fn main() {
    match run() {
        Ok(value) => println!("{}", value),
        Err(error) => {
            eprintln!("{}", json!({"error": error.to_string()}));
            std::process::exit(1);
        }
    }
}
