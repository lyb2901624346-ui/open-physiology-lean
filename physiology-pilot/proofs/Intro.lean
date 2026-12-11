import Std

namespace Intro

inductive StudyFocus where
  | molecule | cell | organ | system | wholeOrganism
  deriving DecidableEq, Repr

inductive StudyLevel where
  | cellularMolecular | organSystem | integratedOrganism
  deriving DecidableEq, Repr

def studyLevel : StudyFocus → StudyLevel
  | .molecule | .cell => .cellularMolecular
  | .organ | .system => .organSystem
  | .wholeOrganism => .integratedOrganism

theorem moleculesAndCellsSameLevel : studyLevel .molecule = studyLevel .cell := by rfl
theorem organsAndSystemsSameLevel : studyLevel .organ = studyLevel .system := by rfl
theorem wholeOrganismDistinct : studyLevel .wholeOrganism ≠ studyLevel .cell := by decide

inductive ExperimentPhase where
  | acute | chronic
  deriving DecidableEq, Repr

inductive Preparation where
  | intactAwake | intactAnesthetized | isolated
  deriving DecidableEq, Repr

inductive ExperimentClass where
  | acuteInVivo | acuteInVitro | chronic | outsideModel | missingInput
  deriving DecidableEq, Repr

-- Classify canonical study designs described in the chapter.
def experimentClass (phase : Option ExperimentPhase)
    (preparation : Option Preparation) : ExperimentClass :=
  match phase, preparation with
  | some .acute, some .intactAwake | some .acute, some .intactAnesthetized => .acuteInVivo
  | some .acute, some .isolated => .acuteInVitro
  | some .chronic, some .intactAwake => .chronic
  | some .chronic, some .intactAnesthetized | some .chronic, some .isolated => .outsideModel
  | _, _ => .missingInput

theorem acuteIsolatedInVitro :
    experimentClass (some .acute) (some .isolated) = .acuteInVitro := by rfl
theorem acuteIntactInVivo :
    experimentClass (some .acute) (some .intactAwake) = .acuteInVivo := by rfl
theorem chronicAwakeClass :
    experimentClass (some .chronic) (some .intactAwake) = .chronic := by rfl
theorem experimentUnknownPreparation (phase : Option ExperimentPhase) :
    experimentClass phase none = .missingInput := by
  cases phase with
  | none => rfl
  | some phase => cases phase <;> rfl

inductive RequirementResult where
  | notMet | met | missingInput
  deriving DecidableEq, Repr

def checkRequirements (values : List (Option Bool)) : RequirementResult :=
  if values.any (· == some false) then .notMet
  else if values.all (· == some true) then .met
  else .missingInput

theorem declaredFailureNotMet (values : List (Option Bool))
    (h : values.any (· == some false) = true) :
    checkRequirements values = .notMet := by
  simp [checkRequirements, h]

theorem metRequiresAllKnownTrue (values : List (Option Bool))
    (h : checkRequirements values = .met) :
    values.all (· == some true) = true := by
  unfold checkRequirements at h
  split at h
  · contradiction
  · split at h
    · assumption
    · contradiction

def stimulusConditions (strength duration rate : Option Bool) : RequirementResult :=
  checkRequirements [strength, duration, rate]

theorem stimulusAllConditions :
    stimulusConditions (some true) (some true) (some true) = .met := by decide
theorem stimulusUnknownDuration :
    stimulusConditions (some true) none (some true) = .missingInput := by decide
theorem stimulusInsufficientStrength (duration rate : Option Bool) :
    stimulusConditions (some false) duration rate = .notMet := by
  simp [stimulusConditions, checkRequirements]

-- Track evidence coverage; this does not establish a conclusion's truth.
def integrationEvidence (molecular organ whole : Option Bool) : RequirementResult :=
  checkRequirements [molecular, organ, whole]

theorem integrationAllLevels :
    integrationEvidence (some true) (some true) (some true) = .met := by decide
theorem integrationWholeUnknown :
    integrationEvidence (some true) (some true) none = .missingInput := by decide
theorem integrationWithoutWholeEvidence (molecular organ : Option Bool) :
    integrationEvidence molecular organ (some false) = .notMet := by
  simp [integrationEvidence, checkRequirements]

inductive StimulusClass where
  | below | at | above | invalidInput | incomparable | missingInput
  deriving DecidableEq, Repr

def stimulusClass (sameProtocol : Option Bool) (strength threshold : Option Int) :
    StimulusClass :=
  match sameProtocol, strength, threshold with
  | some false, _, _ => .incomparable
  | some true, some s, some t =>
    if 0 ≤ s ∧ 0 < t then
      if s < t then .below
      else if t < s then .above else .at
    else .invalidInput
  | _, _, _ => .missingInput

theorem belowThreshold (s t : Int) (hs : 0 ≤ s) (ht : 0 < t) (h : s < t) :
    stimulusClass (some true) (some s) (some t) = .below := by
  simp [stimulusClass, hs, ht, h]
