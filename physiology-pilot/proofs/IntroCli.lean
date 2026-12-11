import Intro
import CellCli

namespace IntroCli
open Intro
open CellCli (parseIntInput parseBoolInput statusJson)

def requirementStatus : RequirementResult → String
  | .notMet => "not_met"
  | .met => "conditions_met"
  | .missingInput => "missing_input"

def studyFocus : String → Except String (Option StudyFocus)
  | "missing" => .ok none
  | "molecule" => .ok (some .molecule)
  | "cell" => .ok (some .cell)
  | "organ" => .ok (some .organ)
  | "system" => .ok (some .system)
  | "whole_organism" => .ok (some .wholeOrganism)
  | _ => .error "invalid research focus"

def levelName : StudyLevel → String
  | .cellularMolecular => "cellular_molecular"
  | .organSystem => "organ_system"
  | .integratedOrganism => "whole_organism"

def parseExperimentPhase : String → Except String (Option ExperimentPhase)
  | "missing" => .ok none
  | "acute" => .ok (some .acute)
  | "chronic" => .ok (some .chronic)
  | _ => .error "invalid experiment phase"

def parsePreparation : String → Except String (Option Preparation)
  | "missing" => .ok none
  | "intact_awake" => .ok (some .intactAwake)
  | "intact_anesthetized" => .ok (some .intactAnesthetized)
  | "isolated" => .ok (some .isolated)
  | _ => .error "invalid preparation"

def experimentName : ExperimentClass → String
  | .acuteInVivo => "acute_in_vivo"
  | .acuteInVitro => "acute_in_vitro"
  | .chronic => "chronic"
  | .outsideModel => "outside_model"
  | .missingInput => "missing_input"

def stimulusName : StimulusClass → String
  | .below => "subthreshold"
  | .at => "threshold"
  | .above => "suprathreshold"
  | .invalidInput => "invalid_input"
  | .incomparable => "incomparable"
  | .missingInput => "missing_input"

def parseFluidSite : String → Except String (Option FluidSite)
  | "missing" => .ok none
  | "cytosol" => .ok (some .cytosol)
  | "plasma" => .ok (some .plasma)
  | "interstitial" => .ok (some .interstitial)
  | "lymph" => .ok (some .lymph)
  | "cerebrospinal" => .ok (some .cerebrospinal)
  | "stomach_lumen" => .ok (some .stomachLumen)
  | "intestinal_lumen" => .ok (some .intestinalLumen)
  | "sweat_duct" => .ok (some .sweatDuct)
  | "urethra_lumen" => .ok (some .urethraLumen)
  | "bladder_lumen" => .ok (some .bladderLumen)
  | _ => .error "invalid fluid site"

def fluidName : FluidClass → String
  | .intracellular => "intracellular"
  | .internalExtracellular => "internal_extracellular"
  | .externalConnected => "external_connected_lumen"

def rangeName : RangeResult → String
  | .withinObservedInterval => "within_observed_interval"
  | .outsideObservedInterval => "outside_observed_interval"
  | .invalidInterval => "invalid_interval"
  | .missingInput => "missing_input"

def parseSignalPath : String → Except String (Option SignalPath)
  | "missing" => .ok none
  | "blood" => .ok (some .blood)
  | "local_diffusion" => .ok (some .localDiffusion)
  | _ => .error "invalid humoral signal path"

def parseTarget : String → Except String (Option TargetRelation)
  | "missing" => .ok none
  | "self" => .ok (some .self)
  | "neighbor" => .ok (some .neighbor)
  | "distant" => .ok (some .distant)
  | _ => .error "invalid target relation"

def humoralName : HumoralClass → String
  | .telecrine => "telecrine"
  | .paracrine => "paracrine"
  | .autocrine => "autocrine"
  | .neurocrine => "neurocrine"
  | .outsideModel => "outside_model"
  | .missingInput => "missing_input"

def modeName : RegulationMode → String
  | .neural => "neural"
  | .humoral => "humoral"
  | .intrinsic => "intrinsic"

def stringArray (values : List String) : String :=
  "[" ++ String.intercalate "," (values.map (fun value => "\"" ++ value ++ "\"")) ++ "]"

def controlName : ControlMode → String
  | .feedback => "feedback"
  | .feedforward => "feedforward"
  | .combined => "combined"
  | .neitherIdentified => "neither_identified"
  | .missingInput => "missing_input"

