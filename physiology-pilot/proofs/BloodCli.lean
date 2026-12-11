import Blood
import CellCli

namespace BloodCli
open Blood
open CellCli (parseIntInput parseBoolInput statusJson)

def bandName : Band → String
  | .below => "below_reference"
  | .within => "within_reference"
  | .above => "above_reference"
def relName (r : Relative) (kind : String) : String :=
  match r with
  | .lower => "hypo" ++ kind
  | .equal => "iso" ++ kind
  | .higher => "hyper" ++ kind
def q (s : String) := "\"" ++ s ++ "\""
def jsonArray (xs : List String) := "[" ++ String.intercalate "," (xs.map q) ++ "]"
def pairJson (n d : Nat) : String :=
  "{\"status\":\"ok\",\"numerator\":" ++ toString n ++ ",\"denominator\":" ++ toString d ++ "}"
def aboName : ABO → String
  | .a => "A"
  | .b => "B"
  | .ab => "AB"
  | .o => "O"
def parseABO : String → Except String (Option ABO)
  | "A" => .ok (some .a)
  | "B" => .ok (some .b)
  | "AB" => .ok (some .ab)
  | "O" => .ok (some .o)
  | "missing" => .ok none
  | _ => .error "invalid ABO type"
def parseAllele : String → Except String (Option Allele)
  | "A" => .ok (some .a)
  | "B" => .ok (some .b)
  | "O" => .ok (some .o)
  | "missing" => .ok none
  | _ => .error "invalid allele"

