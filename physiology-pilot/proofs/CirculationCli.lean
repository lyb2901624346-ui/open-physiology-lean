import Circulation
import CellCli
namespace CirculationCli
open Circulation
open CellCli (parseIntInput parseBoolInput statusJson)
def q (s : String) := "\"" ++ s ++ "\""
def fields (xs : List (String × String)) : String := "{" ++ String.intercalate "," (xs.map fun (k,v) => q k ++ ":" ++ v) ++ "}"
def ok (xs : List (String × String)) := fields (("status",q "ok")::xs)
def fraction (num denom : Int) (unit : String) := ok [("numerator",toString num),("denominator",toString denom),("unit",q unit)]
def tendencyName : Change → String | .increase => "increase" | .decrease => "decrease"
def choose (s : String) (options : List (String × α)) : Except String (Option α) :=
  if s == "missing" then .ok none else match options.find? (fun p => p.1 == s) with
    | some p => .ok (some p.2)
    | none => .error "invalid enum value"
def changes : List (String × Change) := [("increase",.increase),("decrease",.decrease)]
def stationName : Station → String
  | .sa => "sa_node" | .atria => "atria" | .av => "av_junction" | .his => "his_bundle"
  | .bundleBranches => "bundle_branches" | .purkinje => "purkinje" | .ventricles => "ventricular_muscle"
