import Std
namespace Metabolism

-- Bounded physiology teaching models; proofs are properties of encodings, not empirical evidence.

inductive ATPSource where | substrateLevel | oxidative | phosphocreatine | atpHydrolysis deriving DecidableEq, Repr
def energyAtpSource : ATPSource → List (String × String)
  | .substrateLevel => [("mechanism", "direct_phosphate_transfer"), ("result", "ATP_generation")]
  | .oxidative => [("mechanism", "respiratory_chain_proton_gradient"), ("result", "ATP_generation")]
  | .phosphocreatine => [("mechanism", "creatine_kinase_phosphate_transfer_to_ADP"), ("result", "rapid_ATP_buffer")]
  | .atpHydrolysis => [("mechanism", "ATP_to_ADP_and_phosphate"), ("result", "energy_delivery")]
theorem energyAtpSourceSubstrateLevel : energyAtpSource .substrateLevel = [("mechanism", "direct_phosphate_transfer"), ("result", "ATP_generation")] := rfl
theorem energyAtpSourceOxidative : energyAtpSource .oxidative = [("mechanism", "respiratory_chain_proton_gradient"), ("result", "ATP_generation")] := rfl
theorem energyAtpSourcePhosphocreatine : energyAtpSource .phosphocreatine = [("mechanism", "creatine_kinase_phosphate_transfer_to_ADP"), ("result", "rapid_ATP_buffer")] := rfl
theorem energyAtpSourceAtpHydrolysis : energyAtpSource .atpHydrolysis = [("mechanism", "ATP_to_ADP_and_phosphate"), ("result", "energy_delivery")] := rfl

inductive Fuel where | glucoseAerobic | glucoseAnaerobic | fattyAcid | aminoAcid deriving DecidableEq, Repr
def energyFuelPathway : Fuel → List (String × String)
  | .glucoseAerobic => [("principal_pathway", "aerobic_oxidation"), ("intermediate_or_product", "CO2_water")]
  | .glucoseAnaerobic => [("principal_pathway", "glycolysis"), ("intermediate_or_product", "lactate")]
  | .fattyAcid => [("principal_pathway", "beta_oxidation"), ("intermediate_or_product", "acetyl_CoA")]
  | .aminoAcid => [("principal_pathway", "deamination_and_carbon_skeleton_metabolism"), ("intermediate_or_product", "keto_acids")]
theorem energyFuelPathwayGlucoseAerobic : energyFuelPathway .glucoseAerobic = [("principal_pathway", "aerobic_oxidation"), ("intermediate_or_product", "CO2_water")] := rfl
theorem energyFuelPathwayGlucoseAnaerobic : energyFuelPathway .glucoseAnaerobic = [("principal_pathway", "glycolysis"), ("intermediate_or_product", "lactate")] := rfl
theorem energyFuelPathwayFattyAcid : energyFuelPathway .fattyAcid = [("principal_pathway", "beta_oxidation"), ("intermediate_or_product", "acetyl_CoA")] := rfl
theorem energyFuelPathwayAminoAcid : energyFuelPathway .aminoAcid = [("principal_pathway", "deamination_and_carbon_skeleton_metabolism"), ("intermediate_or_product", "keto_acids")] := rfl

inductive Substrate where | carbohydrate | fat | protein deriving DecidableEq, Repr
def calorimetrySubstrateProfile : Substrate → List (String × String)
  | .carbohydrate => [("physical_heat_kj_per_g", "17.2"), ("biological_heat_kj_per_g", "17.2"), ("oxygen_l_per_g", "0.83"), ("co2_l_per_g", "0.83"), ("rq", "1.00"), ("oxygen_heat_kj_per_l", "21.1")]
  | .fat => [("physical_heat_kj_per_g", "39.8"), ("biological_heat_kj_per_g", "39.8"), ("oxygen_l_per_g", "2.03"), ("co2_l_per_g", "1.43"), ("rq", "0.70"), ("oxygen_heat_kj_per_l", "19.6")]
  | .protein => [("physical_heat_kj_per_g", "23.4"), ("biological_heat_kj_per_g", "18.0"), ("oxygen_l_per_g", "0.95"), ("co2_l_per_g", "0.76"), ("rq", "0.80"), ("oxygen_heat_kj_per_l", "18.9")]
