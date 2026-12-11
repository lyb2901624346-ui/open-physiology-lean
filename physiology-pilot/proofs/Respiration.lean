import Std
namespace Respiration

inductive Direction where | inward | outward | balanced deriving DecidableEq, Repr
def gradientDirection (up down : Int) : Direction :=
  if up > down then .inward else if up < down then .outward else .balanced
theorem equalPressure (p : Int) : gradientDirection p p = .balanced := by simp [gradientDirection]
theorem positiveGradient (a b : Int) (h : a > b) : gradientDirection a b = .inward := by simp [gradientDirection,h]
theorem negativeGradient (a b : Int) (h : a < b) : gradientDirection a b = .outward := by
  have hn : ¬ a > b := by omega
  simp [gradientDirection,hn,h]

inductive BreathPhase where | quietInspiration | quietExpiration | forcedInspiration | forcedExpiration deriving DecidableEq, Repr
def breathMechanics : BreathPhase → String × String
  | .quietInspiration => ("active","diaphragm_external_intercostals")
  | .quietExpiration => ("passive","elastic_recoil")
  | .forcedInspiration => ("active","inspiratory_and_accessory_muscles")
  | .forcedExpiration => ("active","internal_intercostals_abdominals")
theorem quietInspirationActive : (breathMechanics .quietInspiration).1 = "active" := rfl
theorem quietExpirationPassive : (breathMechanics .quietExpiration).1 = "passive" := rfl
theorem forcedExpirationActive : (breathMechanics .forcedExpiration).1 = "active" := rfl

def transpulmonary (alv pleural : Int) := alv-pleural
theorem transpulmonaryExample : transpulmonary 0 (-5000) = 5000 := rfl
theorem pleuralFallRaisesTranspulmonary (a p d : Int) : transpulmonary a (p-d) = transpulmonary a p+d := by unfold transpulmonary; omega
theorem transpulmonaryZero (p : Int) : transpulmonary p p = 0 := by simp [transpulmonary]

-- ΔV mL / ΔP milli-cmH2O -> mL/cmH2O.
def complianceNumerator (dv : Nat) := 1000*dv
theorem complianceZero : complianceNumerator 0 = 0 := rfl
theorem complianceVolumeMonotonic (a b : Nat) (h : a ≤ b) : complianceNumerator a ≤ complianceNumerator b := by unfold complianceNumerator; omega
theorem complianceExample : complianceNumerator 500 = 500000 := rfl
def specificCompliance (c frc : Nat) : Nat × Nat := (c,frc)
theorem specificExample : specificCompliance 200 2500 = (200,2500) := rfl
theorem specificDenominator (c f : Nat) (h : f>0) : (specificCompliance c f).2>0 := h
def combinedCompliance (lung chest : Nat) : Nat × Nat := (lung*chest,lung+chest)
theorem combinedExample : combinedCompliance 200 200 = (40000,400) := rfl
theorem combinedSymmetric (a b : Nat) : combinedCompliance a b = combinedCompliance b a := by simp [combinedCompliance,Nat.mul_comm,Nat.add_comm]
theorem combinedPositive (a b : Nat) (h : 0<a) : 0<(combinedCompliance a b).2 := by unfold combinedCompliance; omega
theorem combinedAtMostLung (a b : Nat) : (combinedCompliance a b).1 ≤ a*(combinedCompliance a b).2 := by
  simp only [combinedCompliance, Nat.mul_add]
  omega
theorem combinedAtMostChest (a b : Nat) : (combinedCompliance a b).1 ≤ b*(combinedCompliance a b).2 := by
  simp only [combinedCompliance, Nat.mul_add]
  rw [Nat.mul_comm a b]
  omega

-- Single spherical liquid-gas interface, T mN/m and r µm; P = 2000*T/r Pa.
def laplaceNumerator (t : Nat) := 2000*t
theorem laplaceZero : laplaceNumerator 0 = 0 := rfl
theorem laplaceDoubleTension (t : Nat) : laplaceNumerator (2*t) = 2*laplaceNumerator t := by unfold laplaceNumerator; omega
theorem laplaceExample : laplaceNumerator 25 = 50000 := rfl
def airwayResistance (dp flow : Nat) : Nat × Nat := (dp,flow)
theorem airwayResistanceExample : airwayResistance 1000 500 = (1000,500) := rfl
theorem airwayPositiveDenom (p q : Nat) (h : q>0) : (airwayResistance p q).2>0 := h

structure Capacities where
  ic : Nat
  frc : Nat
  vc : Nat
  tlc : Nat
  deriving DecidableEq, Repr
def lungCapacities (tv irv erv rv : Nat) : Capacities :=
  ⟨tv+irv,erv+rv,tv+irv+erv,tv+irv+erv+rv⟩
