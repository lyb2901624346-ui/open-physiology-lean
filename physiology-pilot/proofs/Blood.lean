import Std

namespace Blood

-- Exact arithmetic models; denominators and applicability are checked at the CLI.
def hematocritNumerator (packed : Nat) := 100 * packed
theorem hematocritBound (packed total : Nat) (h : packed ≤ total) :
    hematocritNumerator packed ≤ 100 * total := by unfold hematocritNumerator; omega
theorem hematocritZero : hematocritNumerator 0 = 0 := rfl
theorem hematocritFull (n : Nat) : hematocritNumerator n = 100 * n := rfl

inductive Band where | below | within | above deriving DecidableEq, Repr
def albuminBand (a g : Nat) : Band :=
  if 2*a < 3*g then .below else if 5*g < 2*a then .above else .within
theorem albuminWithin (a g : Nat) (h₁ : 3*g ≤ 2*a) (h₂ : 2*a ≤ 5*g) :
    albuminBand a g = .within := by
  unfold albuminBand
  split <;> (try split) <;> first | rfl | omega
theorem albuminBelow (a g : Nat) (h : 2*a < 3*g) :
    albuminBand a g = .below := by simp [albuminBand, h]
theorem albuminAbove (a g : Nat) (h : 5*g < 2*a) :
    albuminBand a g = .above := by
  unfold albuminBand
  split <;> (try split) <;> first | rfl | omega

inductive Relative where | lower | equal | higher deriving DecidableEq, Repr
def relative (inside outside : Nat) : Relative :=
  if outside < inside then .lower else if inside < outside then .higher else .equal
structure OsmoticComparison where
  total : Relative
  effective : Relative
  deriving Repr
def compareOsmosis (insideTotal outsideTotal insideEffective outsideEffective : Nat) : OsmoticComparison :=
  ⟨relative insideTotal outsideTotal, relative insideEffective outsideEffective⟩
theorem relativeEqual (n : Nat) : relative n n = .equal := by simp [relative]
theorem relativeLower (a b : Nat) (h : b < a) : relative a b = .lower := by simp [relative, h]
theorem relativeHigher (a b : Nat) (h : a < b) : relative a b = .higher := by
  unfold relative
  split <;> (try split) <;> first | rfl | omega
theorem isoosmoticHypotonicExample :
    compareOsmosis 300 300 300 0 = ⟨.equal,.lower⟩ := rfl
theorem osmoticEffectiveIndependent (a b c d x y : Nat) :
    (compareOsmosis a b c d).effective = (compareOsmosis x y c d).effective := rfl

def phBand (x : Nat) : Band := if x < 735 then .below else if 745 < x then .above else .within
theorem phWithin (x : Nat) (h₁ : 735 ≤ x) (h₂ : x ≤ 745) : phBand x = .within := by
  unfold phBand
  split <;> (try split) <;> first | rfl | omega
theorem phLowerBoundary : phBand 735 = .within := rfl
theorem phUpperBoundary : phBand 745 = .within := rfl

def differentialNumerator (total bp : Nat) := total * bp
theorem differentialBound (total bp : Nat) (h : bp ≤ 10000) :
    differentialNumerator total bp ≤ total * 10000 := Nat.mul_le_mul_left total h
theorem differentialZero (n : Nat) : differentialNumerator n 0 = 0 := by simp [differentialNumerator]
theorem differentialFull (n : Nat) : differentialNumerator n 10000 = n * 10000 := rfl

inductive Checklist where | missing | notMet | met deriving DecidableEq, Repr
def resources (protein iron folate b12 : Option Bool) : Checklist :=
  let xs := [protein, iron, folate, b12]
  if xs.contains (some false) then .notMet
  else if xs.contains none then .missing else .met
theorem resourcesComplete : resources (some true) (some true) (some true) (some true) = .met := rfl
theorem resourcesMissingIron : resources (some true) none (some true) (some true) = .missing := rfl
theorem resourcesNoIron (p f b : Option Bool) : resources p (some false) f b = .notMet := by
  simp [resources]

