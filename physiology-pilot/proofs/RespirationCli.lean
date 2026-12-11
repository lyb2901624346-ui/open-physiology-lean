import Respiration
import CellCli
namespace RespirationCli
open Respiration
open CellCli (parseIntInput parseBoolInput statusJson)
def q (s : String) := "\""++s++"\""
def fields (xs : List (String × String)) : String :=
  "{" ++ String.intercalate "," (xs.map fun (k,v) => q k ++ ":" ++ v) ++ "}"
def ok (xs : List (String × String)) := fields (("status",q "ok")::xs)
def fraction (n d : Nat) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def choose (s : String) (options : List (String × α)) : Except String (Option α) :=
  if s == "missing" then .ok none else match options.find? (fun p => p.1 == s) with
    | some p => .ok (some p.2)
    | none => .error "invalid enum value"
def locations : List (String × Location) := [("tissues",.tissues),("lungs",.lungs)]
def vqName : VQClass → String
  | .undefined => "undefined_zero_zero"
  | .noPerfusion => "no_perfusion_limit"
  | .noVentilation => "no_ventilation_limit"
  | .belowReference => "below_textbook_reference"
  | .atReference => "at_textbook_reference"
  | .aboveReference => "above_textbook_reference"
def runRespirationRule : List String → Except String String
 | ["respiration.ventilation.pressure_flow",confirmed,atm,alveolar] => do
   match ← parseBoolInput confirmed,← parseIntInput atm,← parseIntInput alveolar with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     return statusJson (match gradientDirection a b with | .inward => "into_lungs" | .outward => "out_of_lungs" | .balanced => "no_net_flow")
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.ventilation.muscle_phase",phase] => do
   match ← choose phase ([("quiet_inspiration",.quietInspiration),("quiet_expiration",.quietExpiration),("forced_inspiration",.forcedInspiration),("forced_expiration",.forcedExpiration)] : List (String × BreathPhase)) with
   | some p =>
     let (activity,muscles) := breathMechanics p
     return ok [("activity",q activity),("principal_mechanism",q muscles)]
   | none => return statusJson "missing_input"
 | ["respiration.ventilation.transpulmonary",alv,pleural] => do
   match ← parseIntInput alv, ← parseIntInput pleural with
   | some a,some b => return ok [("transpulmonary_mcmh2o",toString (transpulmonary a b))]
   | _,_ => return statusJson "missing_input"
 | ["respiration.mechanics.compliance",dv,dp] => do
   match ← parseIntInput dv, ← parseIntInput dp with
   | some v,some p =>
     if v<0 ∨ p≤0 then return statusJson "invalid_input"
     else return fraction (complianceNumerator v.toNat) p.toNat "mL_per_cmH2O"
   | _,_ => return statusJson "missing_input"
 | ["respiration.mechanics.specific_compliance",c,frc] => do
   match ← parseIntInput c, ← parseIntInput frc with
   | some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       let (n,d) := specificCompliance a.toNat b.toNat
       return fraction n d "per_cmH2O"
   | _,_ => return statusJson "missing_input"
 | ["respiration.mechanics.combined_compliance",lung,chest] => do
   match ← parseIntInput lung,← parseIntInput chest with
   | some a,some b =>
     if a≤0 ∨ b≤0 then return statusJson "invalid_input"
     else
       let (n,d) := combinedCompliance a.toNat b.toNat
       return fraction n d "mL_per_cmH2O"
   | _,_ => return statusJson "missing_input"
 | ["respiration.mechanics.laplace",confirmed,t,r] => do
   match ← parseBoolInput confirmed,← parseIntInput t,← parseIntInput r with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else return fraction (laplaceNumerator a.toNat) b.toNat "Pa"
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.mechanics.airway_resistance",dp,flow] => do
   match ← parseIntInput dp,← parseIntInput flow with
   | some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       let (n,d) := airwayResistance a.toNat b.toNat
       return fraction n d "cmH2O_s_per_L"
   | _,_ => return statusJson "missing_input"
 | ["respiration.volume.capacities",tv,irv,erv,rv] => do
   match ← parseIntInput tv,← parseIntInput irv,← parseIntInput erv,← parseIntInput rv with
   | some a,some b,some c,some d =>
     if a<0 ∨ b<0 ∨ c<0 ∨ d<0 then return statusJson "invalid_volume"
     else
       let r := lungCapacities a.toNat b.toNat c.toNat d.toNat
       return ok [("ic_ml",toString r.ic),("frc_ml",toString r.frc),("vc_ml",toString r.vc),("tlc_ml",toString r.tlc)]
   | _,_,_,_ => return statusJson "missing_input"
 | ["respiration.volume.fev_ratio",fev,fvc] => do
   match ← parseIntInput fev,← parseIntInput fvc with
   | some a,some b =>
     if a<0 ∨ b≤0 ∨ a>b then return statusJson "invalid_volume"
     else return fraction (percentNumerator a.toNat) b.toNat "percent"
   | _,_ => return statusJson "missing_input"
 | ["respiration.ventilation.minute_alveolar",confirmed,tv,f,dead] => do
   match ← parseBoolInput confirmed,← parseIntInput tv,← parseIntInput f,← parseIntInput dead with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c =>
     if a<0 ∨ b<0 ∨ c<0 then return statusJson "invalid_input"
     else if a<c then return statusJson "outside_model"
     else
       let r := minuteAlveolar a.toNat b.toNat c.toNat
       return ok [("minute_ml_per_min",toString r.minute),("alveolar_ml_per_min",toString r.alveolar),("dead_space_ml_per_min",toString r.dead)]
   | _,_,_,_ => return statusJson "missing_input"
 | ["respiration.ventilation.reserve",maximum,rest] => do
   match ← parseIntInput maximum,← parseIntInput rest with
   | some a,some b =>
     if a≤0 ∨ b<0 ∨ a<b then return statusJson "invalid_input"
     else return fraction (ventilationReserveNumerator a.toNat b.toNat) a.toNat "percent"
   | _,_ => return statusJson "missing_input"
 | ["respiration.exchange.partial_pressure",total,fractionBp] => do
   match ← parseIntInput total,← parseIntInput fractionBp with
   | some a,some b =>
     if a<0 ∨ b<0 ∨ b>10000 then return statusJson "invalid_input"
     else return fraction (partialPressureNumerator a.toNat b.toNat) 10000 "mmHg"
   | _,_ => return statusJson "missing_input"
 | ["respiration.exchange.diffusion_direction",confirmed,source,target] => do
   match ← parseBoolInput confirmed,← parseIntInput source,← parseIntInput target with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_pressure"
     else return statusJson (match diffusionGradient a b with | .inward => "source_to_target" | .outward => "target_to_source" | .balanced => "no_net_diffusion")
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.exchange.diffusion_ratio",confirmed,p1,a1,d1,p2,a2,d2] => do
   match ← parseBoolInput confirmed,← parseIntInput p1,← parseIntInput a1,← parseIntInput d1,← parseIntInput p2,← parseIntInput a2,← parseIntInput d2 with
   | some false,_,_,_,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c,some d,some e,some f =>
     if a≤0 ∨ b≤0 ∨ c≤0 ∨ d<0 ∨ e<0 ∨ f≤0 then return statusJson "invalid_input"
     else
       let (n,den) := diffusionRatio a.toNat b.toNat c.toNat d.toNat e.toNat f.toNat
       return fraction n den "ratio_after_to_before"
   | _,_,_,_,_,_,_ => return statusJson "missing_input"
 | ["respiration.exchange.diffusing_capacity",gas,alv,cap] => do
   match ← parseIntInput gas,← parseIntInput alv,← parseIntInput cap with
   | some g,some a,some b =>
     if g<0 ∨ a<0 ∨ b<0 ∨ a=b then return statusJson "invalid_input"
     else
       let (n,d) := lungDiffusingCapacity g.toNat a b
       return fraction n d "mL_per_min_per_mmHg"
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.exchange.vq",v,flow] => do
   match ← parseIntInput v,← parseIntInput flow with
   | some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       let cls := vqClass a.toNat b.toNat
       if b=0 then return fields [("status",q (vqName cls))]
       else return fields [("status",q (vqName cls)),("numerator",toString a),("denominator",toString b)]
   | _,_ => return statusJson "missing_input"
 | ["respiration.transport.hb_oxygen",confirmed,hb,sat] => do
   match ← parseBoolInput confirmed,← parseIntInput hb,← parseIntInput sat with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 ∨ b>10000 then return statusJson "invalid_input"
     else return ok [("capacity_ml_per_dl_numerator",toString (hbCapacityNumerator a.toNat)),("capacity_denominator","100000"),("bound_ml_per_dl_numerator",toString (hbBoundNumerator a.toNat b.toNat)),("bound_denominator","1000000000")]
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.transport.oxygen_saturation",bound,capacity] => do
   match ← parseIntInput bound,← parseIntInput capacity with
   | some a,some b =>
     if a<0 ∨ b≤0 ∨ a>b then return statusJson "invalid_input"
     else return fraction (percentNumerator a.toNat) b.toNat "percent"
   | _,_ => return statusJson "missing_input"
 | ["respiration.transport.curve_shift",confirmed,factor,change] => do
   let g ← parseBoolInput confirmed
   let f ← choose factor ([("ph",.ph),("pco2",.pco2),("temperature",.temperature),("dpg",.dpg)] : List (String × Factor))
   let c ← choose change ([("increase",.increase),("decrease",.decrease)] : List (String × Change))
   match g,f,c with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     match curveShift a b with
     | .left => return ok [("shift",q "left"),("p50",q "decrease"),("affinity",q "increase")]
     | .right => return ok [("shift",q "right"),("p50",q "increase"),("affinity",q "decrease")]
   | _,_,_ => return statusJson "missing_input"
 | ["respiration.transport.chloride_shift",loc] => do
   match ← choose loc locations with
   | some p =>
     let (h,c) := chlorideShift p
     return ok [("bicarbonate",q h),("chloride",q c)]
   | none => return statusJson "missing_input"
 | ["respiration.transport.haldane",loc] => do
   match ← choose loc locations with
   | some p => return ok [("effect",q (haldaneEffect p))]
   | none => return statusJson "missing_input"
 | ["respiration.regulation.chemoreceptor",stimulus] => do
   match ← choose stimulus ([("arterial_low_po2",.arterialLowPO2),("arterial_high_pco2",.arterialHighPCO2),("arterial_high_h",.arterialHighH),("central_high_h",.centralHighH)] : List (String × Stimulus)) with
   | some p =>
     let r := chemoreceptors p
     return ok [("peripheral",q r.peripheral),("central",q r.central)]
   | none => return statusJson "missing_input"
 | ["respiration.regulation.stretch_reflex",kind] => do
   match ← choose kind ([("inflation",.inflation),("deflation",.deflation)] : List (String × Stretch)) with
   | some p => return ok [("effect",q (stretchResponse p))]
   | none => return statusJson "missing_input"
 | ["respiration.regulation.protective_reflex",kind] => do
   match ← choose kind ([("cough",.cough),("sneeze",.sneeze)] : List (String × DefensiveReflex)) with
   | some p =>
     let (site,nerve) := reflexAfferent p
     return ok [("site",q site),("afferent",q nerve)]
   | none => return statusJson "missing_input"
 | _ => .error "unknown respiration rule or wrong argument count"
end RespirationCli
