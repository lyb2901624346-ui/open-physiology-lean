import Std
namespace Renal

-- Source-linked, bounded educational models; proofs concern these encodings, not empirical medicine.

inductive NephronType where | cortical | juxtamedullary deriving DecidableEq, Repr
def anatomyNephronType : NephronType → List (String × String)
  | .cortical => [("location", "outer_cortex"), ("loop_length", "short"), ("efferent_capillary_system", "peritubular"), ("principal_role", "bulk_reabsorption")]
  | .juxtamedullary => [("location", "near_corticomedullary_border"), ("loop_length", "long"), ("efferent_capillary_system", "peritubular_and_vasa_recta"), ("principal_role", "medullary_gradient")]
theorem anatomyNephronTypeCortical : anatomyNephronType .cortical = [("location", "outer_cortex"), ("loop_length", "short"), ("efferent_capillary_system", "peritubular"), ("principal_role", "bulk_reabsorption")] := rfl
theorem anatomyNephronTypeJuxtamedullary : anatomyNephronType .juxtamedullary = [("location", "near_corticomedullary_border"), ("loop_length", "long"), ("efferent_capillary_system", "peritubular_and_vasa_recta"), ("principal_role", "medullary_gradient")] := rfl

inductive JgaCell where | granular | maculaDensa | extraglomerularMesangial deriving DecidableEq, Repr
def anatomyJga : JgaCell → List (String × String)
  | .granular => [("location", "afferent_arteriole_wall"), ("function", "renin_release")]
  | .maculaDensa => [("location", "distal_tubule_at_vascular_pole"), ("function", "tubular_NaCl_sensing")]
  | .extraglomerularMesangial => [("location", "between_arterioles_and_macula_densa"), ("function", "local_signaling_and_support")]
theorem anatomyJgaGranular : anatomyJga .granular = [("location", "afferent_arteriole_wall"), ("function", "renin_release")] := rfl
theorem anatomyJgaMaculaDensa : anatomyJga .maculaDensa = [("location", "distal_tubule_at_vascular_pole"), ("function", "tubular_NaCl_sensing")] := rfl
theorem anatomyJgaExtraglomerularMesangial : anatomyJga .extraglomerularMesangial = [("location", "between_arterioles_and_macula_densa"), ("function", "local_signaling_and_support")] := rfl

inductive FilterLayer where | endothelium | basementMembrane | podocyte deriving DecidableEq, Repr
def anatomyFilterLayer : FilterLayer → List (String × String)
  | .endothelium => [("structure", "fenestrated_endothelium"), ("principal_selective_feature", "cells_and_macromolecules_barrier")]
  | .basementMembrane => [("structure", "glomerular_basement_membrane"), ("principal_selective_feature", "size_and_charge_selectivity")]
  | .podocyte => [("structure", "interdigitating_foot_processes_slit_diaphragm"), ("principal_selective_feature", "macromolecular_barrier")]
theorem anatomyFilterLayerEndothelium : anatomyFilterLayer .endothelium = [("structure", "fenestrated_endothelium"), ("principal_selective_feature", "cells_and_macromolecules_barrier")] := rfl
theorem anatomyFilterLayerBasementMembrane : anatomyFilterLayer .basementMembrane = [("structure", "glomerular_basement_membrane"), ("principal_selective_feature", "size_and_charge_selectivity")] := rfl
theorem anatomyFilterLayerPodocyte : anatomyFilterLayer .podocyte = [("structure", "interdigitating_foot_processes_slit_diaphragm"), ("principal_selective_feature", "macromolecular_barrier")] := rfl

inductive PressureChange where | increase | decrease deriving DecidableEq, Repr
def filtrationMyogenic : PressureChange → List (String × String)
  | .increase => [("afferent_tone", "increase"), ("tendency", "buffer_flow_increase")]
  | .decrease => [("afferent_tone", "decrease"), ("tendency", "buffer_flow_decrease")]
theorem filtrationMyogenicIncrease : filtrationMyogenic .increase = [("afferent_tone", "increase"), ("tendency", "buffer_flow_increase")] := rfl
theorem filtrationMyogenicDecrease : filtrationMyogenic .decrease = [("afferent_tone", "decrease"), ("tendency", "buffer_flow_decrease")] := rfl

inductive MaculaSignal where | lowNaclDelivery | highNaclDelivery deriving DecidableEq, Repr
def filtrationTgf : MaculaSignal → List (String × String)
  | .lowNaclDelivery => [("afferent_resistance", "decrease"), ("renin_release", "increase")]
  | .highNaclDelivery => [("afferent_resistance", "increase"), ("renin_release", "decrease")]
theorem filtrationTgfLowNaclDelivery : filtrationTgf .lowNaclDelivery = [("afferent_resistance", "decrease"), ("renin_release", "increase")] := rfl
theorem filtrationTgfHighNaclDelivery : filtrationTgf .highNaclDelivery = [("afferent_resistance", "increase"), ("renin_release", "decrease")] := rfl

inductive FiltrationFactor where | glomerularPressureIncrease | capsularPressureIncrease | plasmaOncoticPressureIncrease | kfDecrease | afferentConstriction | moderateEfferentConstriction | plasmaFlowIncrease deriving DecidableEq, Repr
def filtrationFactor : FiltrationFactor → List (String × String)
  | .glomerularPressureIncrease => [("gfr_tendency", "increase"), ("explanation", "higher_filtration_drive")]
  | .capsularPressureIncrease => [("gfr_tendency", "decrease"), ("explanation", "higher_opposing_pressure")]
  | .plasmaOncoticPressureIncrease => [("gfr_tendency", "decrease"), ("explanation", "higher_opposing_pressure")]
  | .kfDecrease => [("gfr_tendency", "decrease"), ("explanation", "less_effective_surface_or_permeability")]
  | .afferentConstriction => [("gfr_tendency", "decrease"), ("explanation", "lower_glomerular_pressure_and_flow")]
  | .moderateEfferentConstriction => [("gfr_tendency", "increase_possible"), ("explanation", "higher_glomerular_pressure")]
  | .plasmaFlowIncrease => [("gfr_tendency", "increase_tendency"), ("explanation", "slower_oncotic_pressure_rise_along_capillary")]
theorem filtrationFactorGlomerularPressureIncrease : filtrationFactor .glomerularPressureIncrease = [("gfr_tendency", "increase"), ("explanation", "higher_filtration_drive")] := rfl
theorem filtrationFactorCapsularPressureIncrease : filtrationFactor .capsularPressureIncrease = [("gfr_tendency", "decrease"), ("explanation", "higher_opposing_pressure")] := rfl
theorem filtrationFactorPlasmaOncoticPressureIncrease : filtrationFactor .plasmaOncoticPressureIncrease = [("gfr_tendency", "decrease"), ("explanation", "higher_opposing_pressure")] := rfl
theorem filtrationFactorKfDecrease : filtrationFactor .kfDecrease = [("gfr_tendency", "decrease"), ("explanation", "less_effective_surface_or_permeability")] := rfl
theorem filtrationFactorAfferentConstriction : filtrationFactor .afferentConstriction = [("gfr_tendency", "decrease"), ("explanation", "lower_glomerular_pressure_and_flow")] := rfl
theorem filtrationFactorModerateEfferentConstriction : filtrationFactor .moderateEfferentConstriction = [("gfr_tendency", "increase_possible"), ("explanation", "higher_glomerular_pressure")] := rfl
theorem filtrationFactorPlasmaFlowIncrease : filtrationFactor .plasmaFlowIncrease = [("gfr_tendency", "increase_tendency"), ("explanation", "slower_oncotic_pressure_rise_along_capillary")] := rfl