theorem calorimetrySubstrateProfileCarbohydrate : calorimetrySubstrateProfile .carbohydrate = [("physical_heat_kj_per_g", "17.2"), ("biological_heat_kj_per_g", "17.2"), ("oxygen_l_per_g", "0.83"), ("co2_l_per_g", "0.83"), ("rq", "1.00"), ("oxygen_heat_kj_per_l", "21.1")] := rfl
theorem calorimetrySubstrateProfileFat : calorimetrySubstrateProfile .fat = [("physical_heat_kj_per_g", "39.8"), ("biological_heat_kj_per_g", "39.8"), ("oxygen_l_per_g", "2.03"), ("co2_l_per_g", "1.43"), ("rq", "0.70"), ("oxygen_heat_kj_per_l", "19.6")] := rfl
theorem calorimetrySubstrateProfileProtein : calorimetrySubstrateProfile .protein = [("physical_heat_kj_per_g", "23.4"), ("biological_heat_kj_per_g", "18.0"), ("oxygen_l_per_g", "0.95"), ("co2_l_per_g", "0.76"), ("rq", "0.80"), ("oxygen_heat_kj_per_l", "18.9")] := rfl

inductive Measurement where | direct | indirect | openCircuit | closedCircuit | doublyLabeledWater deriving DecidableEq, Repr
def calorimetryMeasurement : Measurement → List (String × String)
  | .direct => [("observable", "released_heat"), ("principle", "insulated_calorimeter_at_steady_state")]
  | .indirect => [("observable", "net_O2_consumption_and_CO2_production"), ("principle", "oxidation_stoichiometry")]
  | .openCircuit => [("observable", "inspired_expired_gas_exchange"), ("principle", "flow_and_gas_composition")]
  | .closedCircuit => [("observable", "gas_volume_fall_and_CO2_capture"), ("principle", "oxygen_consumption")]
  | .doublyLabeledWater => [("observable", "differential_stable_isotope_elimination"), ("principle", "CO2_production_estimate")]
theorem calorimetryMeasurementDirect : calorimetryMeasurement .direct = [("observable", "released_heat"), ("principle", "insulated_calorimeter_at_steady_state")] := rfl
theorem calorimetryMeasurementIndirect : calorimetryMeasurement .indirect = [("observable", "net_O2_consumption_and_CO2_production"), ("principle", "oxidation_stoichiometry")] := rfl
theorem calorimetryMeasurementOpenCircuit : calorimetryMeasurement .openCircuit = [("observable", "inspired_expired_gas_exchange"), ("principle", "flow_and_gas_composition")] := rfl
theorem calorimetryMeasurementClosedCircuit : calorimetryMeasurement .closedCircuit = [("observable", "gas_volume_fall_and_CO2_capture"), ("principle", "oxygen_consumption")] := rfl
theorem calorimetryMeasurementDoublyLabeledWater : calorimetryMeasurement .doublyLabeledWater = [("observable", "differential_stable_isotope_elimination"), ("principle", "CO2_production_estimate")] := rfl

inductive MetabolicFactor where | muscleActivity | coldBelowThermoneutral | heatAboveThermoneutral | emotionalStress | postprandial deriving DecidableEq, Repr
def regulationMetabolicFactors : MetabolicFactor → List (String × String)
  | .muscleActivity => [("direction", "increase"), ("principal_mechanism", "ATP_turnover")]
  | .coldBelowThermoneutral => [("direction", "increase"), ("principal_mechanism", "muscle_tone_shivering_metabolic_heat")]
  | .heatAboveThermoneutral => [("direction", "increase_possible"), ("principal_mechanism", "heat_dissipation_and_metabolic_activity")]
  | .emotionalStress => [("direction", "increase"), ("principal_mechanism", "sympathetic_activation_muscle_tone")]
  | .postprandial => [("direction", "increase"), ("principal_mechanism", "digestion_absorption_processing")]