theorem atThreshold (t : Int) (h : 0 < t) :
    stimulusClass (some true) (some t) (some t) = .at := by
  have hn : 0 ≤ t := by omega
  simp [stimulusClass, h, hn]
theorem aboveThreshold (s t : Int) (hs : 0 ≤ s) (ht : 0 < t) (h : t < s) :
    stimulusClass (some true) (some s) (some t) = .above := by
  have hn : ¬ s < t := by omega
  simp [stimulusClass, hs, ht, h, hn]
theorem stimulusDifferentProtocol (s t : Option Int) :
    stimulusClass (some false) s t = .incomparable := by rfl

inductive FluidSite where
  | cytosol | plasma | interstitial | lymph | cerebrospinal
  | stomachLumen | intestinalLumen | sweatDuct | urethraLumen | bladderLumen
  deriving DecidableEq, Repr

inductive FluidClass where
  | intracellular | internalExtracellular | externalConnected
  deriving DecidableEq, Repr

def fluidClass : FluidSite → FluidClass
  | .cytosol => .intracellular
  | .plasma | .interstitial | .lymph | .cerebrospinal => .internalExtracellular
  | .stomachLumen | .intestinalLumen | .sweatDuct | .urethraLumen | .bladderLumen => .externalConnected

theorem plasmaIsInternal : fluidClass .plasma = .internalExtracellular := by rfl
theorem interstitialIsInternal : fluidClass .interstitial = .internalExtracellular := by rfl
theorem cytosolIsIntracellular : fluidClass .cytosol = .intracellular := by rfl
theorem gutAndBladderOutside :
    fluidClass .intestinalLumen = .externalConnected ∧
    fluidClass .bladderLumen = .externalConnected := by decide
theorem internalLymphAndCsf :
    fluidClass .lymph = .internalExtracellular ∧
    fluidClass .cerebrospinal = .internalExtracellular := by decide

-- An approximate teaching model expressed as exact rational mass shares.
-- The denominator is 5, representing TBW 3/5, ICF 2/5, ECF 1/5.
def fluidMassNumerators (massGrams : Nat) : Nat × Nat × Nat :=
  (3 * massGrams, 2 * massGrams, massGrams)

theorem fluidMassPartitionConservesModel (mass : Nat) :
    (fluidMassNumerators mass).2.1 + (fluidMassNumerators mass).2.2 =
      (fluidMassNumerators mass).1 := by
  simp [fluidMassNumerators]
  omega

theorem fluidMassRatio (mass : Nat) :
    (fluidMassNumerators mass).2.1 = 2 * (fluidMassNumerators mass).2.2 := by rfl

inductive RangeResult where
  | withinObservedInterval | outsideObservedInterval | invalidInterval | missingInput
  deriving DecidableEq, Repr

def observedOutside (lower upper : Int) (value : Option Int) : Bool :=
  match value with
  | some v => decide (v < lower ∨ upper < v)
  | none => false

def observedWithin (lower upper : Int) (value : Option Int) : Bool :=
  match value with
  | some v => decide (lower ≤ v ∧ v ≤ upper)
  | none => false

def observedRange (lower upper : Option Int) (observations : List (Option Int)) : RangeResult :=
  match lower, upper with
  | some lo, some hi =>
    if hi < lo then .invalidInterval
    else if observations.isEmpty then .missingInput
    else if observations.any (observedOutside lo hi) then .outsideObservedInterval
    else if observations.all (observedWithin lo hi) then .withinObservedInterval
    else .missingInput
  | _, _ => .missingInput

theorem rangeBelowLower (lo hi value : Int) (h : lo ≤ hi) (hv : value < lo) :
    observedRange (some lo) (some hi) [some value] = .outsideObservedInterval := by
  have hn : ¬hi < lo := by omega
  simp [observedRange, observedOutside, hn, hv]
theorem rangeAboveUpper (lo hi value : Int) (h : lo ≤ hi) (hv : hi < value) :
    observedRange (some lo) (some hi) [some value] = .outsideObservedInterval := by
  have hn : ¬hi < lo := by omega
  simp [observedRange, observedOutside, hn, hv]
theorem intervalInside (lo hi value : Int) (h1 : lo ≤ value) (h2 : value ≤ hi) :
    observedRange (some lo) (some hi) [some value] = .withinObservedInterval := by
  have hn : ¬hi < lo := by omega
  have hl : ¬value < lo := by omega
  have hu : ¬hi < value := by omega
  simp [observedRange, observedWithin, observedOutside, hn, hl, hu, h1, h2]
theorem noObservationsMissing (lo hi : Int) (h : lo ≤ hi) :
    observedRange (some lo) (some hi) [] = .missingInput := by
  have hn : ¬hi < lo := by omega
  simp [observedRange, hn]