inductive TransportPath where | primaryActive | secondaryActive | passiveSolute | water | proteinEndocytosis deriving DecidableEq, Repr
def tubuleTransportPath : TransportPath → List (String × String)
  | .primaryActive => [("route", "membrane_pump"), ("driving_force", "ATP_hydrolysis")]
  | .secondaryActive => [("route", "coupled_transporter"), ("driving_force", "other_solute_electrochemical_gradient")]
  | .passiveSolute => [("route", "channel_carrier_or_paracellular"), ("driving_force", "electrochemical_gradient")]
  | .water => [("route", "aquaporin_or_paracellular"), ("driving_force", "osmotic_gradient")]
  | .proteinEndocytosis => [("route", "vesicular_uptake"), ("driving_force", "energy_dependent")]
theorem tubuleTransportPathPrimaryActive : tubuleTransportPath .primaryActive = [("route", "membrane_pump"), ("driving_force", "ATP_hydrolysis")] := rfl
theorem tubuleTransportPathSecondaryActive : tubuleTransportPath .secondaryActive = [("route", "coupled_transporter"), ("driving_force", "other_solute_electrochemical_gradient")] := rfl
theorem tubuleTransportPathPassiveSolute : tubuleTransportPath .passiveSolute = [("route", "channel_carrier_or_paracellular"), ("driving_force", "electrochemical_gradient")] := rfl
theorem tubuleTransportPathWater : tubuleTransportPath .water = [("route", "aquaporin_or_paracellular"), ("driving_force", "osmotic_gradient")] := rfl
theorem tubuleTransportPathProteinEndocytosis : tubuleTransportPath .proteinEndocytosis = [("route", "vesicular_uptake"), ("driving_force", "energy_dependent")] := rfl

inductive ProximalRegion where | early | late deriving DecidableEq, Repr
def tubuleProximalRegion : ProximalRegion → List (String × String)
  | .early => [("principal_solute_route", "Na_H_exchange_and_Na_nutrient_cotransport"), ("water_behavior", "near_isosmotic_reabsorption")]
  | .late => [("principal_solute_route", "NaCl_transcellular_and_paracellular"), ("water_behavior", "near_isosmotic_reabsorption")]
theorem tubuleProximalRegionEarly : tubuleProximalRegion .early = [("principal_solute_route", "Na_H_exchange_and_Na_nutrient_cotransport"), ("water_behavior", "near_isosmotic_reabsorption")] := rfl
theorem tubuleProximalRegionLate : tubuleProximalRegion .late = [("principal_solute_route", "NaCl_transcellular_and_paracellular"), ("water_behavior", "near_isosmotic_reabsorption")] := rfl

inductive Segment where | proximal | thinDescending | thinAscending | thickAscending | earlyDistal | corticalOuterMedullaryCollecting | innerMedullaryCollecting deriving DecidableEq, Repr
def tubuleSegmentProfile : Segment → List (String × String)
  | .proximal => [("water_permeability", "high_AQP1"), ("salt_transport", "bulk_reabsorption"), ("urea_behavior", "partial_reabsorption")]
  | .thinDescending => [("water_permeability", "high_AQP1"), ("salt_transport", "relatively_low_NaCl_permeability"), ("urea_behavior", "UT_A2_entry_from_medulla")]
  | .thinAscending => [("water_permeability", "low"), ("salt_transport", "passive_NaCl_exit"), ("urea_behavior", "low_permeability")]
  | .thickAscending => [("water_permeability", "low"), ("salt_transport", "NKCC2_active_NaCl_reabsorption"), ("urea_behavior", "low_permeability")]
  | .earlyDistal => [("water_permeability", "low"), ("salt_transport", "NCC_NaCl_reabsorption"), ("urea_behavior", "low_permeability")]
  | .corticalOuterMedullaryCollecting => [("water_permeability", "ADH_dependent"), ("salt_transport", "ENaC_Na_reabsorption"), ("urea_behavior", "low_permeability")]
  | .innerMedullaryCollecting => [("water_permeability", "ADH_dependent"), ("salt_transport", "Na_reabsorption"), ("urea_behavior", "UT_A1_A3_high_when_ADH")]
theorem tubuleSegmentProfileProximal : tubuleSegmentProfile .proximal = [("water_permeability", "high_AQP1"), ("salt_transport", "bulk_reabsorption"), ("urea_behavior", "partial_reabsorption")] := rfl
theorem tubuleSegmentProfileThinDescending : tubuleSegmentProfile .thinDescending = [("water_permeability", "high_AQP1"), ("salt_transport", "relatively_low_NaCl_permeability"), ("urea_behavior", "UT_A2_entry_from_medulla")] := rfl
theorem tubuleSegmentProfileThinAscending : tubuleSegmentProfile .thinAscending = [("water_permeability", "low"), ("salt_transport", "passive_NaCl_exit"), ("urea_behavior", "low_permeability")] := rfl
theorem tubuleSegmentProfileThickAscending : tubuleSegmentProfile .thickAscending = [("water_permeability", "low"), ("salt_transport", "NKCC2_active_NaCl_reabsorption"), ("urea_behavior", "low_permeability")] := rfl
theorem tubuleSegmentProfileEarlyDistal : tubuleSegmentProfile .earlyDistal = [("water_permeability", "low"), ("salt_transport", "NCC_NaCl_reabsorption"), ("urea_behavior", "low_permeability")] := rfl
theorem tubuleSegmentProfileCorticalOuterMedullaryCollecting : tubuleSegmentProfile .corticalOuterMedullaryCollecting = [("water_permeability", "ADH_dependent"), ("salt_transport", "ENaC_Na_reabsorption"), ("urea_behavior", "low_permeability")] := rfl
theorem tubuleSegmentProfileInnerMedullaryCollecting : tubuleSegmentProfile .innerMedullaryCollecting = [("water_permeability", "ADH_dependent"), ("salt_transport", "Na_reabsorption"), ("urea_behavior", "UT_A1_A3_high_when_ADH")] := rfl

inductive Transporter where | nhe | aqp1 | nkcc2 | ncc | enac | romk | aqp2 | aqp34 | naKAtpase | hAtpase | hKAtpase deriving DecidableEq, Repr
def tubuleTransporterSite : Transporter → List (String × String)
  | .nhe => [("site", "proximal_tubule"), ("membrane", "apical"), ("principal_transport", "Na_in_H_out")]
  | .aqp1 => [("site", "proximal_and_thin_descending"), ("membrane", "apical_and_basolateral"), ("principal_transport", "water")]
  | .nkcc2 => [("site", "thick_ascending_limb"), ("membrane", "apical"), ("principal_transport", "Na_K_2Cl_in")]
  | .ncc => [("site", "early_distal_tubule"), ("membrane", "apical"), ("principal_transport", "Na_Cl_in")]
  | .enac => [("site", "collecting_principal_cell"), ("membrane", "apical"), ("principal_transport", "Na_in")]
  | .romk => [("site", "thick_ascending_and_collecting_principal"), ("membrane", "apical"), ("principal_transport", "K_to_lumen")]
  | .aqp2 => [("site", "collecting_principal_cell"), ("membrane", "apical_regulated"), ("principal_transport", "water")]
  | .aqp34 => [("site", "collecting_principal_cell"), ("membrane", "basolateral"), ("principal_transport", "water")]
  | .naKAtpase => [("site", "tubular_epithelium"), ("membrane", "basolateral"), ("principal_transport", "Na_out_K_in")]
  | .hAtpase => [("site", "type_a_intercalated_cell"), ("membrane", "apical"), ("principal_transport", "H_to_lumen")]
  | .hKAtpase => [("site", "type_a_intercalated_cell"), ("membrane", "apical"), ("principal_transport", "H_to_lumen_K_in")]