theorem regulationMetabolicFactorsMuscleActivity : regulationMetabolicFactors .muscleActivity = [("direction", "increase"), ("principal_mechanism", "ATP_turnover")] := rfl
theorem regulationMetabolicFactorsColdBelowThermoneutral : regulationMetabolicFactors .coldBelowThermoneutral = [("direction", "increase"), ("principal_mechanism", "muscle_tone_shivering_metabolic_heat")] := rfl
theorem regulationMetabolicFactorsHeatAboveThermoneutral : regulationMetabolicFactors .heatAboveThermoneutral = [("direction", "increase_possible"), ("principal_mechanism", "heat_dissipation_and_metabolic_activity")] := rfl
theorem regulationMetabolicFactorsEmotionalStress : regulationMetabolicFactors .emotionalStress = [("direction", "increase"), ("principal_mechanism", "sympathetic_activation_muscle_tone")] := rfl
theorem regulationMetabolicFactorsPostprandial : regulationMetabolicFactors .postprandial = [("direction", "increase"), ("principal_mechanism", "digestion_absorption_processing")] := rfl

inductive FeedingSignal where | gastricDistension | cck | ghrelin | leptin | npy | orexin | msh deriving DecidableEq, Repr
def regulationFeedingSignals : FeedingSignal → List (String × String)
  | .gastricDistension => [("source", "stomach_duodenum_vagal_afferents"), ("physiological_direction", "satiety"), ("time_scale", "meal_related")]
  | .cck => [("source", "upper_small_intestine"), ("physiological_direction", "satiety"), ("time_scale", "meal_related")]
  | .ghrelin => [("source", "stomach"), ("physiological_direction", "feeding_signal"), ("time_scale", "meal_related")]
  | .leptin => [("source", "white_adipose"), ("physiological_direction", "long_term_energy_store_feedback"), ("time_scale", "long_term")]
  | .npy => [("source", "hypothalamus"), ("physiological_direction", "feeding_signal"), ("time_scale", "neural")]
  | .orexin => [("source", "hypothalamus"), ("physiological_direction", "feeding_signal"), ("time_scale", "neural")]
  | .msh => [("source", "hypothalamus"), ("physiological_direction", "satiety_signal"), ("time_scale", "neural")]
theorem regulationFeedingSignalsGastricDistension : regulationFeedingSignals .gastricDistension = [("source", "stomach_duodenum_vagal_afferents"), ("physiological_direction", "satiety"), ("time_scale", "meal_related")] := rfl
theorem regulationFeedingSignalsCck : regulationFeedingSignals .cck = [("source", "upper_small_intestine"), ("physiological_direction", "satiety"), ("time_scale", "meal_related")] := rfl
theorem regulationFeedingSignalsGhrelin : regulationFeedingSignals .ghrelin = [("source", "stomach"), ("physiological_direction", "feeding_signal"), ("time_scale", "meal_related")] := rfl
theorem regulationFeedingSignalsLeptin : regulationFeedingSignals .leptin = [("source", "white_adipose"), ("physiological_direction", "long_term_energy_store_feedback"), ("time_scale", "long_term")] := rfl
theorem regulationFeedingSignalsNpy : regulationFeedingSignals .npy = [("source", "hypothalamus"), ("physiological_direction", "feeding_signal"), ("time_scale", "neural")] := rfl
theorem regulationFeedingSignalsOrexin : regulationFeedingSignals .orexin = [("source", "hypothalamus"), ("physiological_direction", "feeding_signal"), ("time_scale", "neural")] := rfl
theorem regulationFeedingSignalsMsh : regulationFeedingSignals .msh = [("source", "hypothalamus"), ("physiological_direction", "satiety_signal"), ("time_scale", "neural")] := rfl

inductive TemperatureSite where | rectal | oral | axillary deriving DecidableEq, Repr
def temperatureSiteReference : TemperatureSite → List (String × String)
  | .rectal => [("lower_degc", "36.5"), ("upper_degc", "37.7")]
  | .oral => [("lower_degc", "36.3"), ("upper_degc", "37.2")]
  | .axillary => [("lower_degc", "36.0"), ("upper_degc", "37.0")]
theorem temperatureSiteReferenceRectal : temperatureSiteReference .rectal = [("lower_degc", "36.5"), ("upper_degc", "37.7")] := rfl
theorem temperatureSiteReferenceOral : temperatureSiteReference .oral = [("lower_degc", "36.3"), ("upper_degc", "37.2")] := rfl
theorem temperatureSiteReferenceAxillary : temperatureSiteReference .axillary = [("lower_degc", "36.0"), ("upper_degc", "37.0")] := rfl

