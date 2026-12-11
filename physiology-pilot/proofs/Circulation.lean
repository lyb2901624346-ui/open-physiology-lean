import Std
namespace Circulation

def cycleMs (hr : Nat) : Nat × Nat := (60000, hr)
theorem cycle75 : cycleMs 75 = (60000,75) := rfl
theorem cyclePositiveDenom (hr : Nat) (h : 0 < hr) : 0 < (cycleMs hr).2 := h
theorem cycleDoubleRate (hr : Nat) : (cycleMs (2*hr)).2 = 2*(cycleMs hr).2 := rfl
inductive Phase where
  | isoContraction | rapidEjection | reducedEjection | isoRelaxation | rapidFilling | reducedFilling | atrialSystole
  deriving DecidableEq, Repr
structure PhaseSpec where
  avOpen : Bool
  semilunarOpen : Bool
  volumeTrend : String
  flow : String
  deriving DecidableEq, Repr
def ventricularPhase : Phase → PhaseSpec
  | .isoContraction | .isoRelaxation => ⟨false,false,"unchanged","none"⟩
  | .rapidEjection | .reducedEjection => ⟨false,true,"decreasing","ventricle_to_artery"⟩
  | .rapidFilling | .reducedFilling | .atrialSystole => ⟨true,false,"increasing","atrium_to_ventricle"⟩
theorem valvesNeverBothOpen (p : Phase) : ((ventricularPhase p).avOpen && (ventricularPhase p).semilunarOpen) = false := by cases p <;> rfl
theorem isolatedVentricle (p : Phase) : ((ventricularPhase p).avOpen = false ∧ (ventricularPhase p).semilunarOpen = false) ↔ (p = .isoContraction ∨ p = .isoRelaxation) := by cases p <;> decide
theorem reducedEjectionStillOutflow : (ventricularPhase .reducedEjection).flow = "ventricle_to_artery" := rfl
theorem fillingMeansVolumeIncrease (p : Phase) : (ventricularPhase p).avOpen = true → (ventricularPhase p).volumeTrend = "increasing" := by cases p <;> decide

def strokeVolume (edv esv : Nat) : Nat := edv - esv
def efNumerator (edv esv : Nat) : Nat := 100 * strokeVolume edv esv
theorem strokeConservation (edv esv : Nat) (h : esv ≤ edv) : strokeVolume edv esv + esv = edv := by unfold strokeVolume; omega
theorem strokeBound (edv esv : Nat) : strokeVolume edv esv ≤ edv := Nat.sub_le _ _
theorem efBound (edv esv : Nat) : efNumerator edv esv ≤ 100*edv := by unfold efNumerator; exact Nat.mul_le_mul_left 100 (strokeBound edv esv)
theorem strokeExample : strokeVolume 125 55 = 70 ∧ efNumerator 125 55 = 7000 := by decide
theorem efZero (edv : Nat) : efNumerator edv edv = 0 := by simp [efNumerator,strokeVolume]
def cardiacOutput (sv hr : Nat) := sv * hr
theorem outputExample : cardiacOutput 70 75 = 5250 := rfl
theorem outputRateMonotonic (sv a b : Nat) (h : a ≤ b) : cardiacOutput sv a ≤ cardiacOutput sv b := Nat.mul_le_mul_left sv h
theorem outputStrokeMonotonic (a b hr : Nat) (h : a ≤ b) : cardiacOutput a hr ≤ cardiacOutput b hr := Nat.mul_le_mul_right hr h
-- ml/min divided by cm² with conversion to L/(min*m²).
def cardiacIndex (co bsaCm2 : Nat) : Nat × Nat := (10*co,bsaCm2)
theorem indexExample : cardiacIndex 5250 17500 = (52500,17500) := rfl
theorem indexPositiveDenom (co bsa : Nat) (h : 0 < bsa) : 0 < (cardiacIndex co bsa).2 := h
theorem indexNumeratorMonotonic (a b s : Nat) (h : a ≤ b) : (cardiacIndex a s).1 ≤ (cardiacIndex b s).1 := by unfold cardiacIndex; omega
def cardiacReserve (rest maximum : Nat) := maximum - rest
theorem reserveConservation (r m : Nat) (h : r ≤ m) : cardiacReserve r m + r = m := by unfold cardiacReserve; omega
theorem reserveExample : cardiacReserve 5000 25000 = 20000 := rfl

inductive Load where | preload | afterload | contractility deriving DecidableEq, Repr
inductive Change where | increase | decrease deriving DecidableEq, Repr
def opposite : Change → Change | .increase => .decrease | .decrease => .increase
def strokeTendency (factor : Load) (change : Change) : Change :=
  match factor with | .afterload => opposite change | _ => change