theorem tubuleTransporterSiteNhe : tubuleTransporterSite .nhe = [("site", "proximal_tubule"), ("membrane", "apical"), ("principal_transport", "Na_in_H_out")] := rfl
theorem tubuleTransporterSiteAqp1 : tubuleTransporterSite .aqp1 = [("site", "proximal_and_thin_descending"), ("membrane", "apical_and_basolateral"), ("principal_transport", "water")] := rfl
theorem tubuleTransporterSiteNkcc2 : tubuleTransporterSite .nkcc2 = [("site", "thick_ascending_limb"), ("membrane", "apical"), ("principal_transport", "Na_K_2Cl_in")] := rfl
theorem tubuleTransporterSiteNcc : tubuleTransporterSite .ncc = [("site", "early_distal_tubule"), ("membrane", "apical"), ("principal_transport", "Na_Cl_in")] := rfl
theorem tubuleTransporterSiteEnac : tubuleTransporterSite .enac = [("site", "collecting_principal_cell"), ("membrane", "apical"), ("principal_transport", "Na_in")] := rfl
theorem tubuleTransporterSiteRomk : tubuleTransporterSite .romk = [("site", "thick_ascending_and_collecting_principal"), ("membrane", "apical"), ("principal_transport", "K_to_lumen")] := rfl
theorem tubuleTransporterSiteAqp2 : tubuleTransporterSite .aqp2 = [("site", "collecting_principal_cell"), ("membrane", "apical_regulated"), ("principal_transport", "water")] := rfl
theorem tubuleTransporterSiteAqp34 : tubuleTransporterSite .aqp34 = [("site", "collecting_principal_cell"), ("membrane", "basolateral"), ("principal_transport", "water")] := rfl
theorem tubuleTransporterSiteNaKAtpase : tubuleTransporterSite .naKAtpase = [("site", "tubular_epithelium"), ("membrane", "basolateral"), ("principal_transport", "Na_out_K_in")] := rfl
theorem tubuleTransporterSiteHAtpase : tubuleTransporterSite .hAtpase = [("site", "type_a_intercalated_cell"), ("membrane", "apical"), ("principal_transport", "H_to_lumen")] := rfl
theorem tubuleTransporterSiteHKAtpase : tubuleTransporterSite .hKAtpase = [("site", "type_a_intercalated_cell"), ("membrane", "apical"), ("principal_transport", "H_to_lumen_K_in")] := rfl

inductive CollectingCell where | principal | typeAIntercalated deriving DecidableEq, Repr
def tubuleCollectingCell : CollectingCell → List (String × String)
  | .principal => [("principal_reabsorption", "Na_water_regulated"), ("principal_secretion", "K")]
  | .typeAIntercalated => [("principal_reabsorption", "bicarbonate_to_blood_K_reabsorption"), ("principal_secretion", "H")]
theorem tubuleCollectingCellPrincipal : tubuleCollectingCell .principal = [("principal_reabsorption", "Na_water_regulated"), ("principal_secretion", "K")] := rfl
theorem tubuleCollectingCellTypeAIntercalated : tubuleCollectingCell .typeAIntercalated = [("principal_reabsorption", "bicarbonate_to_blood_K_reabsorption"), ("principal_secretion", "H")] := rfl

inductive GlucoseRegion where | s1S2 | s3 deriving DecidableEq, Repr
def tubuleGlucoseSite : GlucoseRegion → List (String × String)
  | .s1S2 => [("apical_transporter", "SGLT2"), ("typical_share", "about_90_percent")]
  | .s3 => [("apical_transporter", "SGLT1"), ("typical_share", "remaining_filtered_glucose")]
theorem tubuleGlucoseSiteS1S2 : tubuleGlucoseSite .s1S2 = [("apical_transporter", "SGLT2"), ("typical_share", "about_90_percent")] := rfl
theorem tubuleGlucoseSiteS3 : tubuleGlucoseSite .s3 = [("apical_transporter", "SGLT1"), ("typical_share", "remaining_filtered_glucose")] := rfl

inductive AcidStep where | apicalHSecretion | luminalBicarbonateConversion | co2Diffusion | intracellularReaction | basolateralBicarbonateExit deriving DecidableEq, Repr
def tubuleAcidStep : AcidStep → List (String × String)
  | .apicalHSecretion => [("mechanism", "Na_H_exchange"), ("direction", "H_to_lumen")]
  | .luminalBicarbonateConversion => [("mechanism", "carbonic_anhydrase"), ("direction", "HCO3_to_CO2_and_water")]
  | .co2Diffusion => [("mechanism", "passive_diffusion"), ("direction", "CO2_to_cell")]
  | .intracellularReaction => [("mechanism", "carbonic_anhydrase"), ("direction", "H_and_HCO3_formation")]
  | .basolateralBicarbonateExit => [("mechanism", "coupled_transport"), ("direction", "HCO3_to_interstitium")]
theorem tubuleAcidStepApicalHSecretion : tubuleAcidStep .apicalHSecretion = [("mechanism", "Na_H_exchange"), ("direction", "H_to_lumen")] := rfl
theorem tubuleAcidStepLuminalBicarbonateConversion : tubuleAcidStep .luminalBicarbonateConversion = [("mechanism", "carbonic_anhydrase"), ("direction", "HCO3_to_CO2_and_water")] := rfl
theorem tubuleAcidStepCo2Diffusion : tubuleAcidStep .co2Diffusion = [("mechanism", "passive_diffusion"), ("direction", "CO2_to_cell")] := rfl
theorem tubuleAcidStepIntracellularReaction : tubuleAcidStep .intracellularReaction = [("mechanism", "carbonic_anhydrase"), ("direction", "H_and_HCO3_formation")] := rfl
theorem tubuleAcidStepBasolateralBicarbonateExit : tubuleAcidStep .basolateralBicarbonateExit = [("mechanism", "coupled_transport"), ("direction", "HCO3_to_interstitium")] := rfl

inductive AcidBuffer where | bicarbonate | phosphate | ammonia deriving DecidableEq, Repr
def tubuleAcidBuffer : AcidBuffer → List (String × String)
  | .bicarbonate => [("reaction_product", "CO2_and_water")]
  | .phosphate => [("reaction_product", "H2PO4_minus")]
  | .ammonia => [("reaction_product", "NH4_plus")]
