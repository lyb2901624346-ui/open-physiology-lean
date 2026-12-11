import Metabolism
import CellCli
import RespirationCli
namespace MetabolismCli
open Metabolism
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def fraction (n : Int) (d : Nat) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runMetabolismRule : List String → Except String String
 | ["metabolism.energy.atp_source",x] => do
   match ← choose x ([("substrate_level", .substrateLevel), ("oxidative", .oxidative), ("phosphocreatine", .phosphocreatine), ("atp_hydrolysis", .atpHydrolysis)] : List (String × ATPSource)) with
   | some v => return ok ((energyAtpSource v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.energy.fuel_pathway",x] => do
   match ← choose x ([("glucose_aerobic", .glucoseAerobic), ("glucose_anaerobic", .glucoseAnaerobic), ("fatty_acid", .fattyAcid), ("amino_acid", .aminoAcid)] : List (String × Fuel)) with
   | some v => return ok ((energyFuelPathway v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.calorimetry.substrate_profile",x] => do
   match ← choose x ([("carbohydrate", .carbohydrate), ("fat", .fat), ("protein", .protein)] : List (String × Substrate)) with
   | some v => return ok ((calorimetrySubstrateProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.calorimetry.measurement",x] => do
   match ← choose x ([("direct", .direct), ("indirect", .indirect), ("open_circuit", .openCircuit), ("closed_circuit", .closedCircuit), ("doubly_labeled_water", .doublyLabeledWater)] : List (String × Measurement)) with
   | some v => return ok ((calorimetryMeasurement v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.regulation.metabolic_factors",x] => do
   match ← choose x ([("muscle_activity", .muscleActivity), ("cold_below_thermoneutral", .coldBelowThermoneutral), ("heat_above_thermoneutral", .heatAboveThermoneutral), ("emotional_stress", .emotionalStress), ("postprandial", .postprandial)] : List (String × MetabolicFactor)) with
   | some v => return ok ((regulationMetabolicFactors v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.regulation.feeding_signals",x] => do
   match ← choose x ([("gastric_distension", .gastricDistension), ("cck", .cck), ("ghrelin", .ghrelin), ("leptin", .leptin), ("npy", .npy), ("orexin", .orexin), ("msh", .msh)] : List (String × FeedingSignal)) with
   | some v => return ok ((regulationFeedingSignals v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.temperature.site_reference",x] => do
   match ← choose x ([("rectal", .rectal), ("oral", .oral), ("axillary", .axillary)] : List (String × TemperatureSite)) with
   | some v => return ok ((temperatureSiteReference v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.organ_profile",x] => do
   match ← choose x ([("brain", .brain), ("viscera", .viscera), ("skeletal_muscle", .skeletalMuscle), ("other", .other)] : List (String × HeatOrgan)) with
   | some v => return ok ((heatOrganProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.thermogenesis",x] => do
   match ← choose x ([("shivering", .shivering), ("nonshivering", .nonshivering), ("brown_adipose", .brownAdipose)] : List (String × Thermogenesis)) with
   | some v => return ok ((heatThermogenesis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.transfer_modes",x] => do
   match ← choose x ([("radiation", .radiation), ("conduction", .conduction), ("convection", .convection), ("evaporation", .evaporation)] : List (String × TransferMode)) with
   | some v => return ok ((heatTransferModes v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.sweating",x] => do
   match ← choose x ([("thermal", .thermal), ("mental", .mental), ("gustatory", .gustatory), ("insensible", .insensible)] : List (String × Sweating)) with
   | some v => return ok ((heatSweating v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.sweat_duct",x] => do
   match ← choose x ([("primary", .primary), ("final", .final)] : List (String × SweatStage)) with
   | some v => return ok ((heatSweatDuct v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.heat.skin_flow",x] => do
   match ← choose x ([("warm", .warm), ("cold", .cold)] : List (String × ThermalEnvironment)) with
   | some v => return ok ((heatSkinFlow v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.control.central_sensor",x] => do
   match ← choose x ([("warm_sensitive", .warmSensitive), ("cold_sensitive", .coldSensitive)] : List (String × CentralThermosensor)) with
   | some v => return ok ((controlCentralSensor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.control.temperature_elevation",x] => do
   match ← choose x ([("pyrogenic_reset", .pyrogenicReset), ("heat_dissipation_failure", .heatDissipationFailure)] : List (String × ElevationMechanism)) with
   | some v => return ok ((controlTemperatureElevation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["metabolism.control.acclimatization",x] => do
   match ← choose x ([("heat", .heat), ("cold", .cold)] : List (String × Acclimatization)) with
   | some v => return ok ((controlAcclimatization v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"

 | ["metabolism.energy.glucose_atp",g,n,mode] => do
   match ← parseBoolInput g, ← parseIntInput n, ← choose mode ([("aerobic",.aerobic),("anaerobic",.anaerobic)] : List (String × OxygenMode)) with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some v,some m =>
     if v<0 then return statusJson "invalid_input"
     else
       let (lo,hi) := glucoseAtp v.toNat m
       return ok [("minimum_atp_mol",toString lo),("maximum_atp_mol",toString hi)]
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.calorimetry.glucose_oxidation",g,n] => do
   match ← parseBoolInput g, ← parseIntInput n with
   | some false,_ => return statusJson "outside_model"
   | some true,some v =>
     if v<0 then return statusJson "invalid_input"
     else
       let r := glucoseOxidation v.toNat
       return ok [("oxygen_consumed_mol",toString r.oxygen),("co2_produced_mol",toString r.carbonDioxide),("water_produced_mol",toString r.water)]
   | _,_ => return statusJson "missing_input"
 | ["metabolism.calorimetry.energy_conservation",g,h,w] => do
   match ← parseBoolInput g, ← parseIntInput h, ← parseIntInput w with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else return ok [("released_j",toString (releasedEnergy a.toNat b.toNat))]
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.calorimetry.rq",g,co2,o2] => do
   match ← parseBoolInput g, ← parseIntInput co2, ← parseIntInput o2 with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       let (n,d) := rqRatio a.toNat b.toNat
       return fraction (Int.ofNat n) d "dimensionless"
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.calorimetry.nprq_reference",r] => do
   match ← parseIntInput r with
   | some x =>
     if x<70 ∨ x>100 then return statusJson "outside_model"
     else match npOxygenValue x.toNat with
       | some v => return ok [("oxygen_heat_centi_kj_per_l",toString v)]
       | none => return statusJson "outside_model"
   | none => return statusJson "missing_input"
 | ["metabolism.calorimetry.oxygen_heat",g,o,r] => do
   match ← parseBoolInput g, ← parseIntInput o, ← parseIntInput r with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some vol,some rq =>
     if vol<0 then return statusJson "invalid_input"
     else if rq<70 ∨ rq>100 then return statusJson "outside_model"
     else match npOxygenValue rq.toNat with
       | some v => return fraction (Int.ofNat (oxygenHeatNumerator vol.toNat v)) 100 "J"
       | none => return statusJson "outside_model"
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.calorimetry.protein_nitrogen",g,n] => do
   match ← parseBoolInput g, ← parseIntInput n with
   | some false,_ => return statusJson "outside_model"
   | some true,some v =>
     if v<0 then return statusJson "invalid_input"
     else return fraction (Int.ofNat (proteinMassNumerator v.toNat)) 4 "mg"
   | _,_ => return statusJson "missing_input"
 | ["metabolism.basal.surface_area",g,h,m] => do
   match ← parseBoolInput g, ← parseIntInput h, ← parseIntInput m with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a≤0 ∨ b≤0 ∨ surfaceAreaUnits a b≤0 then return statusJson "invalid_input"
     else return ok [("area_1e4_m2",toString (surfaceAreaUnits a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.basal.normalized_rate",g,o,a] => do
   match ← parseBoolInput g, ← parseIntInput o, ← parseIntInput a with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some v,some ar =>
     if v<0 ∨ ar≤0 then return statusJson "invalid_input"
     else return fraction (Int.ofNat (basalRateNumerator v.toNat)) ar.toNat "kJ_per_m2_hour"
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.basal.relative_rate",g,m,r] => do
   match ← parseBoolInput g, ← parseIntInput m, ← parseIntInput r with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some v,some ref =>
     if v<0 ∨ ref≤0 then return statusJson "invalid_input"
     else return fraction (relativeNumerator v ref) ref.toNat "percent"
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.heat.dry_direction",g,s,o] => do
   match ← parseBoolInput g, ← parseIntInput s, ← parseIntInput o with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     return statusJson (match thermalDirection a b with | .outward => "outward" | .inward => "inward" | .zero => "zero_gradient")
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.heat.evaporation",g,n] => do
   match ← parseBoolInput g, ← parseIntInput n with
   | some false,_ => return statusJson "outside_model"
   | some true,some v =>
     if v<0 then return statusJson "invalid_input"
     else return ok [("heat_removed_j",toString (evaporationJoules v.toNat))]
   | _,_ => return statusJson "missing_input"
 | ["metabolism.heat.storage",g,p,l] => do
   match ← parseBoolInput g, ← parseIntInput p, ← parseIntInput l with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 then return statusJson "invalid_input"
     else
       let v := heatStorage a b
       return ok [("net_stored_j",toString v),("direction",q (if v>0 then "gain" else if v<0 then "loss" else "balance"))]
   | _,_,_ => return statusJson "missing_input"
 | ["metabolism.control.setpoint",g,t,s] => do
   match ← parseBoolInput g, ← parseIntInput t, ← parseIntInput s with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     return match setpointResponse a b with
       | .warm => ok [("heat_production",q "increase"),("heat_loss",q "decrease"),("response",q "heat_conservation_and_production")]
       | .cool => ok [("heat_production",q "decrease"),("heat_loss",q "increase"),("response",q "heat_dissipation")]
       | .balance => ok [("heat_production",q "balanced"),("heat_loss",q "balanced"),("response",q "no_error")]
   | _,_,_ => return statusJson "missing_input"
 | _ => .error "unknown metabolism rule or wrong argument count"
end MetabolismCli