theorem tlcFromICFRC (tv i e r : Nat) : (lungCapacities tv i e r).tlc = (lungCapacities tv i e r).ic+(lungCapacities tv i e r).frc := by simp only [lungCapacities]; omega
theorem tlcFromVCRV (tv i e r : Nat) : (lungCapacities tv i e r).tlc = (lungCapacities tv i e r).vc+r := rfl
theorem vcAtMostTlc (tv i e r : Nat) : (lungCapacities tv i e r).vc ≤ (lungCapacities tv i e r).tlc := by simp only [lungCapacities]; omega
theorem capacityExample : lungCapacities 500 2000 1000 1500 = ⟨2500,2500,3500,5000⟩ := rfl
def percentNumerator (part : Nat) := 100*part
theorem percentBound (x y : Nat) (h : x≤y) : percentNumerator x≤100*y := Nat.mul_le_mul_left 100 h
theorem percentFull (x : Nat) : percentNumerator x=100*x := rfl

structure Ventilation where
  minute : Nat
  alveolar : Nat
  dead : Nat
  deriving DecidableEq, Repr
def minuteAlveolar (tv frequency dead : Nat) : Ventilation :=
  ⟨tv*frequency,(tv-dead)*frequency,dead*frequency⟩
theorem ventilationConservation (tv f d : Nat) (h : d≤tv) :
    (minuteAlveolar tv f d).alveolar+(minuteAlveolar tv f d).dead=(minuteAlveolar tv f d).minute := by
  have hsum : tv-d+d=tv := by omega
  simp only [minuteAlveolar, ← Nat.add_mul, hsum]
theorem ventilationExample : minuteAlveolar 500 12 150 = ⟨6000,4200,1800⟩ := rfl
theorem ventilationDeepSlowExample : minuteAlveolar 1000 8 150 = ⟨8000,6800,1200⟩ := rfl
theorem ventilationShallowFastExample : minuteAlveolar 250 32 150 = ⟨8000,3200,4800⟩ := rfl
theorem deadSpaceZero (tv f : Nat) : (minuteAlveolar tv f 0).alveolar=(minuteAlveolar tv f 0).minute := by simp [minuteAlveolar]
theorem tvEqualDeadSpace (tv f : Nat) : (minuteAlveolar tv f tv).alveolar=0 := by simp [minuteAlveolar]
def ventilationReserveNumerator (maximum resting : Nat) := 100*(maximum-resting)
theorem reserveBound (m r : Nat) : ventilationReserveNumerator m r ≤ 100*m := Nat.mul_le_mul_left 100 (Nat.sub_le _ _)
theorem reserveExample : ventilationReserveNumerator 150000 6000 = 14400000 := rfl
theorem reserveZero (m : Nat) : ventilationReserveNumerator m m=0 := by simp [ventilationReserveNumerator]

def partialPressureNumerator (total bp : Nat) := total*bp
theorem partialPressureBound (t b : Nat) (h : b≤10000) : partialPressureNumerator t b≤t*10000 := Nat.mul_le_mul_left t h
theorem partialPressureExample : partialPressureNumerator 760 2100 = 1596000 := rfl
theorem fractionZero (p : Nat) : partialPressureNumerator p 0 = 0 := by simp [partialPressureNumerator]
def diffusionGradient (source target : Int) := gradientDirection source target
theorem diffusionDownhill (a b : Int) (h : a>b) : diffusionGradient a b=.inward := positiveGradient a b h
theorem diffusionBalanced (a : Int) : diffusionGradient a a=.balanced := equalPressure a

-- Same gas, temperature and solubility. D2/D1 for positive magnitude gradients.
def diffusionRatio (p1 a1 d1 p2 a2 d2 : Nat) : Nat × Nat := (p2*a2*d1,p1*a1*d2)
theorem diffusionRatioExample : diffusionRatio 10 20 2 10 40 2 = (800,400) := rfl
theorem diffusionSame (p a d : Nat) : (diffusionRatio p a d p a d).1 = (diffusionRatio p a d p a d).2 := rfl
theorem diffusionRatioPositiveDenom (p a d p2 a2 d2 : Nat) (hp:p>0) (ha:a>0) (hd:d2>0) :
    (diffusionRatio p a d p2 a2 d2).2>0 := Nat.mul_pos (Nat.mul_pos hp ha) hd
def lungDiffusingCapacity (gasMLMin : Nat) (alv cap : Int) : Nat × Nat := (gasMLMin,(alv-cap).natAbs)
theorem diffusingCapacitySymmetric (v : Nat) (a b : Int) : lungDiffusingCapacity v a b = lungDiffusingCapacity v b a := by
  have h : a-b = -(b-a) := by omega
  simp [lungDiffusingCapacity,h]
theorem diffusingExample : lungDiffusingCapacity 200 100 90 = (200,10) := rfl

inductive VQClass where | undefined | noPerfusion | noVentilation | belowReference | atReference | aboveReference deriving DecidableEq, Repr
def vqClass (v q : Nat) : VQClass :=
  if q=0 then (if v=0 then .undefined else .noPerfusion)
  else if v=0 then .noVentilation
  else if 100*v < 84*q then .belowReference
  else if 84*q < 100*v then .aboveReference else .atReference