theorem tubuleAcidBufferBicarbonate : tubuleAcidBuffer .bicarbonate = [("reaction_product", "CO2_and_water")] := rfl
theorem tubuleAcidBufferPhosphate : tubuleAcidBuffer .phosphate = [("reaction_product", "H2PO4_minus")] := rfl
theorem tubuleAcidBufferAmmonia : tubuleAcidBuffer .ammonia = [("reaction_product", "NH4_plus")] := rfl

inductive KFactor where | higherDistalFlow | moreNegativeLumen | enacInhibition | aldosteroneIncrease deriving DecidableEq, Repr
def tubuleKSecretion : KFactor → List (String × String)
  | .higherDistalFlow => [("secretion_tendency", "increase"), ("reason", "luminal_K_removed")]
  | .moreNegativeLumen => [("secretion_tendency", "increase"), ("reason", "electrical_gradient_for_K")]
  | .enacInhibition => [("secretion_tendency", "decrease"), ("reason", "less_lumen_negative_potential")]
  | .aldosteroneIncrease => [("secretion_tendency", "increase"), ("reason", "Na_transport_and_K_gradient")]
theorem tubuleKSecretionHigherDistalFlow : tubuleKSecretion .higherDistalFlow = [("secretion_tendency", "increase"), ("reason", "luminal_K_removed")] := rfl
theorem tubuleKSecretionMoreNegativeLumen : tubuleKSecretion .moreNegativeLumen = [("secretion_tendency", "increase"), ("reason", "electrical_gradient_for_K")] := rfl
theorem tubuleKSecretionEnacInhibition : tubuleKSecretion .enacInhibition = [("secretion_tendency", "decrease"), ("reason", "less_lumen_negative_potential")] := rfl
theorem tubuleKSecretionAldosteroneIncrease : tubuleKSecretion .aldosteroneIncrease = [("secretion_tendency", "increase"), ("reason", "Na_transport_and_K_gradient")] := rfl

inductive UreaStage where | innerCollectingLumen | innerMedullaryInterstitium | thinDescendingLumen deriving DecidableEq, Repr
def tubuleUreaRecycling : UreaStage → List (String × String)
  | .innerCollectingLumen => [("next_location", "inner_medullary_interstitium"), ("mechanism", "UT_A1_A3")]
  | .innerMedullaryInterstitium => [("next_location", "thin_descending_lumen"), ("mechanism", "UT_A2")]
  | .thinDescendingLumen => [("next_location", "distal_segments_to_collecting"), ("mechanism", "tubular_flow")]
theorem tubuleUreaRecyclingInnerCollectingLumen : tubuleUreaRecycling .innerCollectingLumen = [("next_location", "inner_medullary_interstitium"), ("mechanism", "UT_A1_A3")] := rfl
theorem tubuleUreaRecyclingInnerMedullaryInterstitium : tubuleUreaRecycling .innerMedullaryInterstitium = [("next_location", "thin_descending_lumen"), ("mechanism", "UT_A2")] := rfl
theorem tubuleUreaRecyclingThinDescendingLumen : tubuleUreaRecycling .thinDescendingLumen = [("next_location", "distal_segments_to_collecting"), ("mechanism", "tubular_flow")] := rfl

inductive InhibitionTarget where | nkcc2 | ncc | enac | carbonicAnhydrase | sglt2 deriving DecidableEq, Repr
def tubuleInhibitionSite : InhibitionTarget → List (String × String)
  | .nkcc2 => [("principal_site", "thick_ascending_limb"), ("direct_effect", "reduce_NaCl_reabsorption")]
  | .ncc => [("principal_site", "early_distal_tubule"), ("direct_effect", "reduce_NaCl_reabsorption")]
  | .enac => [("principal_site", "collecting_principal_cell"), ("direct_effect", "reduce_Na_entry_and_lumen_negative_potential")]
  | .carbonicAnhydrase => [("principal_site", "proximal_tubule"), ("direct_effect", "reduce_bicarbonate_reclamation")]
  | .sglt2 => [("principal_site", "early_proximal_tubule"), ("direct_effect", "reduce_glucose_reabsorption")]
theorem tubuleInhibitionSiteNkcc2 : tubuleInhibitionSite .nkcc2 = [("principal_site", "thick_ascending_limb"), ("direct_effect", "reduce_NaCl_reabsorption")] := rfl
theorem tubuleInhibitionSiteNcc : tubuleInhibitionSite .ncc = [("principal_site", "early_distal_tubule"), ("direct_effect", "reduce_NaCl_reabsorption")] := rfl
theorem tubuleInhibitionSiteEnac : tubuleInhibitionSite .enac = [("principal_site", "collecting_principal_cell"), ("direct_effect", "reduce_Na_entry_and_lumen_negative_potential")] := rfl
theorem tubuleInhibitionSiteCarbonicAnhydrase : tubuleInhibitionSite .carbonicAnhydrase = [("principal_site", "proximal_tubule"), ("direct_effect", "reduce_bicarbonate_reclamation")] := rfl
theorem tubuleInhibitionSiteSglt2 : tubuleInhibitionSite .sglt2 = [("principal_site", "early_proximal_tubule"), ("direct_effect", "reduce_glucose_reabsorption")] := rfl

inductive CountercurrentSystem where | loopOfHenle | vasaRecta | ureaRecycling | collectingDuct deriving DecidableEq, Repr
def concentrationCountercurrent : CountercurrentSystem → List (String × String)
  | .loopOfHenle => [("principal_role", "establish_gradient"), ("mechanism", "different_water_salt_permeability_and_opposite_flow")]
  | .vasaRecta => [("principal_role", "preserve_gradient"), ("mechanism", "passive_countercurrent_exchange")]
  | .ureaRecycling => [("principal_role", "support_inner_medullary_gradient"), ("mechanism", "urea_accumulation")]
  | .collectingDuct => [("principal_role", "use_gradient"), ("mechanism", "ADH_regulated_water_permeability")]
theorem concentrationCountercurrentLoopOfHenle : concentrationCountercurrent .loopOfHenle = [("principal_role", "establish_gradient"), ("mechanism", "different_water_salt_permeability_and_opposite_flow")] := rfl
theorem concentrationCountercurrentVasaRecta : concentrationCountercurrent .vasaRecta = [("principal_role", "preserve_gradient"), ("mechanism", "passive_countercurrent_exchange")] := rfl
theorem concentrationCountercurrentUreaRecycling : concentrationCountercurrent .ureaRecycling = [("principal_role", "support_inner_medullary_gradient"), ("mechanism", "urea_accumulation")] := rfl
theorem concentrationCountercurrentCollectingDuct : concentrationCountercurrent .collectingDuct = [("principal_role", "use_gradient"), ("mechanism", "ADH_regulated_water_permeability")] := rfl

inductive VasaLimb where | descending | ascending deriving DecidableEq, Repr
def concentrationVasaRecta : VasaLimb → List (String × String)
  | .descending => [("water_direction", "blood_to_interstitium"), ("solute_direction", "interstitium_to_blood")]
  | .ascending => [("water_direction", "interstitium_to_blood"), ("solute_direction", "blood_to_interstitium")]
theorem concentrationVasaRectaDescending : concentrationVasaRecta .descending = [("water_direction", "blood_to_interstitium"), ("solute_direction", "interstitium_to_blood")] := rfl
theorem concentrationVasaRectaAscending : concentrationVasaRecta .ascending = [("water_direction", "interstitium_to_blood"), ("solute_direction", "blood_to_interstitium")] := rfl