def runIntroRule : List String → Except String String
  | ["intro.research.study_level", focus] => do
    match ← studyFocus focus with
    | none => return statusJson "missing_input"
    | some f => return statusJson (levelName (studyLevel f))
  | ["intro.research.experiment_type", phase, preparation] => do
    let p ← parseExperimentPhase phase
    let s ← parsePreparation preparation
    return statusJson (experimentName (experimentClass p s))
  | ["intro.research.levels_evidence", molecular, organ, whole] => do
    let a ← parseBoolInput molecular
    let b ← parseBoolInput organ
    let c ← parseBoolInput whole
    return statusJson (requirementStatus (integrationEvidence a b c))
  | ["intro.life.stimulus_conditions", strength, duration, rate] => do
    let a ← parseBoolInput strength
    let b ← parseBoolInput duration
    let c ← parseBoolInput rate
    return statusJson (requirementStatus (stimulusConditions a b c))
  | ["intro.life.stimulus_class", protocol, strength, threshold] => do
    let same ← parseBoolInput protocol
    let a ← parseIntInput strength
    let b ← parseIntInput threshold
    return statusJson (stimulusName (stimulusClass same a b))
  | ["intro.fluid.compartment", site] => do
    match ← parseFluidSite site with
    | none => return statusJson "missing_input"
    | some s => return statusJson (fluidName (fluidClass s))
  | ["intro.fluid.mass_partition", mass] => do
    match ← parseIntInput mass with
    | none => return statusJson "missing_input"
    | some n =>
      if n ≤ 0 then return statusJson "invalid_mass"
      else
        let (total, intra, extra) := fluidMassNumerators n.toNat
        return "{\"status\":\"ok\",\"model\":\"approximate_60_percent_2_to_1\",\"unit\":\"g\",\"denominator\":5,\"total_fluid_numerator\":"
          ++ toString total ++ ",\"intracellular_numerator\":" ++ toString intra
          ++ ",\"extracellular_numerator\":" ++ toString extra ++ "}"
  | "intro.homeostasis.range" :: same :: lower :: upper :: observations => do
    let units ← parseBoolInput same
    let a ← parseIntInput lower
    let b ← parseIntInput upper
    let values ← observations.mapM parseIntInput
    match units with
    | some false => return statusJson "incomparable"
    | none => return statusJson "missing_input"
    | some true => return statusJson (rangeName (observedRange a b values))
  | ["intro.regulation.humoral_route", path, target, neural] => do
    let p ← parseSignalPath path
    let t ← parseTarget target
    let n ← parseBoolInput neural
    return statusJson (humoralName (humoralClass p t n))
  | ["intro.regulation.modes", neural, humoral, intrinsic] => do
    let a ← parseBoolInput neural
    let b ← parseBoolInput humoral
    let c ← parseBoolInput intrinsic
    let unknowns := (if a.isNone then ["neural"] else []) ++
      (if b.isNone then ["humoral"] else []) ++ (if c.isNone then ["intrinsic"] else [])
    let modes := (knownModes a b c).map modeName
    let status := if unknowns.isEmpty then "known_modes" else "partial_evidence"
    return "{\"status\":\"" ++ status ++ "\",\"known_modes\":" ++ stringArray modes
      ++ ",\"unassessed\":" ++ stringArray unknowns ++ "}"
  | ["intro.feedback.control_mode", output, disturbance] => do
    let a ← parseBoolInput output
    let b ← parseBoolInput disturbance
    return statusJson (controlName (controlMode a b))
  | ["intro.feedback.correction_step", same, target, current, correction] => do
    let units ← parseBoolInput same
    let t ← parseIntInput target
    let c ← parseIntInput current
    let a ← parseIntInput correction
    match units, t, c, a with
    | some false, _, _, _ => return statusJson "incomparable"
    | some true, some x, some y, some z =>
      let before := y - x
      let after := errorAfter x y z
      let trend := if after = 0 then "at_setpoint"
        else if after.natAbs < before.natAbs then "toward_setpoint"
        else if after.natAbs > before.natAbs then "away_from_setpoint"
        else "unchanged_error_magnitude"
      let crossed := (before < 0 && after > 0) || (before > 0 && after < 0)
      return "{\"status\":\"ok\",\"target\":" ++ toString x ++ ",\"new_value\":" ++ toString (y+z)
        ++ ",\"error_before\":" ++ toString before ++ ",\"error_after\":" ++ toString after
        ++ ",\"trend\":\"" ++ trend ++ "\",\"crossed_setpoint\":" ++ toString crossed ++ "}"
    | _, _, _, _ => return statusJson "missing_input"
  | _ => .error "unknown introduction rule or wrong argument count"

end IntroCli