inductive HeatOrgan where | brain | viscera | skeletalMuscle | other deriving DecidableEq, Repr
def heatOrganProfile : HeatOrgan → List (String × String)
  | .brain => [("body_mass_percent", "2.5"), ("rest_heat_percent", "16"), ("active_heat_percent", "3")]
  | .viscera => [("body_mass_percent", "34"), ("rest_heat_percent", "56"), ("active_heat_percent", "22")]
  | .skeletalMuscle => [("body_mass_percent", "40"), ("rest_heat_percent", "18"), ("active_heat_percent", "73")]
  | .other => [("body_mass_percent", "23.5"), ("rest_heat_percent", "10"), ("active_heat_percent", "2")]
theorem heatOrganProfileBrain : heatOrganProfile .brain = [("body_mass_percent", "2.5"), ("rest_heat_percent", "16"), ("active_heat_percent", "3")] := rfl
theorem heatOrganProfileViscera : heatOrganProfile .viscera = [("body_mass_percent", "34"), ("rest_heat_percent", "56"), ("active_heat_percent", "22")] := rfl
theorem heatOrganProfileSkeletalMuscle : heatOrganProfile .skeletalMuscle = [("body_mass_percent", "40"), ("rest_heat_percent", "18"), ("active_heat_percent", "73")] := rfl
theorem heatOrganProfileOther : heatOrganProfile .other = [("body_mass_percent", "23.5"), ("rest_heat_percent", "10"), ("active_heat_percent", "2")] := rfl

inductive Thermogenesis where | shivering | nonshivering | brownAdipose deriving DecidableEq, Repr
def heatThermogenesis : Thermogenesis → List (String × String)
  | .shivering => [("principal_effector", "skeletal_muscle"), ("mechanism", "involuntary_contractions_heat")]
  | .nonshivering => [("principal_effector", "brown_adipose_and_other_metabolic_tissues"), ("mechanism", "metabolic_heat")]
  | .brownAdipose => [("principal_effector", "mitochondrial_UCP"), ("mechanism", "proton_gradient_dissipation_as_heat")]
theorem heatThermogenesisShivering : heatThermogenesis .shivering = [("principal_effector", "skeletal_muscle"), ("mechanism", "involuntary_contractions_heat")] := rfl
theorem heatThermogenesisNonshivering : heatThermogenesis .nonshivering = [("principal_effector", "brown_adipose_and_other_metabolic_tissues"), ("mechanism", "metabolic_heat")] := rfl
theorem heatThermogenesisBrownAdipose : heatThermogenesis .brownAdipose = [("principal_effector", "mitochondrial_UCP"), ("mechanism", "proton_gradient_dissipation_as_heat")] := rfl

inductive TransferMode where | radiation | conduction | convection | evaporation deriving DecidableEq, Repr
def heatTransferModes : TransferMode → List (String × String)
  | .radiation => [("mechanism", "thermal_radiation"), ("key_factor", "radiant_temperature_difference")]
  | .conduction => [("mechanism", "direct_contact"), ("key_factor", "contact_temperature_difference")]
  | .convection => [("mechanism", "moving_fluid"), ("key_factor", "fluid_temperature_difference_and_flow")]
  | .evaporation => [("mechanism", "water_vaporization"), ("key_factor", "actual_water_evaporated")]
theorem heatTransferModesRadiation : heatTransferModes .radiation = [("mechanism", "thermal_radiation"), ("key_factor", "radiant_temperature_difference")] := rfl
theorem heatTransferModesConduction : heatTransferModes .conduction = [("mechanism", "direct_contact"), ("key_factor", "contact_temperature_difference")] := rfl
theorem heatTransferModesConvection : heatTransferModes .convection = [("mechanism", "moving_fluid"), ("key_factor", "fluid_temperature_difference_and_flow")] := rfl
theorem heatTransferModesEvaporation : heatTransferModes .evaporation = [("mechanism", "water_vaporization"), ("key_factor", "actual_water_evaporated")] := rfl

inductive Sweating where | thermal | mental | gustatory | insensible deriving DecidableEq, Repr
def heatSweating : Sweating → List (String × String)
  | .thermal => [("trigger", "warm_stimulus"), ("principal_distribution", "widespread_eccrine")]
  | .mental => [("trigger", "emotional_stimulus"), ("principal_distribution", "palms_soles_forehead")]
  | .gustatory => [("trigger", "oral_sensory_stimulus"), ("principal_distribution", "head_face_neck")]
  | .insensible => [("trigger", "passive_water_vaporization"), ("principal_distribution", "skin_and_respiratory_mucosa")]
