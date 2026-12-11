import PhysiologyDemo
import Physiology
import CellCli
import IntroCli
import BloodCli
import CirculationCli
import RespirationCli
import DigestionCli
import MetabolismCli
import RenalCli
import SensationCli
import NeuralCli
import EndocrineCli
import ReproductionCli
import LifespanCli

open Physiology

open CellCli (parseIntInput parseBoolInput statusJson)

def parseDirection : String → Except String (Option Direction)
  | "missing" => .ok none
  | "increase" => .ok (some .increase)
  | "decrease" => .ok (some .decrease)
  | _ => .error "invalid direction"

def thresholdStatus : ThresholdResult → String
  | .missingInput => "missing_input"
  | .incomparable => "incomparable"
  | .invalidThreshold => "invalid_threshold"
  | .firstHigher => "first_higher"
  | .secondHigher => "second_higher"
  | .equal => "equal"

def feedbackStatus : FeedbackResult → String
  | .missingInput => "missing_input"
  | .outsideModel => "outside_model"
  | .negative => "negative_feedback"
  | .positive => "positive_feedback"

def arcStatus : ArcResult → String
  | .incomplete => "incomplete"
  | .structurallyComplete => "structurally_complete"
  | .missingInput => "missing_input"

def demoResult (left right : String) : Except String String := do
  let a ← parseIntInput left
  let b ← parseIntInput right
  match evaluateSum a b with
  | some value => return "{\"status\":\"ok\",\"value\":" ++ toString value ++ "}"
  | none => return statusJson "missing_input"

def runRule : List String → Except String String
  | ["demo.sum", left, right] => demoResult left right
  | ["excitability.compare_thresholds", protocol, first, second] => do
    let same ← parseBoolInput protocol
    let a ← parseIntInput first
    let b ← parseIntInput second
    return statusJson (thresholdStatus (compareThresholds same a b))
  | ["feedback.classify_direction", closed, initial, effect] => do
    let loop ← parseBoolInput closed
    let a ← parseDirection initial
    let b ← parseDirection effect
    return statusJson (feedbackStatus (classifyFeedback loop a b))
  | ["reflex.check_structure", receptor, afferent, center, efferent, effector] => do
    let a ← parseBoolInput receptor
    let b ← parseBoolInput afferent
    let c ← parseBoolInput center
    let d ← parseBoolInput efferent
    let e ← parseBoolInput effector
    return statusJson (arcStatus (evaluateArc ⟨a, b, c, d, e⟩))
  | ["fluid.model_partition", total] => do
    match ← parseIntInput total with
    | none => return statusJson "missing_input"
    | some volume =>
      if volume <= 0 then
        return statusJson "invalid_volume"
      else
        let shares := fluidShares volume.toNat
        return "{\"status\":\"ok\",\"model\":\"approximate_2_to_1\",\"unit\":\"mL\",\"denominator\":3,\"intracellular_numerator\":"
          ++ toString shares.intracellularNumerator ++ ",\"extracellular_numerator\":"
          ++ toString shares.extracellularNumerator ++ "}"
  | [left, right] =>
    if left.startsWith "cell." then CellCli.runCellRule [left, right]
    else if left.startsWith "intro." then IntroCli.runIntroRule [left, right]
    else if left.startsWith "blood." then BloodCli.runBloodRule [left, right]
    else if left.startsWith "circulation." then CirculationCli.runCirculationRule [left, right]
    else if left.startsWith "respiration." then RespirationCli.runRespirationRule [left, right]
    else if left.startsWith "digestion." then DigestionCli.runDigestionRule [left, right]
    else if left.startsWith "metabolism." then MetabolismCli.runMetabolismRule [left, right]
    else if left.startsWith "reproduction." then ReproductionCli.runReproductionRule [left, right]
    else if left.startsWith "lifespan." then LifespanCli.runLifespanRule [left, right]
    else if left.startsWith "endocrine." then EndocrineCli.runEndocrineRule [left, right]
    else if left.startsWith "neural." then NeuralCli.runNeuralRule [left, right]
    else if left.startsWith "sensation." then SensationCli.runSensationRule [left, right]
    else if left.startsWith "renal." then RenalCli.runRenalRule [left, right]
    else demoResult left right
  | rule :: rest =>
    if rule.startsWith "cell." then CellCli.runCellRule (rule :: rest)
    else if rule.startsWith "intro." then IntroCli.runIntroRule (rule :: rest)
    else if rule.startsWith "blood." then BloodCli.runBloodRule (rule :: rest)
    else if rule.startsWith "circulation." then CirculationCli.runCirculationRule (rule :: rest)
    else if rule.startsWith "respiration." then RespirationCli.runRespirationRule (rule :: rest)
    else if rule.startsWith "digestion." then DigestionCli.runDigestionRule (rule :: rest)
    else if rule.startsWith "metabolism." then MetabolismCli.runMetabolismRule (rule :: rest)
    else if rule.startsWith "reproduction." then ReproductionCli.runReproductionRule (rule :: rest)
    else if rule.startsWith "lifespan." then LifespanCli.runLifespanRule (rule :: rest)
    else if rule.startsWith "endocrine." then EndocrineCli.runEndocrineRule (rule :: rest)
    else if rule.startsWith "neural." then NeuralCli.runNeuralRule (rule :: rest)
    else if rule.startsWith "sensation." then SensationCli.runSensationRule (rule :: rest)
    else if rule.startsWith "renal." then RenalCli.runRenalRule (rule :: rest)
    else .error "unknown rule or wrong argument count"
  | [] => .error "unknown rule or wrong argument count"

def main (args : List String) : IO UInt32 := do
  match runRule args with
  | .ok result =>
    IO.println result
    return 0
  | .error message =>
    IO.eprintln message
    return 1