theorem afterloadIncreasesReducesSV : strokeTendency .afterload .increase = .decrease := rfl
theorem frankStarlingAscending : strokeTendency .preload .increase = .increase := rfl
theorem inotropyIncreasesSV : strokeTendency .contractility .increase = .increase := rfl
theorem changeReversal (f : Load) (c : Change) : strokeTendency f (opposite c) = opposite (strokeTendency f c) := by cases f <;> cases c <;> rfl

-- Pressure-volume work proxy only, numerator in µJ with denominator 1000.
def pressureWorkMicroJNumerator (sv dp : Nat) := 133322 * sv * dp
def minuteWorkNumerator (work hr : Nat) := work * hr
theorem workZero (dp : Nat) : pressureWorkMicroJNumerator 0 dp = 0 := by simp [pressureWorkMicroJNumerator]
theorem minuteWorkExample : minuteWorkNumerator 803 75 = 60225 := rfl
theorem minuteWorkMonotonic (work a b : Nat) (h : a ≤ b) : minuteWorkNumerator work a ≤ minuteWorkNumerator work b := Nat.mul_le_mul_left work h
inductive Sound where | s1 | s2 | s3 | s4 deriving DecidableEq, Repr
def soundEvent : Sound → String × String
  | .s1 => ("av_valve_closure","onset_ventricular_systole")
  | .s2 => ("semilunar_valve_closure","onset_ventricular_diastole")
  | .s3 => ("rapid_filling_vibration","end_rapid_filling")
  | .s4 => ("atrial_contraction_vibration","late_diastole")
theorem firstSound : (soundEvent .s1).1 = "av_valve_closure" := rfl
theorem secondSound : (soundEvent .s2).1 = "semilunar_valve_closure" := rfl
theorem fillingSoundsDistinct : soundEvent .s3 ≠ soundEvent .s4 := by decide

inductive Myocyte where | ventricular | sinoatrial | purkinje deriving DecidableEq, Repr
inductive APPhase where | p0 | p1 | p2 | p3 | p4 deriving DecidableEq, Repr
def phaseCurrent (cell : Myocyte) (phase : APPhase) : String :=
  match cell,phase with
  | .sinoatrial,.p0 => "L_type_Ca_in"
  | .sinoatrial,.p1 | .sinoatrial,.p2 => "no_distinct_phase"
  | .sinoatrial,.p3 => "K_out"
  | .sinoatrial,.p4 => "declining_K_out_If_Ca_in"
  | _,.p0 => "fast_Na_in"
  | _,.p1 => "transient_K_out"
  | _,.p2 => "Ca_in_balanced_by_K_out"
  | _,.p3 => "K_out"
  | .ventricular,.p4 => "stable_rest_IK1_and_ion_homeostasis"
  | .purkinje,.p4 => "spontaneous_depolarization_If_and_K_current"
theorem ventricularPhase0 : phaseCurrent .ventricular .p0 = "fast_Na_in" := rfl
theorem sinusPhase0 : phaseCurrent .sinoatrial .p0 = "L_type_Ca_in" := rfl
theorem sinusNoPlateau : phaseCurrent .sinoatrial .p2 = "no_distinct_phase" := rfl
theorem ventricularPlateau : phaseCurrent .ventricular .p2 = "Ca_in_balanced_by_K_out" := rfl
theorem purkinjeFast : phaseCurrent .purkinje .p0 = phaseCurrent .ventricular .p0 := rfl
theorem phase4Differs : phaseCurrent .purkinje .p4 ≠ phaseCurrent .ventricular .p4 := by decide
def rampTimeNumerator (mdp threshold : Int) : Int := 1000*(threshold-mdp)
theorem rampPositive (m t : Int) (h : m < t) : 0 < rampTimeNumerator m t := by unfold rampTimeNumerator; omega
theorem rampLargerGap (m t u : Int) (h : t ≤ u) : rampTimeNumerator m t ≤ rampTimeNumerator m u := by unfold rampTimeNumerator; omega
theorem rampExample : rampTimeNumerator (-60) (-40) = 20000 := rfl
inductive Station where | sa | atria | av | his | bundleBranches | purkinje | ventricles deriving DecidableEq, Repr
def conductionRank : Station → Nat
  | .sa => 0 | .atria => 1 | .av => 2 | .his => 3 | .bundleBranches => 4 | .purkinje => 5 | .ventricles => 6
def conductionPath : List Station := [.sa,.atria,.av,.his,.bundleBranches,.purkinje,.ventricles]
theorem conductionOrdered : conductionPath.map conductionRank = [0,1,2,3,4,5,6] := rfl
theorem conductionUnique : conductionPath.Nodup := by decide
theorem avBeforeHis : conductionRank .av < conductionRank .his := by decide
inductive Refractory where | effective | relative | supernormal | recovered deriving DecidableEq, Repr
def thresholdTendency : Refractory → String
 | .effective => "no_propagated_response"
 | .relative => "higher_threshold"
 | .supernormal => "lower_threshold"
 | .recovered => "baseline_threshold"
