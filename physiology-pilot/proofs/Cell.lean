import Std

namespace Cell

inductive Sign where
  | negative | zero | positive
  deriving DecidableEq, Repr

def sign (value : Int) : Sign :=
  if value < 0 then .negative
  else if 0 < value then .positive
  else .zero

theorem signZero : sign 0 = .zero := by decide

theorem signPositive (value : Int) (h : 0 < value) : sign value = .positive := by
  have hn : ¬ value < 0 := by omega
  simp [sign, h, hn]

theorem signNegative (value : Int) (h : value < 0) : sign value = .negative := by
  simp [sign, h]

-- Positive difference means net outward diffusion for a permeable neutral solute.
def diffusionDirection (inside outside : Int) : Sign := sign (inside - outside)

theorem neutralDiffusionOutward (inside outside : Int) (h : outside < inside) :
    diffusionDirection inside outside = .positive := by
  apply signPositive
  omega

theorem neutralDiffusionInward (inside outside : Int) (h : inside < outside) :
    diffusionDirection inside outside = .negative := by
  apply signNegative
  omega

theorem neutralDiffusionBalanced (concentration : Int) :
    diffusionDirection concentration concentration = .zero := by
  simp [diffusionDirection, sign]

structure PumpTransfers where
  sodiumOut : Nat
  potassiumIn : Nat
  atp : Nat
  deriving Repr

def sodiumPump (cycles : Nat) : PumpTransfers := ⟨3 * cycles, 2 * cycles, cycles⟩

theorem pumpSodiumRatio (n : Nat) : (sodiumPump n).sodiumOut = 3 * n := by rfl
theorem pumpPotassiumRatio (n : Nat) : (sodiumPump n).potassiumIn = 2 * n := by rfl
theorem pumpNetPositiveOut (n : Nat) :
    (sodiumPump n).sodiumOut - (sodiumPump n).potassiumIn = n := by
  simp [sodiumPump]
  omega

inductive AcFamily where
  | gs | gi
  deriving DecidableEq, Repr

inductive AcEffect where
  | stimulates | inhibits
  deriving DecidableEq, Repr

-- Specific to the AC-cAMP signalling pathway.
def acEffect : AcFamily → AcEffect
  | .gs => .stimulates
  | .gi => .inhibits

theorem gsStimulatesAC : acEffect .gs = .stimulates := by rfl
theorem giInhibitsAC : acEffect .gi = .inhibits := by rfl
theorem acFamiliesOppose : acEffect .gs ≠ acEffect .gi := by decide

-- For positive concentrations and absolute temperature, the sign of the Nernst
-- expression equals the sign of valence * (outside - inside).
-- No theorem about the accuracy of the floating-point logarithm is asserted.
def nernstSign (inside outside valence : Int) : Sign :=
  sign (valence * (outside - inside))

def nernst37Approx (inside outside valence : Int) : Float :=
  (61.5 / valence.toFloat) *
    (Float.log (outside.toFloat / inside.toFloat) / Float.log 10.0)

theorem nernstEqualConcentrations (c z : Int) :
    nernstSign c c z = .zero := by simp [nernstSign, sign]

theorem nernstCationOutsideHigher (inside outside z : Int)
    (hc : inside < outside) (hz : 0 < z) :
    nernstSign inside outside z = .positive := by
  apply signPositive
  apply Int.mul_pos hz
  omega

theorem nernstAnionOutsideHigher (inside outside z : Int)
    (hc : inside < outside) (hz : z < 0) :
    nernstSign inside outside z = .negative := by
  apply signNegative
  rw [Int.mul_comm]
  apply Int.mul_neg_of_pos_of_neg
  · omega
  · exact hz

theorem nernstCationInsideHigher (inside outside z : Int)
    (hc : outside < inside) (hz : 0 < z) :
    nernstSign inside outside z = .negative := by
  apply signNegative
  apply Int.mul_neg_of_pos_of_neg hz
  omega

-- Textbook equation 2-3: the two-cation (K+, Na+) approximation at 37 °C.
structure GoldmanSums where
  outside : Int
  inside : Int
  deriving Repr

def goldmanSums (kOut kIn naOut naIn pK pNa : Int) : GoldmanSums :=
  ⟨pK * kOut + pNa * naOut, pK * kIn + pNa * naIn⟩

def goldmanSign (sums : GoldmanSums) : Sign := sign (sums.outside - sums.inside)

def goldman37Approx (sums : GoldmanSums) : Float :=
  61.5 * (Float.log (sums.outside.toFloat / sums.inside.toFloat) / Float.log 10.0)

theorem goldmanEqualSides (k na pK pNa : Int) :
    goldmanSign (goldmanSums k k na na pK pNa) = .zero := by
  simp [goldmanSign, goldmanSums, sign]

theorem goldmanPotassiumOnly (ko ki nao nai pk : Int) :
    goldmanSums ko ki nao nai pk 0 = ⟨pk * ko, pk * ki⟩ := by
  simp [goldmanSums]

theorem goldmanSodiumOnly (ko ki nao nai pna : Int) :
    goldmanSums ko ki nao nai 0 pna = ⟨pna * nao, pna * nai⟩ := by
  simp [goldmanSums]