inductive GradientFactor where | nkcc2Impairment | lessUreaRecycling | excessMedullaryBloodFlow | markedlyReducedMedullaryOxygenDelivery | longLoopIntact deriving DecidableEq, Repr
def concentrationGradientFactor : GradientFactor → List (String × String)
  | .nkcc2Impairment => [("gradient_or_concentration_tendency", "gradient_decrease")]
  | .lessUreaRecycling => [("gradient_or_concentration_tendency", "inner_medullary_gradient_decrease")]
  | .excessMedullaryBloodFlow => [("gradient_or_concentration_tendency", "gradient_washout")]
  | .markedlyReducedMedullaryOxygenDelivery => [("gradient_or_concentration_tendency", "transport_impairment_possible")]
  | .longLoopIntact => [("gradient_or_concentration_tendency", "stronger_gradient_capacity")]
theorem concentrationGradientFactorNkcc2Impairment : concentrationGradientFactor .nkcc2Impairment = [("gradient_or_concentration_tendency", "gradient_decrease")] := rfl
theorem concentrationGradientFactorLessUreaRecycling : concentrationGradientFactor .lessUreaRecycling = [("gradient_or_concentration_tendency", "inner_medullary_gradient_decrease")] := rfl
theorem concentrationGradientFactorExcessMedullaryBloodFlow : concentrationGradientFactor .excessMedullaryBloodFlow = [("gradient_or_concentration_tendency", "gradient_washout")] := rfl
theorem concentrationGradientFactorMarkedlyReducedMedullaryOxygenDelivery : concentrationGradientFactor .markedlyReducedMedullaryOxygenDelivery = [("gradient_or_concentration_tendency", "transport_impairment_possible")] := rfl
theorem concentrationGradientFactorLongLoopIntact : concentrationGradientFactor .longLoopIntact = [("gradient_or_concentration_tendency", "stronger_gradient_capacity")] := rfl

inductive SympatheticTarget where | renalVascularSmoothMuscle | granularCell | proximalTubule deriving DecidableEq, Repr
def regulationSympathetic : SympatheticTarget → List (String × String)
  | .renalVascularSmoothMuscle => [("receptor", "alpha"), ("effect", "vasoconstriction")]
  | .granularCell => [("receptor", "beta"), ("effect", "renin_release_increase")]
  | .proximalTubule => [("receptor", "alpha1"), ("effect", "Na_water_reabsorption_increase")]
theorem regulationSympatheticRenalVascularSmoothMuscle : regulationSympathetic .renalVascularSmoothMuscle = [("receptor", "alpha"), ("effect", "vasoconstriction")] := rfl
theorem regulationSympatheticGranularCell : regulationSympathetic .granularCell = [("receptor", "beta"), ("effect", "renin_release_increase")] := rfl
theorem regulationSympatheticProximalTubule : regulationSympathetic .proximalTubule = [("receptor", "alpha1"), ("effect", "Na_water_reabsorption_increase")] := rfl

inductive AdhReceptor where | v1 | v2 deriving DecidableEq, Repr
def regulationAdhReceptor : AdhReceptor → List (String × String)
  | .v1 => [("site", "vascular_smooth_muscle"), ("effect", "vasoconstriction")]
  | .v2 => [("site", "collecting_principal_basolateral"), ("effect", "AQP2_membrane_insertion")]
theorem regulationAdhReceptorV1 : regulationAdhReceptor .v1 = [("site", "vascular_smooth_muscle"), ("effect", "vasoconstriction")] := rfl
theorem regulationAdhReceptorV2 : regulationAdhReceptor .v2 = [("site", "collecting_principal_basolateral"), ("effect", "AQP2_membrane_insertion")] := rfl

inductive AdhSignal where | effectiveOsmolalityIncrease | effectiveOsmolalityDecrease | effectiveCirculatingVolumeDecrease | effectiveCirculatingVolumeIncrease | nausea deriving DecidableEq, Repr
def regulationAdhSignal : AdhSignal → List (String × String)
  | .effectiveOsmolalityIncrease => [("adh_tendency", "increase"), ("mechanism", "osmoreceptor")]
  | .effectiveOsmolalityDecrease => [("adh_tendency", "decrease"), ("mechanism", "osmoreceptor")]
  | .effectiveCirculatingVolumeDecrease => [("adh_tendency", "increase"), ("mechanism", "reduced_baroreceptor_inhibition")]
  | .effectiveCirculatingVolumeIncrease => [("adh_tendency", "decrease"), ("mechanism", "baroreceptor_inhibition")]
  | .nausea => [("adh_tendency", "increase"), ("mechanism", "nonosmotic_signal")]
theorem regulationAdhSignalEffectiveOsmolalityIncrease : regulationAdhSignal .effectiveOsmolalityIncrease = [("adh_tendency", "increase"), ("mechanism", "osmoreceptor")] := rfl
theorem regulationAdhSignalEffectiveOsmolalityDecrease : regulationAdhSignal .effectiveOsmolalityDecrease = [("adh_tendency", "decrease"), ("mechanism", "osmoreceptor")] := rfl
theorem regulationAdhSignalEffectiveCirculatingVolumeDecrease : regulationAdhSignal .effectiveCirculatingVolumeDecrease = [("adh_tendency", "increase"), ("mechanism", "reduced_baroreceptor_inhibition")] := rfl
theorem regulationAdhSignalEffectiveCirculatingVolumeIncrease : regulationAdhSignal .effectiveCirculatingVolumeIncrease = [("adh_tendency", "decrease"), ("mechanism", "baroreceptor_inhibition")] := rfl
theorem regulationAdhSignalNausea : regulationAdhSignal .nausea = [("adh_tendency", "increase"), ("mechanism", "nonosmotic_signal")] := rfl

inductive RaasStep where | angiotensinogenToI | angiotensinIToIi | adrenalResponse deriving DecidableEq, Repr
def regulationRaasStep : RaasStep → List (String × String)
  | .angiotensinogenToI => [("mediator", "renin"), ("product", "angiotensin_I")]
  | .angiotensinIToIi => [("mediator", "ACE"), ("product", "angiotensin_II")]
  | .adrenalResponse => [("mediator", "angiotensin_II"), ("product", "aldosterone")]
theorem regulationRaasStepAngiotensinogenToI : regulationRaasStep .angiotensinogenToI = [("mediator", "renin"), ("product", "angiotensin_I")] := rfl
theorem regulationRaasStepAngiotensinIToIi : regulationRaasStep .angiotensinIToIi = [("mediator", "ACE"), ("product", "angiotensin_II")] := rfl
theorem regulationRaasStepAdrenalResponse : regulationRaasStep .adrenalResponse = [("mediator", "angiotensin_II"), ("product", "aldosterone")] := rfl

inductive ReninTrigger where | lowRenalPerfusion | lowMaculaNacl | betaSympathetic | angiotensinIiFeedback deriving DecidableEq, Repr
def regulationReninTrigger : ReninTrigger → List (String × String)
  | .lowRenalPerfusion => [("renin_tendency", "increase"), ("pathway", "afferent_wall_stretch_decrease")]
  | .lowMaculaNacl => [("renin_tendency", "increase"), ("pathway", "macula_densa_signal")]
  | .betaSympathetic => [("renin_tendency", "increase"), ("pathway", "granular_cell_beta_receptor")]
  | .angiotensinIiFeedback => [("renin_tendency", "decrease"), ("pathway", "negative_feedback")]