theorem effectiveBlocked : thresholdTendency .effective = "no_propagated_response" := rfl
theorem relativeVsSupernormal : thresholdTendency .relative ≠ thresholdTendency .supernormal := by decide
inductive ECG where | p | qrs | t | u | prInterval | prSegment | qt | st deriving DecidableEq, Repr
def ecgMeaning : ECG → String
 | .p => "atrial_depolarization"
 | .qrs => "ventricular_depolarization"
 | .t => "ventricular_repolarization"
 | .u => "mechanism_uncertain"
 | .prInterval => "atrial_onset_to_ventricular_onset"
 | .prSegment => "post_atrial_to_ventricular_onset"
 | .qt => "ventricular_depolarization_to_repolarization_end"
 | .st => "ventricles_depolarized_plateau"
theorem ecgAtrial : ecgMeaning .p = "atrial_depolarization" := rfl
theorem ecgQRS : ecgMeaning .qrs = "ventricular_depolarization" := rfl
theorem ecgT : ecgMeaning .t = "ventricular_repolarization" := rfl
theorem ecgPRDistinct : ecgMeaning .prInterval ≠ ecgMeaning .prSegment := by decide
inductive Vessel where | elastic | distribution | preResistance | sphincter | exchange | postResistance | capacitance | shunt deriving DecidableEq, Repr
def vesselFunction : Vessel → String
 | .elastic => "store_elastic_energy_and_smooth_pulsatility"
 | .distribution => "distribute_blood_to_organs"
 | .preResistance => "major_adjustable_flow_resistance"
 | .sphincter => "regulate_entry_to_true_capillaries"
 | .exchange => "blood_tissue_exchange"
 | .postResistance => "regulate_capillary_pressure"
 | .capacitance => "blood_reservoir_and_return"
 | .shunt => "bypass_exchange_bed"
theorem exchangeVessel : vesselFunction .exchange = "blood_tissue_exchange" := rfl
theorem capacitanceVessel : vesselFunction .capacitance = "blood_reservoir_and_return" := rfl
theorem shuntDistinct : vesselFunction .shunt ≠ vesselFunction .exchange := by decide

def averageVelocity (flow area : Nat) : Nat × Nat := (flow,area)
theorem velocityZero (a : Nat) : (averageVelocity 0 a).1 = 0 := rfl
theorem velocityDenomPositive (f a : Nat) (h : 0 < a) : 0 < (averageVelocity f a).2 := h
def pressureGradient (up down : Int) := up-down
theorem zeroGradient (p : Int) : pressureGradient p p = 0 := by simp [pressureGradient]
theorem gradientReverse (a b : Int) : pressureGradient a b = -pressureGradient b a := by unfold pressureGradient; omega
theorem gradientMonotonic (a b k : Int) (h : 0 ≤ k) : pressureGradient a b ≤ pressureGradient (a+k) b := by unfold pressureGradient; omega
def radiusPower (r : Nat) := r*r*r*r
def radiusFlowRatio (before after : Nat) : Nat × Nat := (radiusPower after,radiusPower before)
theorem radiusDoubleExample : radiusFlowRatio 10 20 = (160000,10000) := rfl
theorem unchangedRadius (r : Nat) : (radiusFlowRatio r r).1 = (radiusFlowRatio r r).2 := rfl
theorem radiusRatioReverse (a b : Nat) : (radiusFlowRatio a b).1 = (radiusFlowRatio b a).2 := rfl
theorem radiusPowerPositive (r : Nat) (h : 0 < r) : 0 < radiusPower r := by unfold radiusPower; exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos h h) h) h
theorem doubleRadiusFactor (r : Nat) : radiusPower (2*r) = 16*radiusPower r := by
  unfold radiusPower
  simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
