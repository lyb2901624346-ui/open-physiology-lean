import Cell

namespace CellCli
open Cell

def parseIntInput (value : String) : Except String (Option Int) :=
  if value == "missing" then .ok none
  else match value.toInt? with
    | some n => .ok (some n)
    | none => .error "invalid integer"

def parseBoolInput : String → Except String (Option Bool)
  | "missing" => .ok none
  | "true" => .ok (some true)
  | "false" => .ok (some false)
  | _ => .error "invalid boolean"

def statusJson (status : String) : String := "{\"status\":\"" ++ status ++ "\"}"

def signName : Sign → String
  | .positive => "positive"
  | .negative => "negative"
  | .zero => "zero"

def diffusionName : Sign → String
  | .positive => "outward"
  | .negative => "inward"
  | .zero => "no_net_diffusion"

def currentDirection : Sign → String
  | .positive => "outward_current"
  | .negative => "inward_current"
  | .zero => "zero_current"

def approximateJson (mv : Float) (polarity : Sign) : Except String String :=
  if mv.isFinite then
    .ok ("{\"status\":\"ok\",\"approx_mv\":" ++ toString mv
      ++ ",\"exact_sign_model\":\"" ++ signName polarity
      ++ "\",\"temperature_c\":37,\"numerical_method\":\"floating_point_approximation\"}")
  else .error "nonfinite approximation"

def parsePhase : String → Except String (Option RefractoryPhase)
  | "missing" => .ok none
  | "absolute" => .ok (some .absolute)
  | "relative" => .ok (some .relative)
  | "resting" => .ok (some .resting)
  | _ => .error "invalid refractory phase"

def responseStatus : ExcitationPossibility → String
  | .blocked => "blocked"
  | .insufficient => "insufficient_stimulus"
  | .possible => "possible_in_model"
  | .missingInput => "missing_input"

def bandsJson (value : Bands) : String :=
  "{\"a_band_nm\":" ++ toString value.a ++ ",\"combined_i_band_nm\":"
  ++ toString value.i ++ ",\"h_band_nm\":" ++ toString value.h ++ "}"

