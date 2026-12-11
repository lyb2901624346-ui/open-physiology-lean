import Std

namespace Physiology

-- These teaching models have source passages checked against the textbook PDF.
inductive ThresholdResult where
  | missingInput | incomparable | invalidThreshold | firstHigher | secondHigher | equal
  deriving DecidableEq, Repr

def compareThresholds (sameProtocol : Option Bool) (first second : Option Int) :
    ThresholdResult :=
  match sameProtocol, first, second with
  | some false, _, _ => .incomparable
  | some true, some a, some b =>
    if 0 < a ∧ 0 < b then
      if a < b then .firstHigher
      else if b < a then .secondHigher else .equal
    else .invalidThreshold
  | _, _, _ => .missingInput

theorem lowerThresholdHigherExcitability (a b : Int)
    (ha : 0 < a) (hb : 0 < b) (h : a < b) :
    compareThresholds (some true) (some a) (some b) = .firstHigher := by
  simp [compareThresholds, ha, hb, h]

theorem higherThresholdLowerExcitability (a b : Int)
    (ha : 0 < a) (hb : 0 < b) (h : b < a) :
    compareThresholds (some true) (some a) (some b) = .secondHigher := by
  have notLess : ¬ a < b := by omega
  simp [compareThresholds, ha, hb, h, notLess]

theorem sameThresholdEqual (a : Int) (ha : 0 < a) :
    compareThresholds (some true) (some a) (some a) = .equal := by
  simp [compareThresholds, ha]

theorem thresholdProtocolMissing (a b : Option Int) :
    compareThresholds none a b = .missingInput := by
  rfl

theorem thresholdDifferentProtocol (a b : Option Int) :
    compareThresholds (some false) a b = .incomparable := by
  rfl

theorem thresholdMissingFirst (b : Option Int) :
    compareThresholds (some true) none b = .missingInput := by
  rfl

theorem thresholdMissingSecond (a : Option Int) :
    compareThresholds (some true) a none = .missingInput := by
  cases a <;> rfl

inductive Direction where
  | increase | decrease
  deriving DecidableEq, Repr

inductive FeedbackResult where
  | missingInput | outsideModel | negative | positive
  deriving DecidableEq, Repr

-- Classify an explicitly identified feedback effect, not merely observed correlation.
def classifyFeedback (closedLoop : Option Bool)
    (initial effect : Option Direction) : FeedbackResult :=
  match closedLoop, initial, effect with
  | some false, _, _ => .outsideModel
  | some true, some a, some b =>
    if a = b then .positive else .negative
  | _, _, _ => .missingInput

theorem sameDirectionPositive (d : Direction) :
    classifyFeedback (some true) (some d) (some d) = .positive := by
  simp [classifyFeedback]

theorem oppositeDirectionNegative (a b : Direction) (h : a ≠ b) :
    classifyFeedback (some true) (some a) (some b) = .negative := by
  simp [classifyFeedback, h]

theorem feedbackLoopMissing (a b : Option Direction) :
    classifyFeedback none a b = .missingInput := by
  rfl

theorem feedbackOpenLoop (a b : Option Direction) :
    classifyFeedback (some false) a b = .outsideModel := by
  rfl

theorem feedbackEffectMissing (initial : Option Direction) :
    classifyFeedback (some true) initial none = .missingInput := by
  cases initial <;> rfl

structure ReflexArc where
  receptor : Option Bool
  afferent : Option Bool
  center : Option Bool
  efferent : Option Bool
  effector : Option Bool
  deriving Repr

def ReflexArc.components (arc : ReflexArc) : List (Option Bool) :=
  [arc.receptor, arc.afferent, arc.center, arc.efferent, arc.effector]

inductive ArcResult where
  | incomplete | structurallyComplete | missingInput
  deriving DecidableEq, Repr

def evaluateArc (arc : ReflexArc) : ArcResult :=
  if arc.components.any (· == some false) then .incomplete
  else if arc.components.all (· == some true) then .structurallyComplete
  else .missingInput

theorem knownDefectIncomplete (arc : ReflexArc)
    (h : arc.components.any (· == some false) = true) :
    evaluateArc arc = .incomplete := by
  simp [evaluateArc, h]

theorem completeRequiresAllComponents (arc : ReflexArc)
    (h : evaluateArc arc = .structurallyComplete) :
    arc.components.all (· == some true) = true := by
  unfold evaluateArc at h
  split at h
  · contradiction
  · split at h
    · assumption
    · contradiction

theorem intactArcStructurallyComplete :
    evaluateArc ⟨some true, some true, some true, some true, some true⟩ =
      .structurallyComplete := by
  decide

theorem unknownArcMissingInput :
    evaluateArc ⟨some true, some true, none, some true, some true⟩ =
      .missingInput := by
  decide

-- Both compartment volumes are rational values with shared denominator 3.
-- A pedagogical 2:1 partition, not a patient-specific measurement.
structure FluidShares where
  intracellularNumerator : Nat
  extracellularNumerator : Nat
  deriving Repr

def fluidShares (totalMl : Nat) : FluidShares :=
  ⟨2 * totalMl, totalMl⟩

theorem fluidModelConservation (totalMl : Nat) :
    (fluidShares totalMl).intracellularNumerator +
      (fluidShares totalMl).extracellularNumerator = 3 * totalMl := by
  simp [fluidShares]
  omega

theorem fluidModelRatio (totalMl : Nat) :
    (fluidShares totalMl).intracellularNumerator =
      2 * (fluidShares totalMl).extracellularNumerator := by
  rfl

end Physiology