theorem heatSweatingThermal : heatSweating .thermal = [("trigger", "warm_stimulus"), ("principal_distribution", "widespread_eccrine")] := rfl
theorem heatSweatingMental : heatSweating .mental = [("trigger", "emotional_stimulus"), ("principal_distribution", "palms_soles_forehead")] := rfl
theorem heatSweatingGustatory : heatSweating .gustatory = [("trigger", "oral_sensory_stimulus"), ("principal_distribution", "head_face_neck")] := rfl
theorem heatSweatingInsensible : heatSweating .insensible = [("trigger", "passive_water_vaporization"), ("principal_distribution", "skin_and_respiratory_mucosa")] := rfl

inductive SweatStage where | primary | final deriving DecidableEq, Repr
def heatSweatDuct : SweatStage → List (String × String)
  | .primary => [("tonicity", "approximately_isotonic"), ("dominant_process", "secretory_coil_fluid")]
  | .final => [("tonicity", "hypotonic"), ("dominant_process", "duct_NaCl_reabsorption")]
theorem heatSweatDuctPrimary : heatSweatDuct .primary = [("tonicity", "approximately_isotonic"), ("dominant_process", "secretory_coil_fluid")] := rfl
theorem heatSweatDuctFinal : heatSweatDuct .final = [("tonicity", "hypotonic"), ("dominant_process", "duct_NaCl_reabsorption")] := rfl

inductive ThermalEnvironment where | warm | cold deriving DecidableEq, Repr
def heatSkinFlow : ThermalEnvironment → List (String × String)
  | .warm => [("skin_vascular_tone", "decreased"), ("skin_blood_flow", "increased"), ("tendency", "facilitate_heat_transfer_to_surface")]
  | .cold => [("skin_vascular_tone", "increased"), ("skin_blood_flow", "decreased"), ("tendency", "conserve_core_heat")]
theorem heatSkinFlowWarm : heatSkinFlow .warm = [("skin_vascular_tone", "decreased"), ("skin_blood_flow", "increased"), ("tendency", "facilitate_heat_transfer_to_surface")] := rfl
theorem heatSkinFlowCold : heatSkinFlow .cold = [("skin_vascular_tone", "increased"), ("skin_blood_flow", "decreased"), ("tendency", "conserve_core_heat")] := rfl

inductive CentralThermosensor where | warmSensitive | coldSensitive deriving DecidableEq, Repr
def controlCentralSensor : CentralThermosensor → List (String × String)
  | .warmSensitive => [("firing_with_local_warming", "increase"), ("firing_with_local_cooling", "decrease")]
  | .coldSensitive => [("firing_with_local_warming", "decrease"), ("firing_with_local_cooling", "increase")]
theorem controlCentralSensorWarmSensitive : controlCentralSensor .warmSensitive = [("firing_with_local_warming", "increase"), ("firing_with_local_cooling", "decrease")] := rfl
theorem controlCentralSensorColdSensitive : controlCentralSensor .coldSensitive = [("firing_with_local_warming", "decrease"), ("firing_with_local_cooling", "increase")] := rfl

inductive ElevationMechanism where | pyrogenicReset | heatDissipationFailure deriving DecidableEq, Repr
def controlTemperatureElevation : ElevationMechanism → List (String × String)
  | .pyrogenicReset => [("setpoint", "upward"), ("change_type", "regulated_elevation")]
  | .heatDissipationFailure => [("setpoint", "not_raised_by_that_mechanism"), ("change_type", "unregulated_elevation")]
theorem controlTemperatureElevationPyrogenicReset : controlTemperatureElevation .pyrogenicReset = [("setpoint", "upward"), ("change_type", "regulated_elevation")] := rfl
theorem controlTemperatureElevationHeatDissipationFailure : controlTemperatureElevation .heatDissipationFailure = [("setpoint", "not_raised_by_that_mechanism"), ("change_type", "unregulated_elevation")] := rfl

inductive Acclimatization where | heat | cold deriving DecidableEq, Repr
def controlAcclimatization : Acclimatization → List (String × String)
  | .heat => [("representative_changes", "sweat_threshold_lower_earlier_sweating_lower_sweat_salt")]
  | .cold => [("representative_changes", "nonshivering_heat_and_insulation_adaptation")]