theorem vqReference : vqClass 4200 5000 = .atReference := rfl
theorem vqNoPerfusion (v : Nat) (h : v>0) : vqClass v 0=.noPerfusion := by
  have h' : v≠0 := by omega
  simp [vqClass,h']
theorem vqNoVentilation (q : Nat) (h : q>0) : vqClass 0 q=.noVentilation := by
  have h' : q≠0 := by omega
  simp [vqClass,h']
theorem vqUndefined : vqClass 0 0=.undefined := rfl
theorem vqAtReference (v q : Nat) (_hv:v>0) (hq:q>0) (h:100*v=84*q) : vqClass v q=.atReference := by
  have hv' : v≠0 := by omega
  have hq' : q≠0 := by omega
  simp [vqClass,hv',hq',h]

-- Nominal 1.34 mL/g * Hb mg/dL -> capacity numerator / 100000 mL/dL.
def hbCapacityNumerator (hb : Nat) := 134*hb
def hbBoundNumerator (hb satBp : Nat) := hbCapacityNumerator hb*satBp
theorem hbCapacityExample : hbCapacityNumerator 15000=2010000 := rfl
theorem hbBoundAtMostCapacity (h s : Nat) (hs:s≤10000) : hbBoundNumerator h s≤hbCapacityNumerator h*10000 := Nat.mul_le_mul_left _ hs
theorem hbBoundZero (h : Nat) : hbBoundNumerator h 0=0 := by simp [hbBoundNumerator]
theorem hbAtFullSat (h : Nat) : hbBoundNumerator h 10000=hbCapacityNumerator h*10000 := rfl

inductive Factor where | ph | pco2 | temperature | dpg deriving DecidableEq, Repr
inductive Change where | increase | decrease deriving DecidableEq, Repr
inductive Shift where | left | right deriving DecidableEq, Repr
def curveShift : Factor → Change → Shift
  | .ph,.increase => .left
  | .ph,.decrease => .right
  | _,.increase => .right
  | _,.decrease => .left
theorem bohrPH : curveShift .ph .decrease=.right := rfl
theorem bohrCO2 : curveShift .pco2 .increase=.right := rfl
theorem tempIncrease : curveShift .temperature .increase=.right := rfl
theorem dpgIncrease : curveShift .dpg .increase=.right := rfl
theorem phOppositeCO2 (c : Change) : curveShift .ph c ≠ curveShift .pco2 c := by cases c <;> decide

inductive Location where | tissues | lungs deriving DecidableEq, Repr
def chlorideShift : Location → String × String
  | .tissues => ("out_of_rbc","into_rbc")
  | .lungs => ("into_rbc","out_of_rbc")
theorem tissueChloride : (chlorideShift .tissues).2="into_rbc" := rfl
theorem lungChloride : (chlorideShift .lungs).2="out_of_rbc" := rfl
theorem chlorideCounterflow : (chlorideShift .tissues).1=(chlorideShift .lungs).2 := rfl
def haldaneEffect : Location → String
  | .tissues => "deoxygenation_promotes_CO2_uptake"
  | .lungs => "oxygenation_promotes_CO2_release"
theorem haldaneTissue : haldaneEffect .tissues="deoxygenation_promotes_CO2_uptake" := rfl
theorem haldaneLung : haldaneEffect .lungs="oxygenation_promotes_CO2_release" := rfl

inductive Stimulus where | arterialLowPO2 | arterialHighPCO2 | arterialHighH | centralHighH deriving DecidableEq, Repr
structure ChemoreceptorResponse where
  peripheral : String
  central : String
  deriving DecidableEq, Repr
def chemoreceptors : Stimulus → ChemoreceptorResponse
  | .arterialLowPO2 => ⟨"direct_stimulus","not_direct_stimulus"⟩
  | .arterialHighPCO2 => ⟨"stimulated","indirect_via_local_H"⟩
  | .arterialHighH => ⟨"direct_stimulus","limited_direct_access"⟩
  | .centralHighH => ⟨"not_specified","direct_stimulus"⟩
theorem centralNotLowO2 : (chemoreceptors .arterialLowPO2).central="not_direct_stimulus" := rfl
theorem centralHStimulus : (chemoreceptors .centralHighH).central="direct_stimulus" := rfl
theorem centralCO2Indirect : (chemoreceptors .arterialHighPCO2).central="indirect_via_local_H" := rfl

inductive Stretch where | inflation | deflation deriving DecidableEq, Repr
def stretchResponse : Stretch → String
  | .inflation => "inhibits_inspiration"
  | .deflation => "promotes_inspiration"
theorem inflationInhibits : stretchResponse .inflation="inhibits_inspiration" := rfl
theorem deflationPromotes : stretchResponse .deflation="promotes_inspiration" := rfl
inductive DefensiveReflex where | cough | sneeze deriving DecidableEq, Repr
def reflexAfferent : DefensiveReflex → String × String
  | .cough => ("larynx_trachea_bronchi","vagus")
  | .sneeze => ("nasal_mucosa","trigeminal")
theorem coughAfferent : (reflexAfferent .cough).2="vagus" := rfl
theorem sneezeAfferent : (reflexAfferent .sneeze).2="trigeminal" := rfl
end Respiration