def runCellRule : List String → Except String String
  | ["cell.transport.diffusion", confirmed, inside, outside] => do
    let eligible ← parseBoolInput confirmed
    let a ← parseIntInput inside
    let b ← parseIntInput outside
    match eligible, a, b with
    | some false, _, _ => return statusJson "outside_model"
    | some true, some x, some y =>
      if x < 0 ∨ y < 0 then return statusJson "invalid_concentration"
      else return statusJson (diffusionName (diffusionDirection x y))
    | _, _, _ => return statusJson "missing_input"
  | ["cell.transport.sodium_pump", cycles] => do
    match ← parseIntInput cycles with
    | none => return statusJson "missing_input"
    | some n =>
      if n < 0 then return statusJson "invalid_cycles"
      else
        let result := sodiumPump n.toNat
        return "{\"status\":\"ok\",\"sodium_out\":" ++ toString result.sodiumOut
          ++ ",\"potassium_in\":" ++ toString result.potassiumIn
          ++ ",\"atp_consumed\":" ++ toString result.atp ++ ",\"net_positive_charge_out_e\":" ++
            toString (result.sodiumOut - result.potassiumIn) ++ "}"
  | ["cell.signal.ac_camp", family] =>
    match family with
    | "missing" => .ok (statusJson "missing_input")
    | "gs" =>
      match acEffect .gs with
      | .stimulates => .ok (statusJson "stimulates_ac_increases_camp")
      | .inhibits => .ok (statusJson "inhibits_ac_decreases_camp")
    | "gi" =>
      match acEffect .gi with
      | .stimulates => .ok (statusJson "stimulates_ac_increases_camp")
      | .inhibits => .ok (statusJson "inhibits_ac_decreases_camp")
    | _ => .error "invalid AC family"
  | ["cell.electric.nernst", same, inside, outside, valence] => do
    let sameUnits ← parseBoolInput same
    let a ← parseIntInput inside
    let b ← parseIntInput outside
    let z ← parseIntInput valence
    match sameUnits, a, b, z with
    | some false, _, _, _ => return statusJson "incomparable"
    | some true, some x, some y, some charge =>
      if x ≤ 0 ∨ y ≤ 0 ∨ charge = 0 then return statusJson "invalid_input"
      else approximateJson (nernst37Approx x y charge) (nernstSign x y charge)
    | _, _, _, _ => return statusJson "missing_input"
  | ["cell.electric.goldman", same, ki, ko, nai, nao, pk, pna] => do
    let sameUnits ← parseBoolInput same
    let a ← parseIntInput ki
    let b ← parseIntInput ko
    let c ← parseIntInput nai
    let d ← parseIntInput nao
    let e ← parseIntInput pk
    let f ← parseIntInput pna
    match sameUnits, a, b, c, d, e, f with
    | some false, _, _, _, _, _, _ => return statusJson "incomparable"
    | some true, some kIn, some kOut, some naIn, some naOut, some pK, some pNa =>
      if kIn ≤ 0 ∨ kOut ≤ 0 ∨ naIn ≤ 0 ∨ naOut ≤ 0 ∨ pK < 0 ∨ pNa < 0 ∨ (pK = 0 ∧ pNa = 0) then
        return statusJson "invalid_input"
      else
        let sums := goldmanSums kOut kIn naOut naIn pK pNa
        approximateJson (goldman37Approx sums) (goldmanSign sums)
    | _, _, _, _, _, _, _ => return statusJson "missing_input"
  | ["cell.electric.channel_current", conductance, membrane, equilibrium] => do
    let g ← parseIntInput conductance
    let v ← parseIntInput membrane
    let e ← parseIntInput equilibrium
    match g, v, e with
    | some ns, some vm, some eq =>
      if ns < 0 then return statusJson "invalid_conductance"
      else
        let current := channelCurrent ns vm eq
        return "{\"status\":\"ok\",\"driving_force_mv\":" ++ toString (vm - eq)
          ++ ",\"current_pa\":" ++ toString current ++ ",\"direction\":\""
          ++ currentDirection (sign current) ++ "\"}"
    | _, _, _ => return statusJson "missing_input"
  | ["cell.electric.population_current", count, probability, single] => do
    let n ← parseIntInput count
    let p ← parseIntInput probability
    let i ← parseIntInput single
    match n, p, i with
    | some count, some bp, some current =>
      if count < 0 ∨ bp < 0 ∨ 10000 < bp then return statusJson "invalid_input"
      else
        return "{\"status\":\"ok\",\"current_pa_numerator\":"
          ++ toString (populationNumerator count bp current) ++ ",\"denominator\":10000}"
    | _, _, _ => return statusJson "missing_input"
  | ["cell.electric.capacitor_charge", capacitance, voltage] => do
    let c ← parseIntInput capacitance
    let v ← parseIntInput voltage
    match c, v with
    | some pf, some mv =>
      if pf < 0 then return statusJson "invalid_capacitance"
      else return "{\"status\":\"ok\",\"charge_fc\":" ++ toString (capacitorCharge pf mv) ++ "}"
    | _, _ => return statusJson "missing_input"
  | ["cell.electric.refractory", phase, adequate] => do
    let p ← parsePhase phase
    let a ← parseBoolInput adequate
    return statusJson (responseStatus (excitationPossibility p a))
  | ["cell.muscle.sarcomere", before, after, thick, thin] => do
    let b ← parseIntInput before
    let a ← parseIntInput after
    let t ← parseIntInput thick
    let f ← parseIntInput thin
    match b, a, t, f with
    | some initial, some final, some thickL, some thinL =>
      if thickL ≤ 0 ∨ thinL ≤ 0 ∨ final < thickL ∨ initial < final ∨
          initial > thickL + 2 * thinL ∨ thinL > final then
        return statusJson "outside_model"
      else
        return "{\"status\":\"ok\",\"before\":" ++ bandsJson (bands initial.toNat thickL.toNat thinL.toNat)
          ++ ",\"after\":" ++ bandsJson (bands final.toNat thickL.toNat thinL.toNat) ++ "}"
    | _, _, _, _ => return statusJson "missing_input"
  | ["cell.muscle.calcium_sensor", kind] =>
    let muscle : Option MuscleType :=
      match kind with
      | "skeletal" => some .skeletal
      | "cardiac" => some .cardiac
      | "smooth" => some .smooth
      | _ => none
    match muscle with
    | some m =>
      match calciumSensor m with
      | .troponinC => .ok (statusJson "troponin_c")
      | .calmodulinMLCK => .ok (statusJson "calmodulin_mlck")
    | none =>
      if kind == "missing" then .ok (statusJson "missing_input")
      else .error "invalid muscle type"
  | _ => .error "unknown cell rule or wrong argument count"

end CellCli