theorem controlAcclimatizationHeat : controlAcclimatization .heat = [("representative_changes", "sweat_threshold_lower_earlier_sweating_lower_sweat_salt")] := rfl
theorem controlAcclimatizationCold : controlAcclimatization .cold = [("representative_changes", "nonshivering_heat_and_insulation_adaptation")] := rfl


inductive OxygenMode where | aerobic | anaerobic deriving DecidableEq, Repr
def glucoseAtp (g : Nat) : OxygenMode → Nat × Nat
  | .aerobic => (30*g,32*g)
  | .anaerobic => (2*g,2*g)
theorem glucoseAtpAerobicBounds (g : Nat) :
    (glucoseAtp g .aerobic).1 ≤ (glucoseAtp g .aerobic).2 := by simp [glucoseAtp]; omega
theorem glucoseAtpAnaerobicExact (g : Nat) : glucoseAtp g .anaerobic = (2*g,2*g) := rfl
theorem glucoseAtpZero (mode : OxygenMode) : glucoseAtp 0 mode = (0,0) := by cases mode <;> rfl

structure GlucoseProducts where
  oxygen : Nat
  carbonDioxide : Nat
  water : Nat
  deriving Repr, DecidableEq
def glucoseOxidation (g : Nat) : GlucoseProducts := ⟨6*g,6*g,6*g⟩
theorem glucoseBalancedCarbon (g : Nat) : (glucoseOxidation g).carbonDioxide = 6*g := rfl
theorem glucoseBalancedOxygen (g : Nat) :
    6*g + 2*(glucoseOxidation g).oxygen =
    2*(glucoseOxidation g).carbonDioxide + (glucoseOxidation g).water := by simp [glucoseOxidation]; omega
theorem glucoseEqualGas (g : Nat) : (glucoseOxidation g).oxygen = (glucoseOxidation g).carbonDioxide := rfl
theorem glucoseOxExample : glucoseOxidation 2 = ⟨12,12,12⟩ := rfl

def releasedEnergy (heat work : Nat) : Nat := heat+work
theorem releasedEnergyConservation (h w : Nat) : releasedEnergy h w - w = h := by simp [releasedEnergy]
theorem releasedEnergyNoWork (h : Nat) : releasedEnergy h 0 = h := rfl
theorem releasedEnergyBound (h w : Nat) : h ≤ releasedEnergy h w := by simp [releasedEnergy]

def rqRatio (co2 o2 : Nat) : Nat × Nat := (co2,o2)
theorem rqPositiveDenom (c o : Nat) (h : o>0) : (rqRatio c o).2>0 := h
theorem rqEqualGases (n : Nat) : (rqRatio n n).1 = (rqRatio n n).2 := rfl
theorem rqZeroCO2 (n : Nat) : (rqRatio 0 n).1 = 0 := rfl

def npValues : List Nat := [1962, 1964, 1969, 1974, 1979, 1984, 1989, 1995, 1999, 2005, 2010, 2015, 2020, 2026, 2031, 2036, 2041, 2046, 2051, 2056, 2061, 2067, 2071, 2077, 2082, 2087, 2093, 2098, 2103, 2108, 2113]

def npOxygenValue (rq : Nat) : Option Nat :=
  if rq < 70 then none else npValues[rq-70]?
theorem npAt70 : npOxygenValue 70 = some 1962 := rfl
theorem npAt82 : npOxygenValue 82 = some 2020 := rfl
theorem npAt100 : npOxygenValue 100 = some 2113 := rfl
theorem npOutLow (r : Nat) (h : r < 70) : npOxygenValue r = none := by simp [npOxygenValue,h]
theorem npOutHigh (r : Nat) (h : r>100) : npOxygenValue r = none := by
  have hl : ¬ r < 70 := by omega
  have hlen : npValues.length ≤ r-70 := by simp [npValues]; omega
  simp [npOxygenValue,hl,List.getElem?_eq_none hlen]
theorem npAllPositive : npValues.all (fun n => n>0) = true := by decide

-- J = oxygen mL × tabulated centi-kJ/L / 100.
def oxygenHeatNumerator (o v : Nat) := o*v
theorem oxygenHeatZero (v : Nat) : oxygenHeatNumerator 0 v = 0 := by simp [oxygenHeatNumerator]
theorem oxygenHeatAdditive (a b v : Nat) :
    oxygenHeatNumerator (a+b) v = oxygenHeatNumerator a v + oxygenHeatNumerator b v := by simp [oxygenHeatNumerator,Nat.add_mul]