-- Equation 2-4 rearranged to avoid division by zero.
-- nS × mV = pA, conventional positive outward current.
def channelCurrent (conductanceNs vmMv equilibriumMv : Int) : Int :=
  conductanceNs * (vmMv - equilibriumMv)

theorem currentAtEquilibrium (g v : Int) : channelCurrent g v v = 0 := by
  simp [channelCurrent]

theorem currentWithClosedConductance (v e : Int) : channelCurrent 0 v e = 0 := by
  simp [channelCurrent]

theorem currentOutward (g v e : Int) (hg : 0 < g) (hv : e < v) :
    0 < channelCurrent g v e := by
  unfold channelCurrent
  apply Int.mul_pos hg
  omega

theorem currentInward (g v e : Int) (hg : 0 < g) (hv : v < e) :
    channelCurrent g v e < 0 := by
  unfold channelCurrent
  apply Int.mul_neg_of_pos_of_neg hg
  omega

-- Equation 2-5: I = N * P_open * i. Probability represented as basis points.
-- numerator / 10000 gives current in pA, exactly.
def populationNumerator (count openBp singlePa : Int) : Int :=
  count * openBp * singlePa

theorem populationNoChannels (p i : Int) : populationNumerator 0 p i = 0 := by
  simp [populationNumerator]

theorem populationAllClosed (n i : Int) : populationNumerator n 0 i = 0 := by
  simp [populationNumerator]

theorem populationAllOpen (n i : Int) :
    populationNumerator n 10000 i = 10000 * (n * i) := by
  simp [populationNumerator, Int.mul_left_comm, Int.mul_assoc]

-- Equation 2-6 rearranged as Q = C * V. pF × mV = fC.
def capacitorCharge (capacitancePf voltageMv : Int) : Int :=
  capacitancePf * voltageMv

theorem capacitorZeroVoltage (c : Int) : capacitorCharge c 0 = 0 := by
  simp [capacitorCharge]

theorem capacitorVoltageReversal (c v : Int) :
    capacitorCharge c (-v) = -(capacitorCharge c v) := by
  exact Int.mul_neg c v

inductive RefractoryPhase where
  | absolute | relative | resting
  deriving DecidableEq, Repr

inductive ExcitationPossibility where
  | blocked | insufficient | possible | missingInput
  deriving DecidableEq, Repr

-- 'Adequate' means sufficient against the current threshold and other fixed
-- experimental conditions. A possible response is not guaranteed.
def excitationPossibility (phase : Option RefractoryPhase) (adequate : Option Bool) :
    ExcitationPossibility :=
  match phase, adequate with
  | some .absolute, _ => .blocked
  | some .relative, some true | some .resting, some true => .possible
  | some .relative, some false | some .resting, some false => .insufficient
  | _, _ => .missingInput

theorem absoluteAlwaysBlocked (s : Option Bool) :
    excitationPossibility (some .absolute) s = .blocked := by rfl

theorem relativeAdequatePossible :
    excitationPossibility (some .relative) (some true) = .possible := by rfl

theorem relativeInadequateInsufficient :
    excitationPossibility (some .relative) (some false) = .insufficient := by rfl

theorem relativeUnknownMissing :
    excitationPossibility (some .relative) none = .missingInput := by rfl

-- Symmetric sliding filament geometry; use only lengths in its overlap domain.
-- I denotes combined I-band regions in one sarcomere, H is clipped at zero.
structure Bands where
  a : Nat
  i : Nat
  h : Nat
  deriving Repr

def bands (length thick thin : Nat) : Bands :=
  ⟨thick, length - thick, length - 2 * thin⟩

theorem aBandConstant (before after thick thin : Nat) :
    (bands before thick thin).a = (bands after thick thin).a := by rfl

theorem iBandNonincreasing (before after thick thin : Nat) (h : after ≤ before) :
    (bands after thick thin).i ≤ (bands before thick thin).i := by
  exact Nat.sub_le_sub_right h thick

theorem hBandNonincreasing (before after thick thin : Nat) (h : after ≤ before) :
    (bands after thick thin).h ≤ (bands before thick thin).h := by
  exact Nat.sub_le_sub_right h (2 * thin)

theorem iBandStrictShortening (before after thick thin : Nat)
    (h1 : thick ≤ after) (h2 : after < before) :
    (bands after thick thin).i < (bands before thick thin).i := by
  simp [bands]
  omega

inductive MuscleType where
  | skeletal | cardiac | smooth
  deriving DecidableEq, Repr

inductive CalciumSensor where
  | troponinC | calmodulinMLCK
  deriving DecidableEq, Repr

def calciumSensor : MuscleType → CalciumSensor
  | .skeletal | .cardiac => .troponinC
  | .smooth => .calmodulinMLCK

theorem skeletalSensor : calciumSensor .skeletal = .troponinC := by rfl
theorem cardiacSensor : calciumSensor .cardiac = .troponinC := by rfl
theorem smoothSensor : calciumSensor .smooth = .calmodulinMLCK := by rfl
theorem muscleSensorsDiffer : calciumSensor .smooth ≠ calciumSensor .skeletal := by decide

end Cell