theorem regulationReninTriggerLowRenalPerfusion : regulationReninTrigger .lowRenalPerfusion = [("renin_tendency", "increase"), ("pathway", "afferent_wall_stretch_decrease")] := rfl
theorem regulationReninTriggerLowMaculaNacl : regulationReninTrigger .lowMaculaNacl = [("renin_tendency", "increase"), ("pathway", "macula_densa_signal")] := rfl
theorem regulationReninTriggerBetaSympathetic : regulationReninTrigger .betaSympathetic = [("renin_tendency", "increase"), ("pathway", "granular_cell_beta_receptor")] := rfl
theorem regulationReninTriggerAngiotensinIiFeedback : regulationReninTrigger .angiotensinIiFeedback = [("renin_tendency", "decrease"), ("pathway", "negative_feedback")] := rfl

inductive AngiiEffect where | proximalTubule | physiologicLowerConcentration | highConcentration | adrenalCortex deriving DecidableEq, Repr
def regulationAngiotensin : AngiiEffect → List (String × String)
  | .proximalTubule => [("principal_effect", "Na_reabsorption_increase")]
  | .physiologicLowerConcentration => [("principal_effect", "preferential_efferent_constriction_GFR_preservation")]
  | .highConcentration => [("principal_effect", "afferent_constriction_and_Kf_reduction_possible")]
  | .adrenalCortex => [("principal_effect", "aldosterone_release")]
theorem regulationAngiotensinProximalTubule : regulationAngiotensin .proximalTubule = [("principal_effect", "Na_reabsorption_increase")] := rfl
theorem regulationAngiotensinPhysiologicLowerConcentration : regulationAngiotensin .physiologicLowerConcentration = [("principal_effect", "preferential_efferent_constriction_GFR_preservation")] := rfl
theorem regulationAngiotensinHighConcentration : regulationAngiotensin .highConcentration = [("principal_effect", "afferent_constriction_and_Kf_reduction_possible")] := rfl
theorem regulationAngiotensinAdrenalCortex : regulationAngiotensin .adrenalCortex = [("principal_effect", "aldosterone_release")] := rfl

inductive AldoTarget where | enac | naKAtpase | metabolicEnzymes | distalPotassium deriving DecidableEq, Repr
def regulationAldosterone : AldoTarget → List (String × String)
  | .enac => [("effect", "increase_apical_Na_entry")]
  | .naKAtpase => [("effect", "increase_basolateral_Na_export_K_uptake")]
  | .metabolicEnzymes => [("effect", "support_ATP_generation")]
  | .distalPotassium => [("effect", "promote_secretion")]
theorem regulationAldosteroneEnac : regulationAldosterone .enac = [("effect", "increase_apical_Na_entry")] := rfl
theorem regulationAldosteroneNaKAtpase : regulationAldosterone .naKAtpase = [("effect", "increase_basolateral_Na_export_K_uptake")] := rfl
theorem regulationAldosteroneMetabolicEnzymes : regulationAldosterone .metabolicEnzymes = [("effect", "support_ATP_generation")] := rfl
theorem regulationAldosteroneDistalPotassium : regulationAldosterone .distalPotassium = [("effect", "promote_secretion")] := rfl

inductive AnpTarget where | glomerulus | collectingDuct | renin | aldosterone | adh deriving DecidableEq, Repr
def regulationAnp : AnpTarget → List (String × String)
  | .glomerulus => [("effect", "GFR_increase_tendency")]
  | .collectingDuct => [("effect", "Na_reabsorption_decrease")]
  | .renin => [("effect", "release_inhibition")]
  | .aldosterone => [("effect", "release_inhibition")]
  | .adh => [("effect", "release_inhibition")]
theorem regulationAnpGlomerulus : regulationAnp .glomerulus = [("effect", "GFR_increase_tendency")] := rfl
theorem regulationAnpCollectingDuct : regulationAnp .collectingDuct = [("effect", "Na_reabsorption_decrease")] := rfl
theorem regulationAnpRenin : regulationAnp .renin = [("effect", "release_inhibition")] := rfl
theorem regulationAnpAldosterone : regulationAnp .aldosterone = [("effect", "release_inhibition")] := rfl
theorem regulationAnpAdh : regulationAnp .adh = [("effect", "release_inhibition")] := rfl

inductive LocalMediator where | no | pge2 | pgi2 | bradykinin | adenosine deriving DecidableEq, Repr
def regulationLocalMediator : LocalMediator → List (String × String)
  | .no => [("renal_vascular_tendency", "dilation")]
  | .pge2 => [("renal_vascular_tendency", "dilation")]
  | .pgi2 => [("renal_vascular_tendency", "dilation")]
  | .bradykinin => [("renal_vascular_tendency", "dilation")]
  | .adenosine => [("renal_vascular_tendency", "afferent_constriction")]
theorem regulationLocalMediatorNo : regulationLocalMediator .no = [("renal_vascular_tendency", "dilation")] := rfl
theorem regulationLocalMediatorPge2 : regulationLocalMediator .pge2 = [("renal_vascular_tendency", "dilation")] := rfl
theorem regulationLocalMediatorPgi2 : regulationLocalMediator .pgi2 = [("renal_vascular_tendency", "dilation")] := rfl
theorem regulationLocalMediatorBradykinin : regulationLocalMediator .bradykinin = [("renal_vascular_tendency", "dilation")] := rfl
theorem regulationLocalMediatorAdenosine : regulationLocalMediator .adenosine = [("renal_vascular_tendency", "afferent_constriction")] := rfl

inductive HomeostaticSignal where | plasmaKIncrease | plasmaCaDecrease | pthIncrease | sustainedAcidLoad deriving DecidableEq, Repr
def regulationHomeostasis : HomeostaticSignal → List (String × String)
  | .plasmaKIncrease => [("principal_response", "aldosterone_release_increase")]
  | .plasmaCaDecrease => [("principal_response", "PTH_release_increase")]
  | .pthIncrease => [("principal_response", "distal_Ca_reabsorption_increase")]
  | .sustainedAcidLoad => [("principal_response", "renal_ammoniagenesis_and_acid_excretion_increase")]
theorem regulationHomeostasisPlasmaKIncrease : regulationHomeostasis .plasmaKIncrease = [("principal_response", "aldosterone_release_increase")] := rfl
theorem regulationHomeostasisPlasmaCaDecrease : regulationHomeostasis .plasmaCaDecrease = [("principal_response", "PTH_release_increase")] := rfl
theorem regulationHomeostasisPthIncrease : regulationHomeostasis .pthIncrease = [("principal_response", "distal_Ca_reabsorption_increase")] := rfl
theorem regulationHomeostasisSustainedAcidLoad : regulationHomeostasis .sustainedAcidLoad = [("principal_response", "renal_ammoniagenesis_and_acid_excretion_increase")] := rfl