def runBloodRule : List String → Except String String
  | ["blood.composition.hematocrit", packed, total] => do
    match ← parseIntInput packed, ← parseIntInput total with
    | some p, some t =>
      if p < 0 ∨ t ≤ 0 ∨ t < p then return statusJson "invalid_volume"
      else return pairJson (hematocritNumerator p.toNat) t.toNat
    | _, _ => return statusJson "missing_input"
  | ["blood.plasma.albumin_ratio", albumin, globulin] => do
    match ← parseIntInput albumin, ← parseIntInput globulin with
    | some a, some g =>
      if a < 0 ∨ g ≤ 0 then return statusJson "invalid_input"
      else return "{\"status\":" ++ q (bandName (albuminBand a.toNat g.toNat)) ++
        ",\"numerator\":" ++ toString a ++ ",\"denominator\":" ++ toString g ++ "}"
    | _, _ => return statusJson "missing_input"
  | ["blood.osmosis.classify", confirmed, it, ot, ie, oe] => do
    match ← parseBoolInput confirmed, ← parseIntInput it, ← parseIntInput ot, ← parseIntInput ie, ← parseIntInput oe with
    | some false, _, _, _, _ => return statusJson "outside_model"
    | some true, some a, some b, some c, some d =>
      if a < 0 ∨ b < 0 ∨ c < 0 ∨ d < 0 ∨ a < c ∨ b < d then return statusJson "invalid_concentration"
      else
        let s := compareOsmosis a.toNat b.toNat c.toNat d.toNat
        let movement := match s.effective with
          | .lower => "into_cell"
          | .equal => "no_net_osmotic_change"
          | .higher => "out_of_cell"
        return "{\"status\":\"ok\",\"osmolarity_relation\":" ++ q (relName s.total "osmotic") ++
          ",\"tonicity_relation\":" ++ q (relName s.effective "tonic") ++ ",\"cell_water_tendency\":" ++ q movement ++ "}"
    | _, _, _, _, _ => return statusJson "missing_input"
  | ["blood.plasma.ph_range", x] => do
    match ← parseIntInput x with
    | some n =>
      if n < 0 ∨ 1400 < n then return statusJson "invalid_input"
      else return statusJson (bandName (phBand n.toNat))
    | none => return statusJson "missing_input"
  | ["blood.cells.differential_count", total, bp] => do
    match ← parseIntInput total, ← parseIntInput bp with
    | some n, some p =>
      if n < 0 ∨ p < 0 ∨ 10000 < p then return statusJson "invalid_input"
      else return pairJson (differentialNumerator n.toNat p.toNat) 10000
    | _, _ => return statusJson "missing_input"
  | ["blood.rbc.production_resources", p, i, f, b] => do
    let result := resources (← parseBoolInput p) (← parseBoolInput i) (← parseBoolInput f) (← parseBoolInput b)
    return statusJson (match result with | .met => "listed_resources_met" | .missing => "missing_input" | .notMet => "listed_resources_not_met")
  | ["blood.platelet.binding", event] => do
    let e : Option PlateletEvent := match event with
      | "adhesion" => some .adhesion
      | "aggregation" => some .aggregation
      | _ => none
    match e with
    | some v =>
      let (receptor, bridge) := plateletBinding v
      return "{\"status\":\"ok\",\"receptor\":" ++ q receptor ++ ",\"bridge\":" ++ q bridge ++ "}"
    | none => if event == "missing" then return statusJson "missing_input" else .error "invalid platelet event"
  | ["blood.coagulation.vitamin_k", factor] => do
    match ← parseIntInput factor with
    | some n =>
      if n < 1 ∨ 13 < n ∨ n = 6 then return statusJson "invalid_factor"
      else return "{\"status\":\"ok\",\"vitamin_k_dependent\":" ++ toString (vitaminKDependent n.toNat) ++ "}"
    | none => return statusJson "missing_input"
  | ["blood.coagulation.complex", name] => do
    let c : Option Complex := match name with
      | "intrinsic_tenase" => some .intrinsicTenase
      | "extrinsic_tenase" => some .extrinsicTenase
      | "prothrombinase" => some .prothrombinase
      | _ => none
    match c with
    | some v =>
      let s := complexSpec v
      return "{\"status\":\"ok\",\"components\":" ++ jsonArray s.components ++ ",\"substrate\":" ++ q s.substrate ++ ",\"product\":" ++ q s.product ++ "}"
    | none => if name == "missing" then return statusJson "missing_input" else .error "invalid complex"
  | ["blood.fibrinolysis.role", name] => do
    let a : Option FibrinolyticAgent := match name with
      | "tpa" => some .tpa
      | "upa" => some .upa
      | "plasmin" => some .plasmin
      | "pai1" => some .pai1
      | "alpha2_antiplasmin" => some .alpha2Antiplasmin
      | "tafi" => some .tafi
      | _ => none
    match a with
    | some v =>
      let (role, target) := fibrinolyticRole v
      return "{\"status\":\"ok\",\"role\":" ++ q role ++ ",\"target\":" ++ q target ++ "}"
    | none => if name == "missing" then return statusJson "missing_input" else .error "invalid fibrinolytic agent"
  | ["blood.abo.antigens", confirmed, group] => do
    match ← parseBoolInput confirmed, ← parseABO group with
    | some false, _ => return statusJson "outside_model"
    | some true, some g =>
      let s := aboSpec g
      return "{\"status\":\"ok\",\"antigen_a\":" ++ toString s.antigenA ++ ",\"antigen_b\":" ++ toString s.antigenB ++
        ",\"expected_anti_a\":" ++ toString s.antiA ++ ",\"expected_anti_b\":" ++ toString s.antiB ++ "}"
    | _, _ => return statusJson "missing_input"
  | ["blood.abo.genotype", confirmed, first, second] => do
    match ← parseBoolInput confirmed, ← parseAllele first, ← parseAllele second with
    | some false, _, _ => return statusJson "outside_model"
    | some true, some firstAllele, some secondAllele => return "{\"status\":\"ok\",\"phenotype\":" ++ q (aboName (genotype firstAllele secondAllele)) ++ "}"
    | _, _, _ => return statusJson "missing_input"
  | ["blood.abo.typing", confirmed, fa, fb, ra, rb, oc] => do
    match ← parseBoolInput confirmed, ← parseBoolInput fa, ← parseBoolInput fb, ← parseBoolInput ra, ← parseBoolInput rb, ← parseBoolInput oc with
    | some false, _, _, _, _, _ => return statusJson "outside_model"
    | some true, some a, some b, some c, some d, some e =>
      match typingPattern a b c d e with
      | some g => return "{\"status\":\"consistent_pattern\",\"educational_pattern\":" ++ q (aboName g) ++ "}"
      | none => return statusJson "discrepant_pattern"
    | _, _, _, _, _, _ => return statusJson "missing_input"
  | ["blood.abo.rbc_antigen_conflict", confirmed, donor, recipient] => do
    match ← parseBoolInput confirmed, ← parseABO donor, ← parseABO recipient with
    | some false, _, _ => return statusJson "outside_model"
    | some true, some d, some r =>
      return statusJson (if rbcAntigenConflict d r then "abo_antigen_conflict" else "no_abo_antigen_conflict_in_model")
    | _, _, _ => return statusJson "missing_input"
  | ["blood.rh.d_antigen", present] => do
    match ← parseBoolInput present with
    | some d => return statusJson (rhD d)
    | none => return statusJson "missing_input"
  | ["blood.volume.estimate", mass] => do
    match ← parseIntInput mass with
    | some m =>
      if m ≤ 0 then return statusJson "invalid_mass"
      else
        let (lo, hi) := volumeInterval m.toNat
        return "{\"status\":\"ok\",\"lower_ml_numerator\":" ++ toString lo ++ ",\"upper_ml_numerator\":" ++ toString hi ++ ",\"denominator\":1000}"
    | none => return statusJson "missing_input"
  | _ => .error "unknown blood rule or wrong argument count"

end BloodCli