inductive PlateletEvent where | adhesion | aggregation deriving DecidableEq, Repr
def plateletBinding : PlateletEvent → String × String
  | .adhesion => ("GP_Ib_IX_V", "vWF")
  | .aggregation => ("GP_IIb_IIIa", "fibrinogen")
theorem adhesionBinding : plateletBinding .adhesion = ("GP_Ib_IX_V","vWF") := rfl
theorem aggregationBinding : plateletBinding .aggregation = ("GP_IIb_IIIa","fibrinogen") := rfl
theorem receptorDistinct : (plateletBinding .adhesion).1 ≠ (plateletBinding .aggregation).1 := by decide

def vitaminKDependent (factor : Nat) : Bool := [2,7,9,10].contains factor
theorem vitaminKSet (n : Nat) : vitaminKDependent n = true ↔ n = 2 ∨ n = 7 ∨ n = 9 ∨ n = 10 := by
  simp [vitaminKDependent]
theorem factorVNotK : vitaminKDependent 5 = false := rfl
theorem factorVIIK : vitaminKDependent 7 = true := rfl

inductive Complex where | intrinsicTenase | extrinsicTenase | prothrombinase deriving DecidableEq, Repr
structure ComplexSpec where
  components : List String
  substrate : String
  product : String
  deriving DecidableEq, Repr
def complexSpec : Complex → ComplexSpec
  | .intrinsicTenase => ⟨["IXa","VIIIa","Ca2+","phospholipid"],"X","Xa"⟩
  | .extrinsicTenase => ⟨["TF","VIIa","Ca2+"],"X","Xa"⟩
  | .prothrombinase => ⟨["Xa","Va","Ca2+","phospholipid"],"II","IIa"⟩
theorem tenaseSameTarget : (complexSpec .intrinsicTenase).substrate = (complexSpec .extrinsicTenase).substrate := rfl
theorem tenaseX : (complexSpec .intrinsicTenase).product = "Xa" := rfl
theorem prothrombinaseII : (complexSpec .prothrombinase).product = "IIa" := rfl
theorem complexesRequireCalcium (c : Complex) : (complexSpec c).components.contains "Ca2+" = true := by cases c <;> rfl

inductive FibrinolyticAgent where | tpa | upa | plasmin | pai1 | alpha2Antiplasmin | tafi deriving DecidableEq, Repr
def fibrinolyticRole : FibrinolyticAgent → String × String
  | .tpa => ("activator","plasminogen")
  | .upa => ("activator","plasminogen")
  | .plasmin => ("degrades","fibrin_and_fibrinogen")
  | .pai1 => ("inhibitor","tPA_and_uPA")
  | .alpha2Antiplasmin => ("inhibitor","plasmin")
  | .tafi => ("suppresses","fibrinolysis")
theorem tpaUpaSameRole : fibrinolyticRole .tpa = fibrinolyticRole .upa := rfl
theorem plasminDegrades : (fibrinolyticRole .plasmin).1 = "degrades" := rfl
theorem pai1Inhibits : (fibrinolyticRole .pai1).2 = "tPA_and_uPA" := rfl
theorem antiplasminTarget : (fibrinolyticRole .alpha2Antiplasmin).2 = "plasmin" := rfl

-- Ordinary ABO teaching model with H antigen present and expected adult antibodies.
inductive ABO where | a | b | ab | o deriving DecidableEq, Repr
structure ABOSpec where
  antigenA : Bool
  antigenB : Bool
  antiA : Bool
  antiB : Bool
  deriving DecidableEq, Repr
def aboSpec : ABO → ABOSpec
  | .a => ⟨true,false,false,true⟩
  | .b => ⟨false,true,true,false⟩
  | .ab => ⟨true,true,false,false⟩
  | .o => ⟨false,false,true,true⟩