inductive ClearanceMarker where | inulin | creatinine | pah deriving DecidableEq, Repr
def clearanceMarker : ClearanceMarker → List (String × String)
  | .inulin => [("principal_use", "ideal_GFR_marker"), ("limitation", "free_filtered_no_tubular_net_transport")]
  | .creatinine => [("principal_use", "approximate_GFR_marker"), ("limitation", "tubular_handling_and_production_variation")]
  | .pah => [("principal_use", "effective_RPF_marker"), ("limitation", "incomplete_extraction")]
theorem clearanceMarkerInulin : clearanceMarker .inulin = [("principal_use", "ideal_GFR_marker"), ("limitation", "free_filtered_no_tubular_net_transport")] := rfl
theorem clearanceMarkerCreatinine : clearanceMarker .creatinine = [("principal_use", "approximate_GFR_marker"), ("limitation", "tubular_handling_and_production_variation")] := rfl
theorem clearanceMarkerPah : clearanceMarker .pah = [("principal_use", "effective_RPF_marker"), ("limitation", "incomplete_extraction")] := rfl

inductive BladderNerve where | pelvic | hypogastric | pudendal deriving DecidableEq, Repr
def micturitionNerve : BladderNerve → List (String × String)
  | .pelvic => [("division", "parasympathetic"), ("detrusor", "contracts"), ("outlet", "internal_sphincter_relaxation")]
  | .hypogastric => [("division", "sympathetic"), ("detrusor", "relaxes"), ("outlet", "internal_outlet_contraction")]
  | .pudendal => [("division", "somatic"), ("detrusor", "not_primary_target"), ("outlet", "external_sphincter_contraction")]
theorem micturitionNervePelvic : micturitionNerve .pelvic = [("division", "parasympathetic"), ("detrusor", "contracts"), ("outlet", "internal_sphincter_relaxation")] := rfl
theorem micturitionNerveHypogastric : micturitionNerve .hypogastric = [("division", "sympathetic"), ("detrusor", "relaxes"), ("outlet", "internal_outlet_contraction")] := rfl
theorem micturitionNervePudendal : micturitionNerve .pudendal = [("division", "somatic"), ("detrusor", "not_primary_target"), ("outlet", "external_sphincter_contraction")] := rfl

inductive BladderPhase where | storage | voiding deriving DecidableEq, Repr
def micturitionPhase : BladderPhase → List (String × String)
  | .storage => [("detrusor", "relaxed"), ("outlet", "closed"), ("pelvic_sympathetic_somatic", "pelvic_low_hypogastric_pudendal_active")]
  | .voiding => [("detrusor", "contracted"), ("outlet", "open"), ("pelvic_sympathetic_somatic", "pelvic_active_hypogastric_pudendal_inhibited")]
theorem micturitionPhaseStorage : micturitionPhase .storage = [("detrusor", "relaxed"), ("outlet", "closed"), ("pelvic_sympathetic_somatic", "pelvic_low_hypogastric_pudendal_active")] := rfl
theorem micturitionPhaseVoiding : micturitionPhase .voiding = [("detrusor", "contracted"), ("outlet", "open"), ("pelvic_sympathetic_somatic", "pelvic_active_hypogastric_pudendal_inhibited")] := rfl

inductive ReflexStep where | wallStretch | pelvicAfferent | sacralAndHigherCenters | pelvicEfferentAndOutletCoordination | urethralFlow deriving DecidableEq, Repr
def micturitionReflexStep : ReflexStep → List (String × String)
  | .wallStretch => [("next_signal", "pelvic_afferent")]
  | .pelvicAfferent => [("next_signal", "sacral_and_higher_centers")]
  | .sacralAndHigherCenters => [("next_signal", "pelvic_efferent_and_outlet_coordination")]
  | .pelvicEfferentAndOutletCoordination => [("next_signal", "detrusor_contraction_and_outlet_relaxation")]
  | .urethralFlow => [("next_signal", "positive_feedback_to_sacral_center")]
theorem micturitionReflexStepWallStretch : micturitionReflexStep .wallStretch = [("next_signal", "pelvic_afferent")] := rfl
theorem micturitionReflexStepPelvicAfferent : micturitionReflexStep .pelvicAfferent = [("next_signal", "sacral_and_higher_centers")] := rfl
theorem micturitionReflexStepSacralAndHigherCenters : micturitionReflexStep .sacralAndHigherCenters = [("next_signal", "pelvic_efferent_and_outlet_coordination")] := rfl
theorem micturitionReflexStepPelvicEfferentAndOutletCoordination : micturitionReflexStep .pelvicEfferentAndOutletCoordination = [("next_signal", "detrusor_contraction_and_outlet_relaxation")] := rfl
theorem micturitionReflexStepUrethralFlow : micturitionReflexStep .urethralFlow = [("next_signal", "positive_feedback_to_sacral_center")] := rfl

-- Signed exact integer arithmetic and explicit denominators.
def effectivePressure (cap bowlOnc plasmaOnc bowl : Int) := cap+bowlOnc-plasmaOnc-bowl
theorem efpExample : effectivePressure 45000 0 25000 10000 = 10000 := rfl
theorem efpCapillaryIncrease (a b c d x : Int) : effectivePressure (a+x) b c d = effectivePressure a b c d+x := by unfold effectivePressure; omega
theorem efpOncoticIncrease (a b c d x : Int) : effectivePressure a b (c+x) d = effectivePressure a b c d-x := by unfold effectivePressure; omega
theorem efpCapsularIncrease (a b c d x : Int) : effectivePressure a b c (d+x) = effectivePressure a b c d-x := by unfold effectivePressure; omega
theorem efpBalance (a b c d : Int) (h : a+b=c+d) : effectivePressure a b c d=0 := by unfold effectivePressure; omega

def gfrNumerator (k p : Int) := k*p
theorem gfrZeroKf (p : Int) : gfrNumerator 0 p=0 := by simp [gfrNumerator]
theorem gfrZeroPressure (k : Int) : gfrNumerator k 0=0 := by simp [gfrNumerator]
theorem gfrProductExample : gfrNumerator 12500 10000=125000000 := rfl

def ffNumerator (g : Int) := 100*g
theorem ffBound (g p : Int) (h : g≤p) : ffNumerator g≤100*p := by unfold ffNumerator; omega
theorem ffZero : ffNumerator 0=0 := rfl
theorem ffFull (p : Int) : ffNumerator p=100*p := rfl

def filteredVolume (g t : Int) := g*t
theorem volumeExample : filteredVolume 125 1440=180000 := rfl
theorem volumeZero (g : Int) : filteredVolume g 0=0 := by simp [filteredVolume]
theorem volumeAdditive (g a b : Int) : filteredVolume g (a+b)=filteredVolume g a+filteredVolume g b := by simp [filteredVolume,Int.mul_add]

def plasmaFlowNumerator (r h : Int) := r*(10000-h)
theorem plasmaZero (h : Int) : plasmaFlowNumerator 0 h=0 := by simp [plasmaFlowNumerator]
theorem plasmaExample : plasmaFlowNumerator 1200 4500=6600000 := rfl
theorem plasmaNonnegative (r h : Int) (hr : 0≤r) (hh : h≤10000) : 0≤plasmaFlowNumerator r h := by
  unfold plasmaFlowNumerator
  exact Int.mul_nonneg hr (by omega)