theorem boundedObservationsRequireKnown (lo hi : Int) (values : List (Option Int))
    (h : observedRange (some lo) (some hi) values = .withinObservedInterval) :
    values.all (observedWithin lo hi) = true := by
  simp only [observedRange] at h
  split at h
  · contradiction
  · split at h
    · contradiction
    · split at h
      · contradiction
      · split at h
        · assumption
        · contradiction

inductive SignalPath where
  | blood | localDiffusion
  deriving DecidableEq, Repr

inductive TargetRelation where
  | self | neighbor | distant
  deriving DecidableEq, Repr

inductive HumoralClass where
  | telecrine | paracrine | autocrine | neurocrine | outsideModel | missingInput
  deriving DecidableEq, Repr

-- Neurocrine is the more specific label for a neuron releasing hormone into blood.
def humoralClass (path : Option SignalPath) (target : Option TargetRelation)
    (neuronBloodRelease : Option Bool) : HumoralClass :=
  match path, target, neuronBloodRelease with
  | some .blood, _, some true => .neurocrine
  | some .blood, _, some false => .telecrine
  | some .localDiffusion, some .self, _ => .autocrine
  | some .localDiffusion, some .neighbor, _ => .paracrine
  | some .localDiffusion, some .distant, _ => .outsideModel
  | _, _, _ => .missingInput

theorem localSelfAutocrine (n : Option Bool) :
    humoralClass (some .localDiffusion) (some .self) n = .autocrine := by rfl
theorem localNeighborParacrine (n : Option Bool) :
    humoralClass (some .localDiffusion) (some .neighbor) n = .paracrine := by rfl
theorem neuronBloodNeurocrine (target : Option TargetRelation) :
    humoralClass (some .blood) target (some true) = .neurocrine := by rfl
theorem otherBloodTelecrine (t : Option TargetRelation) :
    humoralClass (some .blood) t (some false) = .telecrine := by rfl
theorem bloodOriginUnknown (t : Option TargetRelation) :
    humoralClass (some .blood) t none = .missingInput := by rfl

inductive RegulationMode where
  | neural | humoral | intrinsic
  deriving DecidableEq, Repr

-- The three mechanisms may coexist. Unknown and absent evidence are distinct.
def knownModes (neural humoral intrinsic : Option Bool) : List RegulationMode :=
  (if neural == some true then [.neural] else []) ++
  (if humoral == some true then [.humoral] else []) ++
  (if intrinsic == some true then [.intrinsic] else [])

theorem neuroHumoralCoexist (intrinsic : Option Bool) :
    RegulationMode.neural ∈ knownModes (some true) (some true) intrinsic ∧
    RegulationMode.humoral ∈ knownModes (some true) (some true) intrinsic := by
  simp [knownModes]
theorem unknownNeuralNotAsserted (h i : Option Bool) :
    RegulationMode.neural ∉ knownModes none h i := by
  cases h <;> cases i <;> simp_all [knownModes]
  all_goals split <;> simp_all
theorem allThreeModes :
    knownModes (some true) (some true) (some true) =
      [.neural,.humoral,.intrinsic] := by decide

inductive ControlMode where
  | feedback | feedforward | combined | neitherIdentified | missingInput
  deriving DecidableEq, Repr

def controlMode (usesOutputFeedback anticipatesDisturbance : Option Bool) : ControlMode :=
  match usesOutputFeedback, anticipatesDisturbance with
  | some true, some false => .feedback
  | some false, some true => .feedforward
  | some true, some true => .combined
  | some false, some false => .neitherIdentified
  | _, _ => .missingInput

theorem purelyFeedforward :
    controlMode (some false) (some true) = .feedforward := by rfl
theorem combinedControl :
    controlMode (some true) (some true) = .combined := by rfl
theorem noAnticipationFeedback :
    controlMode (some true) (some false) = .feedback := by rfl
theorem unknownOutputFeedback (anticipation : Option Bool) :
    controlMode none anticipation = .missingInput := by rfl

-- A discrete additive-error model for teaching feedback; no time-constant claim.
def errorAfter (target current correction : Int) : Int :=
  current + correction - target

theorem correctionFromAboveNoOvershoot (target current correction : Int)
    (_h0 : target ≤ current) (h1 : correction ≤ 0)
    (h2 : target - current ≤ correction) :
    0 ≤ errorAfter target current correction ∧
    errorAfter target current correction ≤ current - target := by
  unfold errorAfter
  omega

theorem correctionFromBelowNoOvershoot (target current correction : Int)
    (_h0 : current ≤ target) (h1 : 0 ≤ correction)
    (h2 : correction ≤ target - current) :
    current - target ≤ errorAfter target current correction ∧
    errorAfter target current correction ≤ 0 := by
  unfold errorAfter
  omega

theorem exactCorrectionReachesTarget (target current : Int) :
    errorAfter target current (target-current) = 0 := by
  unfold errorAfter
  omega

theorem zeroCorrectionPreservesError (target current : Int) :
    errorAfter target current 0 = current-target := by
  simp [errorAfter]

end Intro
