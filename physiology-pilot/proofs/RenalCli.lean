import Renal
import CellCli
import RespirationCli
namespace RenalCli
open Renal
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def frac (n d : Int) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runRenalRule : List String → Except String String
 | ["renal.anatomy.nephron_type",x] => do
   match ← choose x ([("cortical", .cortical), ("juxtamedullary", .juxtamedullary)] : List (String × NephronType)) with
   | some v => return ok ((anatomyNephronType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.anatomy.jga",x] => do
   match ← choose x ([("granular", .granular), ("macula_densa", .maculaDensa), ("extraglomerular_mesangial", .extraglomerularMesangial)] : List (String × JgaCell)) with
   | some v => return ok ((anatomyJga v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.anatomy.filter_layer",x] => do
   match ← choose x ([("endothelium", .endothelium), ("basement_membrane", .basementMembrane), ("podocyte", .podocyte)] : List (String × FilterLayer)) with
   | some v => return ok ((anatomyFilterLayer v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.filtration.myogenic",x] => do
   match ← choose x ([("increase", .increase), ("decrease", .decrease)] : List (String × PressureChange)) with
   | some v => return ok ((filtrationMyogenic v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.filtration.tgf",x] => do
   match ← choose x ([("low_nacl_delivery", .lowNaclDelivery), ("high_nacl_delivery", .highNaclDelivery)] : List (String × MaculaSignal)) with
   | some v => return ok ((filtrationTgf v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.filtration.factor",x] => do
   match ← choose x ([("glomerular_pressure_increase", .glomerularPressureIncrease), ("capsular_pressure_increase", .capsularPressureIncrease), ("plasma_oncotic_pressure_increase", .plasmaOncoticPressureIncrease), ("kf_decrease", .kfDecrease), ("afferent_constriction", .afferentConstriction), ("moderate_efferent_constriction", .moderateEfferentConstriction), ("plasma_flow_increase", .plasmaFlowIncrease)] : List (String × FiltrationFactor)) with
   | some v => return ok ((filtrationFactor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.transport_path",x] => do
   match ← choose x ([("primary_active", .primaryActive), ("secondary_active", .secondaryActive), ("passive_solute", .passiveSolute), ("water", .water), ("protein_endocytosis", .proteinEndocytosis)] : List (String × TransportPath)) with
   | some v => return ok ((tubuleTransportPath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.proximal_region",x] => do
   match ← choose x ([("early", .early), ("late", .late)] : List (String × ProximalRegion)) with
   | some v => return ok ((tubuleProximalRegion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.segment_profile",x] => do
   match ← choose x ([("proximal", .proximal), ("thin_descending", .thinDescending), ("thin_ascending", .thinAscending), ("thick_ascending", .thickAscending), ("early_distal", .earlyDistal), ("cortical_outer_medullary_collecting", .corticalOuterMedullaryCollecting), ("inner_medullary_collecting", .innerMedullaryCollecting)] : List (String × Segment)) with
   | some v => return ok ((tubuleSegmentProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.transporter_site",x] => do
   match ← choose x ([("nhe", .nhe), ("aqp1", .aqp1), ("nkcc2", .nkcc2), ("ncc", .ncc), ("enac", .enac), ("romk", .romk), ("aqp2", .aqp2), ("aqp3_4", .aqp34), ("na_k_atpase", .naKAtpase), ("h_atpase", .hAtpase), ("h_k_atpase", .hKAtpase)] : List (String × Transporter)) with
   | some v => return ok ((tubuleTransporterSite v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.collecting_cell",x] => do
   match ← choose x ([("principal", .principal), ("type_a_intercalated", .typeAIntercalated)] : List (String × CollectingCell)) with
   | some v => return ok ((tubuleCollectingCell v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.glucose_site",x] => do
   match ← choose x ([("s1_s2", .s1S2), ("s3", .s3)] : List (String × GlucoseRegion)) with
   | some v => return ok ((tubuleGlucoseSite v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.acid_step",x] => do
   match ← choose x ([("apical_h_secretion", .apicalHSecretion), ("luminal_bicarbonate_conversion", .luminalBicarbonateConversion), ("co2_diffusion", .co2Diffusion), ("intracellular_reaction", .intracellularReaction), ("basolateral_bicarbonate_exit", .basolateralBicarbonateExit)] : List (String × AcidStep)) with
   | some v => return ok ((tubuleAcidStep v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.acid_buffer",x] => do
   match ← choose x ([("bicarbonate", .bicarbonate), ("phosphate", .phosphate), ("ammonia", .ammonia)] : List (String × AcidBuffer)) with
   | some v => return ok ((tubuleAcidBuffer v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.k_secretion",x] => do
   match ← choose x ([("higher_distal_flow", .higherDistalFlow), ("more_negative_lumen", .moreNegativeLumen), ("enac_inhibition", .enacInhibition), ("aldosterone_increase", .aldosteroneIncrease)] : List (String × KFactor)) with
   | some v => return ok ((tubuleKSecretion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.urea_recycling",x] => do
   match ← choose x ([("inner_collecting_lumen", .innerCollectingLumen), ("inner_medullary_interstitium", .innerMedullaryInterstitium), ("thin_descending_lumen", .thinDescendingLumen)] : List (String × UreaStage)) with
   | some v => return ok ((tubuleUreaRecycling v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.tubule.inhibition_site",x] => do
   match ← choose x ([("nkcc2", .nkcc2), ("ncc", .ncc), ("enac", .enac), ("carbonic_anhydrase", .carbonicAnhydrase), ("sglt2", .sglt2)] : List (String × InhibitionTarget)) with
   | some v => return ok ((tubuleInhibitionSite v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.concentration.countercurrent",x] => do
   match ← choose x ([("loop_of_henle", .loopOfHenle), ("vasa_recta", .vasaRecta), ("urea_recycling", .ureaRecycling), ("collecting_duct", .collectingDuct)] : List (String × CountercurrentSystem)) with
   | some v => return ok ((concentrationCountercurrent v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.concentration.vasa_recta",x] => do
   match ← choose x ([("descending", .descending), ("ascending", .ascending)] : List (String × VasaLimb)) with
   | some v => return ok ((concentrationVasaRecta v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.concentration.gradient_factor",x] => do
   match ← choose x ([("nkcc2_impairment", .nkcc2Impairment), ("less_urea_recycling", .lessUreaRecycling), ("excess_medullary_blood_flow", .excessMedullaryBloodFlow), ("markedly_reduced_medullary_oxygen_delivery", .markedlyReducedMedullaryOxygenDelivery), ("long_loop_intact", .longLoopIntact)] : List (String × GradientFactor)) with
   | some v => return ok ((concentrationGradientFactor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.sympathetic",x] => do
   match ← choose x ([("renal_vascular_smooth_muscle", .renalVascularSmoothMuscle), ("granular_cell", .granularCell), ("proximal_tubule", .proximalTubule)] : List (String × SympatheticTarget)) with
   | some v => return ok ((regulationSympathetic v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.adh_receptor",x] => do
   match ← choose x ([("v1", .v1), ("v2", .v2)] : List (String × AdhReceptor)) with
   | some v => return ok ((regulationAdhReceptor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.adh_signal",x] => do
   match ← choose x ([("effective_osmolality_increase", .effectiveOsmolalityIncrease), ("effective_osmolality_decrease", .effectiveOsmolalityDecrease), ("effective_circulating_volume_decrease", .effectiveCirculatingVolumeDecrease), ("effective_circulating_volume_increase", .effectiveCirculatingVolumeIncrease), ("nausea", .nausea)] : List (String × AdhSignal)) with
   | some v => return ok ((regulationAdhSignal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.raas_step",x] => do
   match ← choose x ([("angiotensinogen_to_i", .angiotensinogenToI), ("angiotensin_i_to_ii", .angiotensinIToIi), ("adrenal_response", .adrenalResponse)] : List (String × RaasStep)) with
   | some v => return ok ((regulationRaasStep v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.renin_trigger",x] => do
   match ← choose x ([("low_renal_perfusion", .lowRenalPerfusion), ("low_macula_nacl", .lowMaculaNacl), ("beta_sympathetic", .betaSympathetic), ("angiotensin_ii_feedback", .angiotensinIiFeedback)] : List (String × ReninTrigger)) with
   | some v => return ok ((regulationReninTrigger v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.angiotensin",x] => do
   match ← choose x ([("proximal_tubule", .proximalTubule), ("physiologic_lower_concentration", .physiologicLowerConcentration), ("high_concentration", .highConcentration), ("adrenal_cortex", .adrenalCortex)] : List (String × AngiiEffect)) with
   | some v => return ok ((regulationAngiotensin v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.aldosterone",x] => do
   match ← choose x ([("enac", .enac), ("na_k_atpase", .naKAtpase), ("metabolic_enzymes", .metabolicEnzymes), ("distal_potassium", .distalPotassium)] : List (String × AldoTarget)) with
   | some v => return ok ((regulationAldosterone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.anp",x] => do
   match ← choose x ([("glomerulus", .glomerulus), ("collecting_duct", .collectingDuct), ("renin", .renin), ("aldosterone", .aldosterone), ("adh", .adh)] : List (String × AnpTarget)) with
   | some v => return ok ((regulationAnp v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.local_mediator",x] => do
   match ← choose x ([("no", .no), ("pge2", .pge2), ("pgi2", .pgi2), ("bradykinin", .bradykinin), ("adenosine", .adenosine)] : List (String × LocalMediator)) with
   | some v => return ok ((regulationLocalMediator v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.regulation.homeostasis",x] => do
   match ← choose x ([("plasma_K_increase", .plasmaKIncrease), ("plasma_Ca_decrease", .plasmaCaDecrease), ("pth_increase", .pthIncrease), ("sustained_acid_load", .sustainedAcidLoad)] : List (String × HomeostaticSignal)) with
   | some v => return ok ((regulationHomeostasis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.clearance.marker",x] => do
   match ← choose x ([("inulin", .inulin), ("creatinine", .creatinine), ("pah", .pah)] : List (String × ClearanceMarker)) with
   | some v => return ok ((clearanceMarker v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.micturition.nerve",x] => do
   match ← choose x ([("pelvic", .pelvic), ("hypogastric", .hypogastric), ("pudendal", .pudendal)] : List (String × BladderNerve)) with
   | some v => return ok ((micturitionNerve v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.micturition.phase",x] => do
   match ← choose x ([("storage", .storage), ("voiding", .voiding)] : List (String × BladderPhase)) with
   | some v => return ok ((micturitionPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.micturition.reflex_step",x] => do
   match ← choose x ([("wall_stretch", .wallStretch), ("pelvic_afferent", .pelvicAfferent), ("sacral_and_higher_centers", .sacralAndHigherCenters), ("pelvic_efferent_and_outlet_coordination", .pelvicEfferentAndOutletCoordination), ("urethral_flow", .urethralFlow)] : List (String × ReflexStep)) with
   | some v => return ok ((micturitionReflexStep v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["renal.filtration.efp",guard,capillary_mmmhg,capsular_oncotic_mmmhg,plasma_oncotic_mmmhg,capsular_mmmhg] => do
   match ← parseBoolInput guard, ← parseIntInput capillary_mmmhg, ← parseIntInput capsular_oncotic_mmmhg, ← parseIntInput plasma_oncotic_mmmhg, ← parseIntInput capsular_mmmhg with
   | some false,_,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c,some d =>
     if a<0 ∨ b<0 ∨ c<0 ∨ d<0 then return statusJson "invalid_input"
     else
       return ok [("effective_mmmhg",toString (effectivePressure a b c d))]
   | _,_,_,_,_ => return statusJson "missing_input"
 | ["renal.filtration.gfr_kf",guard,kf_ul_min_mmhg,mean_efp_mmmhg] => do
   match ← parseBoolInput guard, ← parseIntInput kf_ul_min_mmhg, ← parseIntInput mean_efp_mmmhg with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       return frac (gfrNumerator a b) 1000000 "mL_per_min"
   | _,_,_ => return statusJson "missing_input"
 | ["renal.filtration.ff",guard,gfr_ml_min,rpf_ml_min] => do
   match ← parseBoolInput guard, ← parseIntInput gfr_ml_min, ← parseIntInput rpf_ml_min with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 ∨ a>b then return statusJson "invalid_input"
     else
       return frac (ffNumerator a) b "percent"
   | _,_,_ => return statusJson "missing_input"
 | ["renal.filtration.volume_interval",guard,gfr_ml_min,duration_min] => do
   match ← parseBoolInput guard, ← parseIntInput gfr_ml_min, ← parseIntInput duration_min with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       return ok [("filtered_ml",toString (filteredVolume a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["renal.filtration.rpf",guard,rbf_ml_min,hematocrit_bp] => do
   match ← parseBoolInput guard, ← parseIntInput rbf_ml_min, ← parseIntInput hematocrit_bp with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 ∨ b≥10000 then return statusJson "invalid_input"
     else
       return frac (plasmaFlowNumerator a b) 10000 "mL_per_min"
   | _,_,_ => return statusJson "missing_input"
 | ["renal.tubule.excretion_balance",guard,filtered_ug_min,reabsorbed_ug_min,secreted_ug_min] => do
   match ← parseBoolInput guard, ← parseIntInput filtered_ug_min, ← parseIntInput reabsorbed_ug_min, ← parseIntInput secreted_ug_min with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c =>
     if a<0 ∨ b<0 ∨ c<0 ∨ b>a+c then return statusJson "invalid_input"
     else
       return ok [("excreted_ug_min",toString (excretionRate a b c))]
   | _,_,_,_ => return statusJson "missing_input"
 | ["renal.tubule.filtered_load",guard,gfr_ml_min,plasma_ug_ml] => do
   match ← parseBoolInput guard, ← parseIntInput gfr_ml_min, ← parseIntInput plasma_ug_ml with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       return ok [("filtered_ug_min",toString (filteredLoad a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["renal.tubule.glucose_tm",guard,filtered_ug_min,tm_ug_min] => do
   match ← parseBoolInput guard, ← parseIntInput filtered_ug_min, ← parseIntInput tm_ug_min with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       let r := idealReabsorption a b
       return ok [("reabsorbed_ug_min",toString r),("excreted_ug_min",toString (a-r))]
   | _,_,_ => return statusJson "missing_input"
 | ["renal.tubule.nkcc2_stoich",guard,events] => do
   match ← parseBoolInput guard, ← parseIntInput events with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (na,k,cl) := nkcc2Counts a
       return ok [("sodium_count",toString na),("potassium_count",toString k),("chloride_count",toString cl)]
   | _,_ => return statusJson "missing_input"
 | ["renal.tubule.ammonium_stoich",guard,glutamine_units] => do
   match ← parseBoolInput guard, ← parseIntInput glutamine_units with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (n,bic) := ammoniumCounts a
       return ok [("ammonium_units",toString n),("bicarbonate_units",toString bic)]
   | _,_ => return statusJson "missing_input"
 | ["renal.tubule.proximal_fraction",guard,filtered_ug_min] => do
   match ← parseBoolInput guard, ← parseIntInput filtered_ug_min with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (lo,hi) := proximalBounds a
       return ok [("minimum_numerator",toString lo),("maximum_numerator",toString hi),("denominator","100"),("unit",q "microgram_per_min")]
   | _,_ => return statusJson "missing_input"
 | ["renal.clearance.rate",guard,urine_concentration,plasma_concentration,urine_flow_ul_min] => do
   match ← parseBoolInput guard, ← parseIntInput urine_concentration, ← parseIntInput plasma_concentration, ← parseIntInput urine_flow_ul_min with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c =>
     if a<0 ∨ b≤0 ∨ c<0 then return statusJson "invalid_input"
     else
       return frac (clearanceNumerator a c) (1000*b) "mL_per_min"
   | _,_,_,_ => return statusJson "missing_input"
 | ["renal.clearance.timed",guard,urine_concentration,plasma_concentration,urine_volume_ml,duration_min] => do
   match ← parseBoolInput guard, ← parseIntInput urine_concentration, ← parseIntInput plasma_concentration, ← parseIntInput urine_volume_ml, ← parseIntInput duration_min with
   | some false,_,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c,some d =>
     if a<0 ∨ b≤0 ∨ c<0 ∨ d≤0 then return statusJson "invalid_input"
     else
       return frac (timedNumerator a c) (b*d) "mL_per_min"
   | _,_,_,_,_ => return statusJson "missing_input"
 | ["renal.clearance.pah_rpf",guard,pah_clearance_ml_min,extraction_bp] => do
   match ← parseBoolInput guard, ← parseIntInput pah_clearance_ml_min, ← parseIntInput extraction_bp with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 ∨ b>10000 then return statusJson "invalid_input"
     else
       return frac (correctedPahNumerator a) b "mL_per_min"
   | _,_,_ => return statusJson "missing_input"
 | ["renal.clearance.rbf",guard,rpf_ml_min,hematocrit_bp] => do
   match ← parseBoolInput guard, ← parseIntInput rpf_ml_min, ← parseIntInput hematocrit_bp with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 ∨ b≥10000 then return statusJson "invalid_input"
     else
       return frac (rbfNumerator a) (10000-b) "mL_per_min"
   | _,_,_ => return statusJson "missing_input"
 | ["renal.clearance.net_transport",guard,clearance_ul_min,gfr_ul_min] => do
   match ← parseBoolInput guard, ← parseIntInput clearance_ul_min, ← parseIntInput gfr_ul_min with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       return ok [("net_transport",q (transportName (compareTransport a b)))]
   | _,_,_ => return statusJson "missing_input"
 | ["renal.clearance.osm_free_water",guard,urine_osmolality,plasma_osmolality,urine_flow_ul_min] => do
   match ← parseBoolInput guard, ← parseIntInput urine_osmolality, ← parseIntInput plasma_osmolality, ← parseIntInput urine_flow_ul_min with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some c =>
     if a<0 ∨ b≤0 ∨ c<0 then return statusJson "invalid_input"
     else
       return ok [("osm_clearance_numerator",toString (osmNumerator a c)),("free_water_numerator",toString (freeWaterNumerator a b c)),("denominator",toString (1000*b)),("unit",q "mL_per_min")]
   | _,_,_,_ => return statusJson "missing_input"
 | ["renal.concentration.osm_class",guard,urine_osmolality,plasma_osmolality] => do
   match ← parseBoolInput guard, ← parseIntInput urine_osmolality, ← parseIntInput plasma_osmolality with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b≤0 then return statusJson "invalid_input"
     else
       return ok [("relative_osmolality",q (osmName (classifyOsm a b)))]
   | _,_,_ => return statusJson "missing_input"

 | ["renal.concentration.prerequisites",gradient,permeability] => do
   match ← parseBoolInput gradient, ← parseBoolInput permeability with
   | some g,some p => return ok [("prerequisites_present",toString (prerequisitesPresent g p))]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown renal rule or wrong argument count"
end RenalCli