theorem aboComplementA (g : ABO) : (aboSpec g).antiA = !(aboSpec g).antigenA := by cases g <;> rfl
theorem aboComplementB (g : ABO) : (aboSpec g).antiB = !(aboSpec g).antigenB := by cases g <;> rfl
theorem aboABNeitherAntibody : (aboSpec .ab).antiA = false ∧ (aboSpec .ab).antiB = false := by decide

inductive Allele where | a | b | o deriving DecidableEq, Repr
def genotype (x y : Allele) : ABO :=
  match x,y with
  | .a,.b | .b,.a => .ab
  | .a,_ | _,.a => .a
  | .b,_ | _,.b => .b
  | .o,.o => .o
theorem genotypeSymmetric (x y : Allele) : genotype x y = genotype y x := by cases x <;> cases y <;> rfl
theorem genotypeAO : genotype .a .o = .a := rfl
theorem genotypeBO : genotype .b .o = .b := rfl
theorem genotypeAB : genotype .a .b = .ab := rfl
theorem genotypeOO : genotype .o .o = .o := rfl

def fromForward (a b : Bool) : ABO :=
  match a,b with
  | true,true => .ab
  | true,false => .a
  | false,true => .b
  | false,false => .o
def typingPattern (fa fb ra rb oControl : Bool) : Option ABO :=
  let g := fromForward fa fb
  let s := aboSpec g
  if !oControl && ra == s.antiA && rb == s.antiB then some g else none
theorem forwardRoundtrip (g : ABO) : fromForward (aboSpec g).antigenA (aboSpec g).antigenB = g := by cases g <;> rfl
theorem typingRoundtrip (g : ABO) :
    typingPattern (aboSpec g).antigenA (aboSpec g).antigenB (aboSpec g).antiA (aboSpec g).antiB false = some g := by cases g <;> rfl
theorem positiveControlDiscrepancy (a b c d : Bool) : typingPattern a b c d true = none := rfl
theorem incompatibleReverseA (a b d : Bool) : typingPattern a b a d false = none := by
  cases a <;> cases b <;> cases d <;> rfl
theorem incompatibleReverseB (a b c : Bool) : typingPattern a b c b false = none := by
  cases a <;> cases b <;> cases c <;> rfl

-- Only antigen-antibody conflict in the specified direction. Not a transfusion decision.
def rbcAntigenConflict (donor recipient : ABO) : Bool :=
  let d := aboSpec donor
  let r := aboSpec recipient
  (d.antigenA && r.antiA) || (d.antigenB && r.antiB)
theorem noSelfConflict (g : ABO) : rbcAntigenConflict g g = false := by cases g <;> rfl
theorem noAorBAntigenOnO (r : ABO) : rbcAntigenConflict .o r = false := rfl
theorem noExpectedAntiAorAntiBInAB (d : ABO) : rbcAntigenConflict d .ab = false := by cases d <;> rfl
theorem groupAWithGroupBConflict : rbcAntigenConflict .a .b = true := rfl
theorem groupBWithGroupAConflict : rbcAntigenConflict .b .a = true := rfl
theorem ABWithOConflict : rbcAntigenConflict .ab .o = true := rfl

def rhD (dPresent : Bool) : String := if dPresent then "d_positive" else "d_negative"
theorem rhDPresent : rhD true = "d_positive" := rfl
theorem rhDAbsent : rhD false = "d_negative" := rfl

-- 70–80 mL/kg, with mass expressed in grams, denominator 1000.
def volumeInterval (massG : Nat) : Nat × Nat := (70*massG,80*massG)
theorem volumeOrdered (m : Nat) : (volumeInterval m).1 ≤ (volumeInterval m).2 := by unfold volumeInterval; omega
theorem volumePositive (m : Nat) (h : 0 < m) : 0 < (volumeInterval m).1 := by unfold volumeInterval; omega
theorem volume60kg : volumeInterval 60000 = (4200000,4800000) := rfl

end Blood