theorem oxygenHeatExample : oxygenHeatNumerator 500 2020 = 1010000 := rfl

-- Protein mass in mg = 25 * urinary nitrogen mg / 4.
def proteinMassNumerator (n : Nat) := 25*n
theorem proteinMassRatio (n : Nat) : 4*proteinMassNumerator n = 100*n := by simp [proteinMassNumerator]; omega
theorem proteinMassZero : proteinMassNumerator 0 = 0 := rfl
theorem proteinMassExample : proteinMassNumerator 160 = 4000 := rfl

-- Stevenson (7-3), area units 10^-4 m².
def surfaceAreaUnits (h m : Int) := 61*h+128*m-1529
theorem surfaceAreaHeightStep (h m : Int) : surfaceAreaUnits (h+1) m = surfaceAreaUnits h m+61 := by unfold surfaceAreaUnits; omega
theorem surfaceAreaMassStep (h m : Int) : surfaceAreaUnits h (m+1) = surfaceAreaUnits h m+128 := by unfold surfaceAreaUnits; omega
theorem surfaceAreaExample : surfaceAreaUnits 170 60 = 16521 := rfl

-- BMR kJ/(m²·h) = 202 * O2 mL/h / BSA units.
def basalRateNumerator (o : Nat) := 202*o
theorem basalRateExample : basalRateNumerator 14000 = 2828000 := rfl
theorem basalZero : basalRateNumerator 0 = 0 := rfl
theorem basalExampleExact : basalRateNumerator 14000 * 4 = 707 * 16000 := rfl

def relativeNumerator (m r : Int) := 100*(m-r)
theorem relativeEqual (r : Int) : relativeNumerator r r = 0 := by simp [relativeNumerator]
theorem relativePositive (m r : Int) (h : r<m) : relativeNumerator m r>0 := by unfold relativeNumerator; omega
theorem relativeNegative (m r : Int) (h : m<r) : relativeNumerator m r<0 := by unfold relativeNumerator; omega

inductive ThermalDirection where | outward | inward | zero deriving DecidableEq, Repr
def thermalDirection (skin other : Int) : ThermalDirection :=
  if other<skin then .outward else if skin<other then .inward else .zero
theorem thermalEqual (t : Int) : thermalDirection t t = .zero := by simp [thermalDirection]
theorem thermalOut (s o : Int) (h : o<s) : thermalDirection s o = .outward := by simp [thermalDirection,h]
theorem thermalIn (s o : Int) (h : s<o) : thermalDirection s o = .inward := by
  have hn : ¬ o<s := by omega
  simp [thermalDirection,hn,h]

def evaporationJoules (g : Nat) := 2430*g
theorem evaporationZero : evaporationJoules 0 = 0 := rfl
theorem evaporationAdditive (a b : Nat) : evaporationJoules (a+b) = evaporationJoules a+evaporationJoules b := by unfold evaporationJoules; omega
theorem evaporationExample : evaporationJoules 10 = 24300 := rfl

def heatStorage (generated lost : Int) := generated-lost
theorem storageConservation (g l : Int) : heatStorage g l+l=g := by unfold heatStorage; omega
theorem storageEqual (g : Int) : heatStorage g g=0 := by simp [heatStorage]
theorem storageGain (g l : Int) (h : l<g) : heatStorage g l>0 := by unfold heatStorage; omega
theorem storageLoss (g l : Int) (h : g<l) : heatStorage g l<0 := by unfold heatStorage; omega

inductive Response where | warm | cool | balance deriving DecidableEq, Repr
def setpointResponse (core setpoint : Int) : Response :=
  if core<setpoint then .warm else if setpoint<core then .cool else .balance
theorem setpointEqual (t : Int) : setpointResponse t t = .balance := by simp [setpointResponse]
theorem setpointBelow (t s : Int) (h : t<s) : setpointResponse t s = .warm := by simp [setpointResponse,h]
theorem setpointAbove (t s : Int) (h : s<t) : setpointResponse t s = .cool := by
  have hn : ¬ t<s := by omega
  simp [setpointResponse,hn,h]
end Metabolism