def phases : List (String × Phase) := [("isovolumic_contraction",.isoContraction),("rapid_ejection",.rapidEjection),("reduced_ejection",.reducedEjection),("isovolumic_relaxation",.isoRelaxation),("rapid_filling",.rapidFilling),("reduced_filling",.reducedFilling),("atrial_systole",.atrialSystole)]
def runCirculationRule : List String → Except String String
  | ["circulation.pump.cycle_duration",hr] => do
    match ← parseIntInput hr with
    | none => return statusJson "missing_input"
    | some n =>
      if n ≤ 0 then return statusJson "invalid_rate"
      else
        let (a,b) := cycleMs n.toNat
        return fraction a b "ms"
  | ["circulation.pump.phase",phase] => do
    match ← choose phase phases with
    | none => return statusJson "missing_input"
    | some p =>
      let s := ventricularPhase p
      return ok [("av_open",toString s.avOpen),("semilunar_open",toString s.semilunarOpen),("volume_trend",q s.volumeTrend),("flow",q s.flow)]
  | ["circulation.pump.stroke_metrics",edv,esv] => do
    match ← parseIntInput edv, ← parseIntInput esv with
    | some a,some b =>
      if a ≤ 0 ∨ b < 0 ∨ a < b then return statusJson "invalid_volume"
      else return ok [("stroke_volume_ml",toString (strokeVolume a.toNat b.toNat)),("ef_percent_numerator",toString (efNumerator a.toNat b.toNat)),("ef_percent_denominator",toString a)]
    | _,_ => return statusJson "missing_input"
  | ["circulation.pump.cardiac_output",sv,hr] => do
    match ← parseIntInput sv, ← parseIntInput hr with
    | some a,some b =>
      if a < 0 ∨ b < 0 then return statusJson "invalid_input"
      else return ok [("output_ml_per_min",toString (cardiacOutput a.toNat b.toNat))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.pump.cardiac_index",co,bsa] => do
    match ← parseIntInput co, ← parseIntInput bsa with
    | some a,some b =>
      if a < 0 ∨ b ≤ 0 then return statusJson "invalid_input"
      else
        let (x,y) := cardiacIndex a.toNat b.toNat
        return fraction x y "L_per_min_per_m2"
    | _,_ => return statusJson "missing_input"
  | ["circulation.pump.reserve",rest,maxOutput] => do
    match ← parseIntInput rest, ← parseIntInput maxOutput with
    | some a,some b =>
      if a < 0 ∨ b < a then return statusJson "invalid_input"
      else return ok [("reserve_ml_per_min",toString (cardiacReserve a.toNat b.toNat))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.pump.load_effect",confirmed,factor,change] => do
    let e ← parseBoolInput confirmed
    let f ← choose factor ([("preload",.preload),("afterload",.afterload),("contractility",.contractility)] : List (String × Load))
    let c ← choose change changes
    match e,f,c with
    | some false,_,_ => return statusJson "outside_model"
    | some true,some v,some ch => return ok [("stroke_volume_tendency",q (tendencyName (strokeTendency v ch)))]
    | _,_,_ => return statusJson "missing_input"
  | ["circulation.pump.work",confirmed,sv,pa,pv,hr] => do
    match ← parseBoolInput confirmed, ← parseIntInput sv, ← parseIntInput pa, ← parseIntInput pv, ← parseIntInput hr with
    | some false,_,_,_,_ => return statusJson "outside_model"
    | some true,some a,some b,some c,some d =>
      if a < 0 ∨ b < c ∨ d < 0 then return statusJson "invalid_input"
      else
        let n := pressureWorkMicroJNumerator a.toNat (b-c).toNat
        return ok [("stroke_pressure_work_uj_numerator",toString n),("minute_pressure_work_uj_numerator",toString (minuteWorkNumerator n d.toNat)),("denominator", "1000")]
    | _,_,_,_,_ => return statusJson "missing_input"
  | ["circulation.pump.heart_sound",sound] => do
    match ← choose sound ([("s1",.s1),("s2",.s2),("s3",.s3),("s4",.s4)] : List (String × Sound)) with
    | none => return statusJson "missing_input"
    | some v =>
      let (event,timing) := soundEvent v
      return ok [("event",q event),("timing",q timing)]
  | ["circulation.electric.phase_current",cell,phase] => do
    let c ← choose cell ([("ventricular",.ventricular),("sinoatrial",.sinoatrial),("purkinje",.purkinje)] : List (String × Myocyte))
    let p ← choose phase ([("0",.p0),("1",.p1),("2",.p2),("3",.p3),("4",.p4)] : List (String × APPhase))
    match c,p with
    | some x,some y => return ok [("dominant_mechanism",q (phaseCurrent x y))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.electric.phase4_ramp",confirmed,mdp,threshold,slope] => do
    match ← parseBoolInput confirmed, ← parseIntInput mdp, ← parseIntInput threshold, ← parseIntInput slope with
    | some false,_,_,_ => return statusJson "outside_model"
    | some true,some a,some b,some s =>
      if b ≤ a ∨ s ≤ 0 then return statusJson "invalid_input"
      else return fraction (rampTimeNumerator a b) s "ms"
    | _,_,_,_ => return statusJson "missing_input"
  | ["circulation.electric.conduction_path",confirmed] => do
    match ← parseBoolInput confirmed with
    | some true => return ok [("path","[" ++ String.intercalate "," (conductionPath.map fun s => q (stationName s)) ++ "]")]
    | some false => return statusJson "outside_model"
    | none => return statusJson "missing_input"
  | ["circulation.electric.refractory",phase] => do
    match ← choose phase ([("effective",.effective),("relative",.relative),("supernormal",.supernormal),("recovered",.recovered)] : List (String × Refractory)) with
    | none => return statusJson "missing_input"
    | some p => return ok [("excitation",q (thresholdTendency p))]
  | ["circulation.electric.ecg",wave] => do
    match ← choose wave ([("p",.p),("qrs",.qrs),("t",.t),("u",.u),("pr_interval",.prInterval),("pr_segment",.prSegment),("qt",.qt),("st",.st)] : List (String × ECG)) with
    | none => return statusJson "missing_input"
    | some component => return ok [("meaning",q (ecgMeaning component))]
  | ["circulation.vascular.function",kind] => do
    match ← choose kind ([("elastic",.elastic),("distribution",.distribution),("pre_resistance",.preResistance),("sphincter",.sphincter),("exchange",.exchange),("post_resistance",.postResistance),("capacitance",.capacitance),("shunt",.shunt)] : List (String × Vessel)) with
    | none => return statusJson "missing_input"
    | some p => return ok [("function",q (vesselFunction p))]
  | ["circulation.flow.velocity",flow,area] => do
    match ← parseIntInput flow, ← parseIntInput area with
    | some a,some b =>
      if a < 0 ∨ b ≤ 0 then return statusJson "invalid_input"
      else
        let (n,d) := averageVelocity a.toNat b.toNat
        return fraction n d "mm_per_s"
    | _,_ => return statusJson "missing_input"
  | ["circulation.flow.resistance",confirmed,up,down,resistance] => do
    match ← parseBoolInput confirmed, ← parseIntInput up, ← parseIntInput down, ← parseIntInput resistance with
    | some false,_,_,_ => return statusJson "outside_model"
    | some true,some a,some b,some r =>
      if r ≤ 0 then return statusJson "invalid_resistance"
      else return fraction (pressureGradient a b) r "L_per_min"
    | _,_,_,_ => return statusJson "missing_input"
  | ["circulation.flow.radius_ratio",confirmed,before,after] => do
    match ← parseBoolInput confirmed, ← parseIntInput before, ← parseIntInput after with
    | some false,_,_ => return statusJson "outside_model"
    | some true,some a,some b =>
      if a ≤ 0 ∨ b ≤ 0 then return statusJson "invalid_radius"
      else
        let (n,d) := radiusFlowRatio a.toNat b.toNat
        return fraction n d "ratio_after_to_before"
    | _,_,_ => return statusJson "missing_input"
  | ["circulation.flow.reynolds",confirmed,rho,speed,diam,viscosity] => do
    match ← parseBoolInput confirmed, ← parseIntInput rho, ← parseIntInput speed, ← parseIntInput diam, ← parseIntInput viscosity with
    | some false,_,_,_,_ => return statusJson "outside_model"
    | some true,some r,some s,some d,some v =>
      if r ≤ 0 ∨ s < 0 ∨ d ≤ 0 ∨ v ≤ 0 then return statusJson "invalid_input"
      else return fraction (reynoldsNumerator r.toNat s.toNat d.toNat) v "dimensionless"
    | _,_,_,_,_ => return statusJson "missing_input"
  | ["circulation.pressure.metrics",systolic,diastolic] => do
    match ← parseIntInput systolic, ← parseIntInput diastolic with
    | some s,some d =>
      if d < 0 ∨ s < d then return statusJson "invalid_input"
      else return ok [("pulse_pressure_mmhg",toString (pulsePressure s d)),("map_approx_mmhg_numerator",toString (mapNumerator s d)),("map_approx_denominator","3")]
    | _,_ => return statusJson "missing_input"
  | ["circulation.microcirculation.filtration",confirmed,pc,pi,pia,pit] => do
    match ← parseBoolInput confirmed, ← parseIntInput pc, ← parseIntInput pi, ← parseIntInput pia, ← parseIntInput pit with
    | some false,_,_,_,_ => return statusJson "outside_model"
    | some true,some a,some b,some c,some d =>
      if c < 0 ∨ d < 0 then return statusJson "invalid_input"
      else
        let efp := filtrationPressure a b c d
        return ok [("efp_mmhg",toString efp),("direction",q (if efp > 0 then "outward_filtration" else if efp < 0 then "inward_in_classical_model" else "balanced"))]
    | _,_,_,_,_ => return statusJson "missing_input"
  | ["circulation.regulation.baroreflex",confirmed,change] => do
    let c ← parseBoolInput confirmed
    let d ← choose change changes
    match c,d with
    | some false,_ => return statusJson "outside_model"
    | some true,some e =>
      let r := baroreflex e
      return ok [("afferent_firing",q (tendencyName r.firing)),("vagal",q (tendencyName r.vagal)),("sympathetic",q (tendencyName r.sympathetic)),("heart_rate",q (tendencyName r.heartRate)),("peripheral_resistance",q (tendencyName r.peripheralResistance)),("pressure_correction",q (tendencyName r.pressureCorrection))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.regulation.receptor",receptor] => do
    match ← choose receptor ([("cardiac_beta1",.cardiacBeta1),("cardiac_m",.cardiacM),("vascular_alpha1",.vascularAlpha1),("vascular_beta2",.vascularBeta2),("vascular_v1",.vascularV1),("renal_v2",.renalV2)] : List (String × Receptor)) with
    | none => return statusJson "missing_input"
    | some p => return ok [("effect",q (receptorEffect p))]
  | ["circulation.regulation.ras_step",enzyme] => do
    match ← choose enzyme ([("renin",.renin),("ace",.ace)] : List (String × RASEnzyme)) with
    | none => return statusJson "missing_input"
    | some p =>
      let (s,t) := rasStep p
      return ok [("substrate",q s),("product",q t)]
  | ["circulation.organ.local_hypoxia",confirmed,bed] => do
    let c ← parseBoolInput confirmed
    let b ← choose bed ([("systemic_local",.systemicLocal),("pulmonary_local",.pulmonaryLocal)] : List (String × Bed))
    match c,b with
    | some false,_ => return statusJson "outside_model"
    | some true,some p => return ok [("response",q (localHypoxia p))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.organ.cerebral_perfusion",map,icp] => do
    match ← parseIntInput map, ← parseIntInput icp with
    | some a,some b =>
      if a < 0 then return statusJson "invalid_input"
      else return ok [("perfusion_pressure_mmhg",toString (cerebralPerfusion a b))]
    | _,_ => return statusJson "missing_input"
  | ["circulation.organ.coronary_phase",side] => do
    match ← choose side ([("left",.left),("right",.right)] : List (String × Ventricle)) with
    | none => return statusJson "missing_input"
    | some p => return ok [("perfusion_pattern",q (coronaryPhase p))]
  | _ => .error "unknown circulation rule or wrong argument count"
end CirculationCli