def reynoldsNumerator (rho speed diameter : Nat) := rho*speed*diameter
theorem reynoldsStationary (r d : Nat) : reynoldsNumerator r 0 d = 0 := by simp [reynoldsNumerator]
theorem reynoldsExample : reynoldsNumerator 1000 1000 10 = 10000000 := rfl
def pulsePressure (sys dia : Int) := sys-dia
def mapNumerator (sys dia : Int) := sys+2*dia
theorem pulsePlusDiastolic (s d : Int) : pulsePressure s d + d = s := by unfold pulsePressure; omega
theorem mapBetween (s d : Int) (h : d ≤ s) : 3*d ≤ mapNumerator s d ∧ mapNumerator s d ≤ 3*s := by unfold mapNumerator; omega
theorem mapExample : mapNumerator 120 80 = 280 := rfl
def filtrationPressure (pc pi pia pit : Int) := pc + pit - pi - pia
theorem filtrationCapillaryRise (pc pi pia pit k : Int) : filtrationPressure (pc+k) pi pia pit = filtrationPressure pc pi pia pit + k := by unfold filtrationPressure; omega
theorem filtrationPlasmaOncoticRise (pc pi pia pit k : Int) : filtrationPressure pc pi (pia+k) pit = filtrationPressure pc pi pia pit - k := by unfold filtrationPressure; omega
theorem filtrationTissueOncoticRise (pc pi pia pit k : Int) : filtrationPressure pc pi pia (pit+k) = filtrationPressure pc pi pia pit + k := by unfold filtrationPressure; omega
theorem filtrationTissueHydrostaticRise (pc pi pia pit k : Int) : filtrationPressure pc (pi+k) pia pit = filtrationPressure pc pi pia pit - k := by unfold filtrationPressure; omega
structure ReflexSpec where
  firing : Change
  vagal : Change
  sympathetic : Change
  heartRate : Change
  peripheralResistance : Change
  pressureCorrection : Change
  deriving DecidableEq, Repr
def baroreflex (c : Change) : ReflexSpec := ⟨c,c,opposite c,opposite c,opposite c,opposite c⟩
theorem baroreflexOpposes (c : Change) : (baroreflex c).pressureCorrection = opposite c := rfl
theorem baroreflexHigherBP : (baroreflex .increase).heartRate = .decrease := rfl
theorem baroreflexLowerBP : (baroreflex .decrease).peripheralResistance = .increase := rfl
theorem autonomicOpposition (c : Change) : (baroreflex c).vagal ≠ (baroreflex c).sympathetic := by cases c <;> decide
inductive Receptor where | cardiacBeta1 | cardiacM | vascularAlpha1 | vascularBeta2 | vascularV1 | renalV2 deriving DecidableEq, Repr
def receptorEffect : Receptor → String
 | .cardiacBeta1 => "increase_rate_conduction_contractility"
 | .cardiacM => "decrease_rate_av_conduction_atrial_contractility"
 | .vascularAlpha1 => "vasoconstriction"
 | .vascularBeta2 => "vasodilation"
 | .vascularV1 => "vasoconstriction"
 | .renalV2 => "increase_water_reabsorption"
theorem cardiacSympathetic : receptorEffect .cardiacBeta1 = "increase_rate_conduction_contractility" := rfl
theorem alphaBetaDifferent : receptorEffect .vascularAlpha1 ≠ receptorEffect .vascularBeta2 := by decide
theorem v1v2Different : receptorEffect .vascularV1 ≠ receptorEffect .renalV2 := by decide
inductive RASEnzyme where | renin | ace deriving DecidableEq, Repr
def rasStep : RASEnzyme → String × String
 | .renin => ("angiotensinogen","AngI")
 | .ace => ("AngI","AngII")
theorem reninProduct : (rasStep .renin).2 = "AngI" := rfl
theorem rasChain : (rasStep .renin).2 = (rasStep .ace).1 := rfl
theorem aceProduct : (rasStep .ace).2 = "AngII" := rfl
inductive Bed where | systemicLocal | pulmonaryLocal deriving DecidableEq, Repr
def localHypoxia : Bed → String
 | .systemicLocal => "vasodilation_tendency"
 | .pulmonaryLocal => "vasoconstriction_tendency"
theorem pulmonaryHypoxiaConstricts : localHypoxia .pulmonaryLocal = "vasoconstriction_tendency" := rfl
theorem bedsDiffer : localHypoxia .systemicLocal ≠ localHypoxia .pulmonaryLocal := by decide
def cerebralPerfusion (map icp : Int) := map - icp
theorem cppExample : cerebralPerfusion 90 10 = 80 := rfl
theorem cppIcpIncrease (m i k : Int) : cerebralPerfusion m (i+k) = cerebralPerfusion m i-k := by unfold cerebralPerfusion; omega
theorem cppMapIncrease (m i k : Int) : cerebralPerfusion (m+k) i = cerebralPerfusion m i+k := by unfold cerebralPerfusion; omega
inductive Ventricle where | left | right deriving DecidableEq, Repr
def coronaryPhase : Ventricle → String
 | .left => "predominantly_diastolic"
 | .right => "less_systolic_diastolic_difference"
theorem leftCoronaryDiastolic : coronaryPhase .left = "predominantly_diastolic" := rfl
theorem coronarySidesDiffer : coronaryPhase .left ≠ coronaryPhase .right := by decide
end Circulation
