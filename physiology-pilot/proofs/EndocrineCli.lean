import Endocrine
import CellCli
import RespirationCli
namespace EndocrineCli
open Endocrine
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def frac (n d : Int) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runEndocrineRule : List String → Except String String
 | ["endocrine.general.communication",x] => do
   match ← choose x ([("endocrine", .endocrine), ("neuroendocrine", .neuroendocrine), ("paracrine", .paracrine), ("autocrine", .autocrine), ("intracrine", .intracrine)] : List (String × GeneralCommunicationCase)) with
   | some v => return ok ((generalCommunication v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.hormone_origin",x] => do
   match ← choose x ([("trh", .trh), ("crh", .crh), ("gnrh", .gnrh), ("ghrh", .ghrh), ("somatostatin", .somatostatin), ("dopamine", .dopamine), ("vasopressin", .vasopressin), ("oxytocin", .oxytocin), ("tsh", .tsh), ("fsh", .fsh), ("lh", .lh), ("acth", .acth), ("gh", .gh), ("prl", .prl), ("melatonin", .melatonin), ("t3_t4", .t3T4), ("calcitonin", .calcitonin), ("pth", .pth), ("insulin", .insulin), ("glucagon", .glucagon), ("cortisol", .cortisol), ("aldosterone", .aldosterone), ("epinephrine_ne", .epinephrineNe), ("testosterone", .testosterone), ("estradiol", .estradiol), ("progesterone", .progesterone), ("anp", .anp), ("igf1", .igf1), ("calcitriol", .calcitriol), ("epo", .epo), ("leptin", .leptin), ("prostaglandin", .prostaglandin)] : List (String × GeneralHormoneOriginCase)) with
   | some v => return ok ((generalHormoneOrigin v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.chemical_class",x] => do
   match ← choose x ([("catecholamine", .catecholamine), ("thyroid_hormone", .thyroidHormone), ("melatonin", .melatonin), ("peptide_protein", .peptideProtein), ("steroid", .steroid), ("eicosanoid", .eicosanoid)] : List (String × GeneralChemicalClassCase)) with
   | some v => return ok ((generalChemicalClass v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.receptor_location",x] => do
   match ← choose x ([("peptide_protein", .peptideProtein), ("catecholamine", .catecholamine), ("steroid", .steroid), ("thyroid", .thyroid), ("calcitriol", .calcitriol)] : List (String × GeneralReceptorLocationCase)) with
   | some v => return ok ((generalReceptorLocation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.receptor_signal",x] => do
   match ← choose x ([("tsh_receptor", .tshReceptor), ("acth_mc2r", .acthMc2R), ("glucagon_receptor", .glucagonReceptor), ("vasopressin_v2", .vasopressinV2), ("vasopressin_v1a", .vasopressinV1A), ("oxytocin_receptor", .oxytocinReceptor), ("gnrh_receptor", .gnrhReceptor), ("trh_receptor", .trhReceptor), ("dopamine_d2", .dopamineD2), ("somatostatin_receptor", .somatostatinReceptor), ("angiotensin_at1", .angiotensinAt1), ("insulin_receptor", .insulinReceptor), ("igf1_receptor", .igf1Receptor), ("gh_receptor", .ghReceptor), ("prl_receptor", .prlReceptor), ("epo_receptor", .epoReceptor), ("leptin_long_receptor", .leptinLongReceptor), ("anp_npr_a", .anpNprA), ("nitric_oxide_soluble_gc", .nitricOxideSolubleGc), ("cortisol_gr", .cortisolGr), ("aldosterone_mr", .aldosteroneMr), ("thyroid_tr", .thyroidTr), ("calcitriol_vdr", .calcitriolVdr)] : List (String × GeneralReceptorSignalCase)) with
   | some v => return ok ((generalReceptorSignal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.gprotein",x] => do
   match ← choose x ([("gs", .gs), ("gi", .gi), ("gq", .gq)] : List (String × GeneralGproteinCase)) with
   | some v => return ok ((generalGprotein v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.nuclear_path",x] => do
   match ← choose x ([("ligand_access", .ligandAccess), ("receptor_activation", .receptorActivation), ("response_element_change", .responseElementChange), ("transcription_change", .transcriptionChange)] : List (String × GeneralNuclearPathCase)) with
   | some v => return ok ((generalNuclearPath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.interaction",x] => do
   match ← choose x ([("synergy", .synergy), ("antagonism", .antagonism), ("permissive", .permissive), ("competition", .competition)] : List (String × GeneralInteractionCase)) with
   | some v => return ok ((generalInteraction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.feedback_scope",x] => do
   match ← choose x ([("long", .long), ("short", .short), ("ultrashort", .ultrashort), ("positive", .positive)] : List (String × GeneralFeedbackScopeCase)) with
   | some v => return ok ((generalFeedbackScope v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.route",x] => do
   match ← choose x ([("anterior", .anterior), ("posterior", .posterior)] : List (String × PituitaryRouteCase)) with
   | some v => return ok ((pituitaryRoute v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.hypothalamic_control",x] => do
   match ← choose x ([("trh", .trh), ("crh", .crh), ("pulsatile_gnrh", .pulsatileGnrh), ("ghrh", .ghrh), ("somatostatin", .somatostatin), ("dopamine", .dopamine)] : List (String × PituitaryHypothalamicControlCase)) with
   | some v => return ok ((pituitaryHypothalamicControl v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.anterior_cell",x] => do
   match ← choose x ([("somatotroph", .somatotroph), ("lactotroph", .lactotroph), ("thyrotroph", .thyrotroph), ("corticotroph", .corticotroph), ("gonadotroph", .gonadotroph)] : List (String × PituitaryAnteriorCellCase)) with
   | some v => return ok ((pituitaryAnteriorCell v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.axis",x] => do
   match ← choose x ([("hpt", .hpt), ("hpa", .hpa), ("hpg", .hpg), ("gh_igf", .ghIgf)] : List (String × PituitaryAxisCase)) with
   | some v => return ok ((pituitaryAxis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.gh_action",x] => do
   match ← choose x ([("direct", .direct), ("indirect", .indirect)] : List (String × PituitaryGhActionCase)) with
   | some v => return ok ((pituitaryGhAction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.gh_regulation",x] => do
   match ← choose x ([("ghrh", .ghrh), ("somatostatin", .somatostatin), ("igf1_negative_feedback", .igf1NegativeFeedback), ("slow_wave_sleep", .slowWaveSleep)] : List (String × PituitaryGhRegulationCase)) with
   | some v => return ok ((pituitaryGhRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.prl_regulation",x] => do
   match ← choose x ([("dopamine_increased", .dopamineIncreased), ("dopaminergic_inhibition_reduced", .dopaminergicInhibitionReduced), ("suckling_reflex", .sucklingReflex)] : List (String × PituitaryPrlRegulationCase)) with
   | some v => return ok ((pituitaryPrlRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.lactation",x] => do
   match ← choose x ([("prolactin", .prolactin), ("oxytocin", .oxytocin)] : List (String × PituitaryLactationCase)) with
   | some v => return ok ((pituitaryLactation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.posterior_hormone",x] => do
   match ← choose x ([("vasopressin", .vasopressin), ("oxytocin", .oxytocin)] : List (String × PituitaryPosteriorHormoneCase)) with
   | some v => return ok ((pituitaryPosteriorHormone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.vp_receptor",x] => do
   match ← choose x ([("v2", .v2), ("v1a", .v1A)] : List (String × PituitaryVpReceptorCase)) with
   | some v => return ok ((pituitaryVpReceptor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.vp_regulation",x] => do
   match ← choose x ([("effective_osmolality_increase", .effectiveOsmolalityIncrease), ("effective_osmolality_decrease", .effectiveOsmolalityDecrease), ("effective_circulating_volume_decrease", .effectiveCirculatingVolumeDecrease)] : List (String × PituitaryVpRegulationCase)) with
   | some v => return ok ((pituitaryVpRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pituitary.ot_reflex",x] => do
   match ← choose x ([("cervical_stretch_in_labor", .cervicalStretchInLabor), ("suckling_related_input", .sucklingRelatedInput)] : List (String × PituitaryOtReflexCase)) with
   | some v => return ok ((pituitaryOtReflex v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.pineal.melatonin",x] => do
   match ← choose x ([("biological_dark_phase", .biologicalDarkPhase), ("biological_light_phase", .biologicalLightPhase)] : List (String × PinealMelatoninCase)) with
   | some v => return ok ((pinealMelatonin v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.follicular_cell",x] => do
   match ← choose x ([("follicular", .follicular), ("parafollicular_c", .parafollicularC)] : List (String × ThyroidFollicularCellCase)) with
   | some v => return ok ((thyroidFollicularCell v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.synthesis",x] => do
   match ← choose x ([("thyroglobulin", .thyroglobulin), ("iodide_trapping", .iodideTrapping), ("apical_transport", .apicalTransport), ("oxidation_organification", .oxidationOrganification), ("coupling", .coupling), ("release", .release), ("recycle", .recycle)] : List (String × ThyroidSynthesisCase)) with
   | some v => return ok ((thyroidSynthesis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.coupling",x] => do
   match ← choose x ([("mit_donor_dit_acceptor", .mitDonorDitAcceptor), ("dit_donor_dit_acceptor", .ditDonorDitAcceptor)] : List (String × ThyroidCouplingCase)) with
   | some v => return ok ((thyroidCoupling v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.deiodination",x] => do
   match ← choose x ([("outer_ring", .outerRing), ("inner_ring", .innerRing)] : List (String × ThyroidDeiodinationCase)) with
   | some v => return ok ((thyroidDeiodination v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.transport",x] => do
   match ← choose x ([("bound", .bound), ("free", .free)] : List (String × ThyroidTransportCase)) with
   | some v => return ok ((thyroidTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.effects",x] => do
   match ← choose x ([("development", .development), ("energy", .energy), ("cardiac", .cardiac), ("nervous_system", .nervousSystem), ("lipoprotein", .lipoprotein), ("protein", .protein)] : List (String × ThyroidEffectsCase)) with
   | some v => return ok ((thyroidEffects v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.axis_feedback",x] => do
   match ← choose x ([("increase", .increase), ("decrease", .decrease)] : List (String × ThyroidAxisFeedbackCase)) with
   | some v => return ok ((thyroidAxisFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.tsh_action",x] => do
   match ← choose x ([("iodide_uptake", .iodideUptake), ("hormone_synthesis", .hormoneSynthesis), ("hormone_release", .hormoneRelease), ("follicular_growth", .follicularGrowth)] : List (String × ThyroidTshActionCase)) with
   | some v => return ok ((thyroidTshAction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.thyroid.iodine_autoregulation",x] => do
   match ← choose x ([("acute_excess_iodide", .acuteExcessIodide), ("adapted_escape", .adaptedEscape)] : List (String × ThyroidIodineAutoregulationCase)) with
   | some v => return ok ((thyroidIodineAutoregulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.pth_feedback",x] => do
   match ← choose x ([("decrease", .decrease), ("increase", .increase)] : List (String × CalciumPthFeedbackCase)) with
   | some v => return ok ((calciumPthFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.pth_targets",x] => do
   match ← choose x ([("renal_calcium", .renalCalcium), ("renal_phosphate", .renalPhosphate), ("renal_1alpha_hydroxylase", .renal1AlphaHydroxylase), ("bone_resorption_signaling", .boneResorptionSignaling)] : List (String × CalciumPthTargetsCase)) with
   | some v => return ok ((calciumPthTargets v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.pth_bone_pattern",x] => do
   match ← choose x ([("sustained_signal", .sustainedSignal), ("intermittent_signal", .intermittentSignal)] : List (String × CalciumPthBonePatternCase)) with
   | some v => return ok ((calciumPthBonePattern v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.vitd_activation",x] => do
   match ← choose x ([("cutaneous_precursor", .cutaneousPrecursor), ("cholecalciferol", .cholecalciferol), ("25_hydroxyvitamin_d", .value25HydroxyvitaminD)] : List (String × CalciumVitdActivationCase)) with
   | some v => return ok ((calciumVitdActivation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.calcitriol_targets",x] => do
   match ← choose x ([("intestinal_calcium", .intestinalCalcium), ("intestinal_phosphate", .intestinalPhosphate), ("renal_calcium", .renalCalcium), ("bone", .bone)] : List (String × CalciumCalcitriolTargetsCase)) with
   | some v => return ok ((calciumCalcitriolTargets v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.calcitriol_feedback",x] => do
   match ← choose x ([("pth_increase", .pthIncrease), ("calcitriol_feedback_increase", .calcitriolFeedbackIncrease), ("low_calcium_related_signal", .lowCalciumRelatedSignal)] : List (String × CalciumCalcitriolFeedbackCase)) with
   | some v => return ok ((calciumCalcitriolFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.calcium.calcitonin",x] => do
   match ← choose x ([("calcium_increase", .calciumIncrease), ("calcitonin_increase", .calcitoninIncrease)] : List (String × CalciumCalcitoninCase)) with
   | some v => return ok ((calciumCalcitonin v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.zone",x] => do
   match ← choose x ([("glomerulosa", .glomerulosa), ("fasciculata", .fasciculata), ("reticularis", .reticularis), ("medulla", .medulla)] : List (String × AdrenalZoneCase)) with
   | some v => return ok ((adrenalZone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.steroid_synthesis",x] => do
   match ← choose x ([("mineralocorticoid", .mineralocorticoid), ("glucocorticoid", .glucocorticoid), ("androgen", .androgen)] : List (String × AdrenalSteroidSynthesisCase)) with
   | some v => return ok ((adrenalSteroidSynthesis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.cortisol_effect",x] => do
   match ← choose x ([("hepatic_glucose", .hepaticGlucose), ("peripheral_protein", .peripheralProtein), ("vascular", .vascular), ("immune", .immune), ("stress", .stress)] : List (String × AdrenalCortisolEffectCase)) with
   | some v => return ok ((adrenalCortisolEffect v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.hpa_feedback",x] => do
   match ← choose x ([("increase", .increase), ("decrease", .decrease)] : List (String × AdrenalHpaFeedbackCase)) with
   | some v => return ok ((adrenalHpaFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.aldosterone_action",x] => do
   match ← choose x ([("sodium_reabsorption", .sodiumReabsorption), ("potassium_secretion", .potassiumSecretion)] : List (String × AdrenalAldosteroneActionCase)) with
   | some v => return ok ((adrenalAldosteroneAction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.aldosterone_control",x] => do
   match ← choose x ([("angiotensin_ii_increase", .angiotensinIiIncrease), ("extracellular_potassium_increase", .extracellularPotassiumIncrease), ("acth_acute_signal", .acthAcuteSignal)] : List (String × AdrenalAldosteroneControlCase)) with
   | some v => return ok ((adrenalAldosteroneControl v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.medulla_activation",x] => do
   match ← choose x ([("sympathetic_preganglionic", .sympatheticPreganglionic), ("cortical_cortisol_signal", .corticalCortisolSignal)] : List (String × AdrenalMedullaActivationCase)) with
   | some v => return ok ((adrenalMedullaActivation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.adrenal.stress_comparison",x] => do
   match ← choose x ([("sympathoadrenal", .sympathoadrenal), ("hpa", .hpa)] : List (String × AdrenalStressComparisonCase)) with
   | some v => return ok ((adrenalStressComparison v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.cell_type",x] => do
   match ← choose x ([("alpha", .alpha), ("beta", .beta), ("delta", .delta), ("pp", .pp)] : List (String × IsletCellTypeCase)) with
   | some v => return ok ((isletCellType v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.insulin_processing",x] => do
   match ← choose x ([("preproinsulin", .preproinsulin), ("proinsulin", .proinsulin)] : List (String × IsletInsulinProcessingCase)) with
   | some v => return ok ((isletInsulinProcessing v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.insulin_signaling",x] => do
   match ← choose x ([("pi3k_akt", .pi3KAkt), ("mapk", .mapk)] : List (String × IsletInsulinSignalingCase)) with
   | some v => return ok ((isletInsulinSignaling v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.insulin_action",x] => do
   match ← choose x ([("muscle_glut4", .muscleGlut4), ("adipose_glut4", .adiposeGlut4), ("hepatic_gluconeogenesis", .hepaticGluconeogenesis), ("hepatic_glycogen_synthesis", .hepaticGlycogenSynthesis), ("adipose_lipolysis", .adiposeLipolysis), ("protein_synthesis", .proteinSynthesis)] : List (String × IsletInsulinActionCase)) with
   | some v => return ok ((isletInsulinAction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.beta_glucose_path",x] => do
   match ← choose x ([("glucose_metabolism", .glucoseMetabolism), ("atp_adp_ratio_increase", .atpAdpRatioIncrease), ("katp_closure", .katpClosure), ("potassium_efflux_decrease", .potassiumEffluxDecrease), ("membrane_depolarization", .membraneDepolarization), ("voltage_gated_calcium_channel_opening", .voltageGatedCalciumChannelOpening), ("calcium_influx", .calciumInflux)] : List (String × IsletBetaGlucosePathCase)) with
   | some v => return ok ((isletBetaGlucosePath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.biphasic",x] => do
   match ← choose x ([("first", .first), ("second", .second)] : List (String × IsletBiphasicCase)) with
   | some v => return ok ((isletBiphasic v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.insulin_regulation",x] => do
   match ← choose x ([("glucose_increase", .glucoseIncrease), ("amino_acid_signal", .aminoAcidSignal), ("incretin_with_glucose", .incretinWithGlucose), ("somatostatin", .somatostatin), ("alpha2_adrenergic", .alpha2Adrenergic), ("vagal_cholinergic", .vagalCholinergic)] : List (String × IsletInsulinRegulationCase)) with
   | some v => return ok ((isletInsulinRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.glucagon_action",x] => do
   match ← choose x ([("hepatic_glycogenolysis", .hepaticGlycogenolysis), ("hepatic_gluconeogenesis", .hepaticGluconeogenesis), ("hepatic_glycogen_synthesis", .hepaticGlycogenSynthesis)] : List (String × IsletGlucagonActionCase)) with
   | some v => return ok ((isletGlucagonAction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.glucagon_regulation",x] => do
   match ← choose x ([("glucose_signal_decrease", .glucoseSignalDecrease), ("glucose_signal_increase", .glucoseSignalIncrease), ("amino_acids", .aminoAcids), ("local_insulin_direct", .localInsulinDirect), ("somatostatin", .somatostatin), ("beta_adrenergic", .betaAdrenergic)] : List (String × IsletGlucagonRegulationCase)) with
   | some v => return ok ((isletGlucagonRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.glucose_hormone",x] => do
   match ← choose x ([("insulin", .insulin), ("glucagon", .glucagon), ("epinephrine", .epinephrine), ("glucocorticoid", .glucocorticoid)] : List (String × IsletGlucoseHormoneCase)) with
   | some v => return ok ((isletGlucoseHormone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.islet.secretion_feedback",x] => do
   match ← choose x ([("increase", .increase), ("decrease", .decrease)] : List (String × IsletSecretionFeedbackCase)) with
   | some v => return ok ((isletSecretionFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.tissue.eicosanoid_path",x] => do
   match ← choose x ([("membrane_phospholipid", .membranePhospholipid), ("arachidonic_acid_via_cox", .arachidonicAcidViaCox), ("pgh2_via_prostacyclin_synthase", .pgh2ViaProstacyclinSynthase), ("pgh2_via_thromboxane_synthase", .pgh2ViaThromboxaneSynthase), ("pgh2_via_other_synthases", .pgh2ViaOtherSynthases)] : List (String × TissueEicosanoidPathCase)) with
   | some v => return ok ((tissueEicosanoidPath v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.tissue.adipokines",x] => do
   match ← choose x ([("leptin", .leptin), ("adiponectin", .adiponectin)] : List (String × TissueAdipokinesCase)) with
   | some v => return ok ((tissueAdipokines v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.tissue.musculoskeletal",x] => do
   match ← choose x ([("myostatin", .myostatin), ("fgf23", .fgf23), ("osteocalcin", .osteocalcin)] : List (String × TissueMusculoskeletalCase)) with
   | some v => return ok ((tissueMusculoskeletal v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.tissue.organ_origin",x] => do
   match ← choose x ([("heart", .heart), ("liver", .liver), ("kidney", .kidney)] : List (String × TissueOrganOriginCase)) with
   | some v => return ok ((tissueOrganOrigin v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["endocrine.general.binding_partition",guard,total_arbitrary_units,bound_basis_points] => do
   match ← parseBoolInput guard, ← parseIntInput total_arbitrary_units, ← parseIntInput bound_basis_points with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 ∨ b>10000 then return statusJson "invalid_input"
     else
       let (x,y) := partitionNumerator a b
       return ok [("bound_numerator",toString x),("free_numerator",toString y),("denominator","10000"),("unit",q "arbitrary_units")]
   | _,_,_ => return statusJson "missing_input"
 | ["endocrine.general.signal_gain",guard,input_count,output_count] => do
   match ← parseBoolInput guard, ← parseIntInput input_count, ← parseIntInput output_count with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a≤0 ∨ b<0 then return statusJson "invalid_input"
     else
       return frac (gainNumerator b) a "dimensionless"
   | _,_,_ => return statusJson "missing_input"
 | ["endocrine.thyroid.nis_stoichiometry",guard,cycles] => do
   match ← parseBoolInput guard, ← parseIntInput cycles with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (na,i,charge) := nisCounts a
       return ok [("sodium_count",toString na),("iodide_count",toString i),("net_positive_elementary_charges",toString charge)]
   | _,_ => return statusJson "missing_input"
 | ["endocrine.thyroid.iodine_bookkeeping",guard,t3_count,t4_count] => do
   match ← parseBoolInput guard, ← parseIntInput t3_count, ← parseIntInput t4_count with
   | some false,_,_ => return statusJson "outside_model"
   | some true,some a,some b =>
     if a<0 ∨ b<0 then return statusJson "invalid_input"
     else
       return ok [("iodine_atom_count",toString (iodineAtoms a b))]
   | _,_,_ => return statusJson "missing_input"
 | ["endocrine.islet.c_peptide_count",guard,proinsulin_count] => do
   match ← parseBoolInput guard, ← parseIntInput proinsulin_count with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (i,c) := processedCounts a
       return ok [("insulin_molecules",toString i),("c_peptide_molecules",toString c)]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown endocrine rule or wrong argument count"
end EndocrineCli