def excretionRate (f r s : Int) := f-r+s
theorem excretionConservation (f r s : Int) : excretionRate f r s+r=f+s := by unfold excretionRate; omega
theorem excretionNonnegative (f r s : Int) (h : r≤f+s) : 0≤excretionRate f r s := by unfold excretionRate; omega
theorem excretionNoTransport (f : Int) : excretionRate f 0 0=f := by simp [excretionRate]

def filteredLoad (g p : Int) := g*p
theorem loadZero (p : Int) : filteredLoad 0 p=0 := by simp [filteredLoad]
theorem loadExample : filteredLoad 125 1000=125000 := rfl
theorem loadAdditive (g a b : Int) : filteredLoad g (a+b)=filteredLoad g a+filteredLoad g b := by simp [filteredLoad,Int.mul_add]

def idealReabsorption (load tm : Int) : Int := if load≤tm then load else tm
theorem tmBelow (l t : Int) (h : l≤t) : idealReabsorption l t=l := by simp [idealReabsorption,h]
theorem tmAbove (l t : Int) (h : t<l) : idealReabsorption l t=t := by
  have hn : ¬ l≤t := by omega
  simp [idealReabsorption,hn]
theorem tmConservation (l t : Int) : idealReabsorption l t + (l-idealReabsorption l t)=l := by omega
theorem tmNoExcretionBelow (l t : Int) (h : l≤t) : l-idealReabsorption l t=0 := by simp [idealReabsorption,h]

def nkcc2Counts (n : Int) : Int × Int × Int := (n,n,2*n)
theorem nkcc2Neutral (n : Int) : (nkcc2Counts n).1+(nkcc2Counts n).2.1-(nkcc2Counts n).2.2=0 := by simp [nkcc2Counts]; omega
theorem nkcc2Ratio (n : Int) : (nkcc2Counts n).2.2=2*(nkcc2Counts n).1 := rfl
theorem nkcc2Zero : nkcc2Counts 0=(0,0,0) := rfl
def ammoniumCounts (n : Int) : Int × Int := (2*n,2*n)
theorem ammoniumEqual (n : Int) : (ammoniumCounts n).1=(ammoniumCounts n).2 := rfl
theorem ammoniumDouble (n : Int) : (ammoniumCounts n).1=2*n := rfl
theorem ammoniumZero : ammoniumCounts 0=(0,0) := rfl

def proximalBounds (n : Int) : Int × Int := (65*n,70*n)
theorem proximalOrdered (n : Int) (h : 0≤n) : (proximalBounds n).1≤(proximalBounds n).2 := by simp [proximalBounds]; omega
theorem proximalBound (n : Int) (h : 0≤n) : (proximalBounds n).2≤100*n := by simp [proximalBounds]; omega
theorem proximalZero : proximalBounds 0=(0,0) := rfl

def clearanceNumerator (u flow : Int) := u*flow
theorem clearanceZero (u : Int) : clearanceNumerator u 0=0 := by simp [clearanceNumerator]
theorem clearanceEqualConcentration (p v : Int) : clearanceNumerator p v=p*v := rfl
theorem clearanceExample : clearanceNumerator 125 1000=125000 := rfl
def timedNumerator (u v : Int) := u*v
theorem timedExample : timedNumerator 125 1440=180000 := rfl
theorem timedZero (u : Int) : timedNumerator u 0=0 := by simp [timedNumerator]
theorem timedConservation (u a b : Int) : timedNumerator u (a+b)=timedNumerator u a+timedNumerator u b := by simp [timedNumerator,Int.mul_add]
def correctedPahNumerator (c : Int) := c*10000
theorem pahExample : correctedPahNumerator 594=660*9000 := rfl
theorem pahComplete (c : Int) : correctedPahNumerator c=10000*c := by simp [correctedPahNumerator,Int.mul_comm]
theorem pahAtLeast (c e : Int) (hc : 0≤c) (he : e≤10000) : c*e≤correctedPahNumerator c := by
  unfold correctedPahNumerator
  exact Int.mul_le_mul_of_nonneg_left he hc
def rbfNumerator (r : Int) := r*10000
theorem rbfExample : rbfNumerator 660=1200*(10000-4500) := rfl
theorem rbfZeroHct (r : Int) : rbfNumerator r=r*10000 := rfl
theorem rbfDenomPositive (h : Int) (hh : h<10000) : 0<10000-h := by omega

inductive NetTransport where | reabsorption | secretion | balanced deriving DecidableEq,Repr
def compareTransport (c g : Int) : NetTransport := if c<g then .reabsorption else if g<c then .secretion else .balanced
def transportName : NetTransport → String
  | .reabsorption => "net_reabsorption"
  | .secretion => "net_secretion"
  | .balanced => "no_net_transport"
theorem netEqual (g : Int) : compareTransport g g=.balanced := by simp [compareTransport]
theorem netReabsorbed (c g : Int) (h : c<g) : compareTransport c g=.reabsorption := by simp [compareTransport,h]
theorem netSecreted (c g : Int) (h : g<c) : compareTransport c g=.secretion := by
  have hn : ¬ c<g := by omega
  simp [compareTransport,hn,h]

def osmNumerator (u v : Int) := u*v
def freeWaterNumerator (u p v : Int) := (p-u)*v
theorem osmConservation (u p v : Int) : osmNumerator u v+freeWaterNumerator u p v=p*v := by
  simp [osmNumerator,freeWaterNumerator,Int.sub_mul]; omega
theorem freeWaterHypo (u p v : Int) (h : u<p) (hv : 0<v) : 0<freeWaterNumerator u p v := by
  unfold freeWaterNumerator
  exact Int.mul_pos (by omega) hv
theorem freeWaterHyper (u p v : Int) (h : p<u) (hv : 0<v) : freeWaterNumerator u p v<0 := by
  unfold freeWaterNumerator
  exact Int.mul_neg_of_neg_of_pos (by omega) hv
theorem freeWaterIso (p v : Int) : freeWaterNumerator p p v=0 := by simp [freeWaterNumerator]
theorem freeWaterZeroFlow (u p : Int) : freeWaterNumerator u p 0=0 := by simp [freeWaterNumerator]
theorem freeWaterExample : freeWaterNumerator 600 300 1000 = -300000 := rfl
inductive OsmClass where | hypo | iso | hyper deriving DecidableEq,Repr
def classifyOsm (u p : Int) : OsmClass := if u<p then .hypo else if p<u then .hyper else .iso
def osmName : OsmClass → String
  | .hypo => "hypoosmotic"
  | .iso => "isoosmotic"
  | .hyper => "hyperosmotic"
theorem osmIso (p : Int) : classifyOsm p p=.iso := by simp [classifyOsm]
theorem osmHypo (u p : Int) (h : u<p) : classifyOsm u p=.hypo := by simp [classifyOsm,h]
theorem osmHyper (u p : Int) (h : p<u) : classifyOsm u p=.hyper := by
  have hn : ¬ u<p := by omega
  simp [classifyOsm,hn,h]

def prerequisitesPresent (gradient permeability : Bool) := gradient && permeability
theorem bothRequired (g p : Bool) : prerequisitesPresent g p=true ↔ g=true ∧ p=true := by cases g <;> cases p <;> decide
theorem gradientNecessary (p : Bool) : prerequisitesPresent false p=false := rfl
theorem permeabilityNecessary (g : Bool) : prerequisitesPresent g false=false := by cases g <;> rfl
end Renal
