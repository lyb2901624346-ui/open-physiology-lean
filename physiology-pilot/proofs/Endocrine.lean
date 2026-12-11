import Std
namespace Endocrine

-- Source-linked educational encodings. Proofs are about these models, not clinical truth.

inductive GeneralCommunicationCase where | endocrine | neuroendocrine | paracrine | autocrine | intracrine deriving DecidableEq, Repr
def generalCommunication : GeneralCommunicationCase → List (String × String)
  | .endocrine => [("destination", "distant_target_via_blood")]
  | .neuroendocrine => [("destination", "neural_secretory_output_to_body_fluid")]
  | .paracrine => [("destination", "neighboring_cells")]
  | .autocrine => [("destination", "same_cell_type_or_secreting_cell")]
  | .intracrine => [("destination", "within_producing_cell")]
theorem generalCommunicationEndocrine : generalCommunication .endocrine = [("destination", "distant_target_via_blood")] := rfl
theorem generalCommunicationNeuroendocrine : generalCommunication .neuroendocrine = [("destination", "neural_secretory_output_to_body_fluid")] := rfl
theorem generalCommunicationParacrine : generalCommunication .paracrine = [("destination", "neighboring_cells")] := rfl
theorem generalCommunicationAutocrine : generalCommunication .autocrine = [("destination", "same_cell_type_or_secreting_cell")] := rfl
theorem generalCommunicationIntracrine : generalCommunication .intracrine = [("destination", "within_producing_cell")] := rfl

inductive GeneralHormoneOriginCase where | trh | crh | gnrh | ghrh | somatostatin | dopamine | vasopressin | oxytocin | tsh | fsh | lh | acth | gh | prl | melatonin | t3T4 | calcitonin | pth | insulin | glucagon | cortisol | aldosterone | epinephrineNe | testosterone | estradiol | progesterone | anp | igf1 | calcitriol | epo | leptin | prostaglandin deriving DecidableEq, Repr
def generalHormoneOrigin : GeneralHormoneOriginCase → List (String × String)
  | .trh => [("principal_source", "hypothalamus"), ("chemical_class", "peptide")]
  | .crh => [("principal_source", "hypothalamus"), ("chemical_class", "peptide")]
  | .gnrh => [("principal_source", "hypothalamus"), ("chemical_class", "peptide")]
  | .ghrh => [("principal_source", "hypothalamus"), ("chemical_class", "peptide")]
  | .somatostatin => [("principal_source", "hypothalamus_and_other_tissues"), ("chemical_class", "peptide")]
  | .dopamine => [("principal_source", "hypothalamus_and_other_neurons"), ("chemical_class", "amine")]
  | .vasopressin => [("principal_source", "hypothalamus_released_from_neurohypophysis"), ("chemical_class", "peptide")]
  | .oxytocin => [("principal_source", "hypothalamus_released_from_neurohypophysis"), ("chemical_class", "peptide")]
  | .tsh => [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")]
  | .fsh => [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")]
  | .lh => [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")]
  | .acth => [("principal_source", "anterior_pituitary"), ("chemical_class", "peptide")]
  | .gh => [("principal_source", "anterior_pituitary"), ("chemical_class", "protein")]
  | .prl => [("principal_source", "anterior_pituitary"), ("chemical_class", "protein")]
  | .melatonin => [("principal_source", "pineal"), ("chemical_class", "amine")]
  | .t3T4 => [("principal_source", "thyroid_follicular_system"), ("chemical_class", "iodinated_amino_acid_derivatives")]
  | .calcitonin => [("principal_source", "thyroid_c_cells"), ("chemical_class", "peptide")]
  | .pth => [("principal_source", "parathyroid_chief_cells"), ("chemical_class", "peptide")]
  | .insulin => [("principal_source", "pancreatic_beta_cells"), ("chemical_class", "peptide_protein")]
  | .glucagon => [("principal_source", "pancreatic_alpha_cells"), ("chemical_class", "peptide")]
  | .cortisol => [("principal_source", "adrenal_cortex"), ("chemical_class", "steroid")]
  | .aldosterone => [("principal_source", "adrenal_cortex"), ("chemical_class", "steroid")]
  | .epinephrineNe => [("principal_source", "adrenal_medulla"), ("chemical_class", "amine")]
  | .testosterone => [("principal_source", "testicular_leydig_cells"), ("chemical_class", "steroid")]
  | .estradiol => [("principal_source", "ovarian_follicular_system"), ("chemical_class", "steroid")]
  | .progesterone => [("principal_source", "corpus_luteum"), ("chemical_class", "steroid")]
  | .anp => [("principal_source", "cardiac_atrial_myocytes"), ("chemical_class", "peptide")]
  | .igf1 => [("principal_source", "liver_and_other_tissues"), ("chemical_class", "peptide_protein")]
  | .calcitriol => [("principal_source", "kidney_activation"), ("chemical_class", "secosteroid")]
  | .epo => [("principal_source", "kidney_mainly"), ("chemical_class", "glycoprotein")]
  | .leptin => [("principal_source", "adipose_tissue"), ("chemical_class", "protein")]
  | .prostaglandin => [("principal_source", "many_tissues"), ("chemical_class", "fatty_acid_derivative")]
theorem generalHormoneOriginTrh : generalHormoneOrigin .trh = [("principal_source", "hypothalamus"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginCrh : generalHormoneOrigin .crh = [("principal_source", "hypothalamus"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginGnrh : generalHormoneOrigin .gnrh = [("principal_source", "hypothalamus"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginGhrh : generalHormoneOrigin .ghrh = [("principal_source", "hypothalamus"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginSomatostatin : generalHormoneOrigin .somatostatin = [("principal_source", "hypothalamus_and_other_tissues"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginDopamine : generalHormoneOrigin .dopamine = [("principal_source", "hypothalamus_and_other_neurons"), ("chemical_class", "amine")] := rfl
theorem generalHormoneOriginVasopressin : generalHormoneOrigin .vasopressin = [("principal_source", "hypothalamus_released_from_neurohypophysis"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginOxytocin : generalHormoneOrigin .oxytocin = [("principal_source", "hypothalamus_released_from_neurohypophysis"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginTsh : generalHormoneOrigin .tsh = [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")] := rfl
theorem generalHormoneOriginFsh : generalHormoneOrigin .fsh = [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")] := rfl
theorem generalHormoneOriginLh : generalHormoneOrigin .lh = [("principal_source", "anterior_pituitary"), ("chemical_class", "glycoprotein")] := rfl
theorem generalHormoneOriginActh : generalHormoneOrigin .acth = [("principal_source", "anterior_pituitary"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginGh : generalHormoneOrigin .gh = [("principal_source", "anterior_pituitary"), ("chemical_class", "protein")] := rfl
theorem generalHormoneOriginPrl : generalHormoneOrigin .prl = [("principal_source", "anterior_pituitary"), ("chemical_class", "protein")] := rfl
theorem generalHormoneOriginMelatonin : generalHormoneOrigin .melatonin = [("principal_source", "pineal"), ("chemical_class", "amine")] := rfl
theorem generalHormoneOriginT3T4 : generalHormoneOrigin .t3T4 = [("principal_source", "thyroid_follicular_system"), ("chemical_class", "iodinated_amino_acid_derivatives")] := rfl
theorem generalHormoneOriginCalcitonin : generalHormoneOrigin .calcitonin = [("principal_source", "thyroid_c_cells"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginPth : generalHormoneOrigin .pth = [("principal_source", "parathyroid_chief_cells"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginInsulin : generalHormoneOrigin .insulin = [("principal_source", "pancreatic_beta_cells"), ("chemical_class", "peptide_protein")] := rfl
theorem generalHormoneOriginGlucagon : generalHormoneOrigin .glucagon = [("principal_source", "pancreatic_alpha_cells"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginCortisol : generalHormoneOrigin .cortisol = [("principal_source", "adrenal_cortex"), ("chemical_class", "steroid")] := rfl
theorem generalHormoneOriginAldosterone : generalHormoneOrigin .aldosterone = [("principal_source", "adrenal_cortex"), ("chemical_class", "steroid")] := rfl
theorem generalHormoneOriginEpinephrineNe : generalHormoneOrigin .epinephrineNe = [("principal_source", "adrenal_medulla"), ("chemical_class", "amine")] := rfl
theorem generalHormoneOriginTestosterone : generalHormoneOrigin .testosterone = [("principal_source", "testicular_leydig_cells"), ("chemical_class", "steroid")] := rfl
theorem generalHormoneOriginEstradiol : generalHormoneOrigin .estradiol = [("principal_source", "ovarian_follicular_system"), ("chemical_class", "steroid")] := rfl
theorem generalHormoneOriginProgesterone : generalHormoneOrigin .progesterone = [("principal_source", "corpus_luteum"), ("chemical_class", "steroid")] := rfl
theorem generalHormoneOriginAnp : generalHormoneOrigin .anp = [("principal_source", "cardiac_atrial_myocytes"), ("chemical_class", "peptide")] := rfl
theorem generalHormoneOriginIgf1 : generalHormoneOrigin .igf1 = [("principal_source", "liver_and_other_tissues"), ("chemical_class", "peptide_protein")] := rfl
theorem generalHormoneOriginCalcitriol : generalHormoneOrigin .calcitriol = [("principal_source", "kidney_activation"), ("chemical_class", "secosteroid")] := rfl
theorem generalHormoneOriginEpo : generalHormoneOrigin .epo = [("principal_source", "kidney_mainly"), ("chemical_class", "glycoprotein")] := rfl
theorem generalHormoneOriginLeptin : generalHormoneOrigin .leptin = [("principal_source", "adipose_tissue"), ("chemical_class", "protein")] := rfl
theorem generalHormoneOriginProstaglandin : generalHormoneOrigin .prostaglandin = [("principal_source", "many_tissues"), ("chemical_class", "fatty_acid_derivative")] := rfl

inductive GeneralChemicalClassCase where | catecholamine | thyroidHormone | melatonin | peptideProtein | steroid | eicosanoid deriving DecidableEq, Repr
def generalChemicalClass : GeneralChemicalClassCase → List (String × String)
  | .catecholamine => [("representative_precursor", "tyrosine")]
  | .thyroidHormone => [("representative_precursor", "iodinated_tyrosyl_residues_in_thyroglobulin")]
  | .melatonin => [("representative_precursor", "tryptophan_derivative")]
  | .peptideProtein => [("representative_precursor", "translated_polypeptide_precursor")]
  | .steroid => [("representative_precursor", "cholesterol")]
  | .eicosanoid => [("representative_precursor", "polyunsaturated_fatty_acid")]
theorem generalChemicalClassCatecholamine : generalChemicalClass .catecholamine = [("representative_precursor", "tyrosine")] := rfl
theorem generalChemicalClassThyroidHormone : generalChemicalClass .thyroidHormone = [("representative_precursor", "iodinated_tyrosyl_residues_in_thyroglobulin")] := rfl
theorem generalChemicalClassMelatonin : generalChemicalClass .melatonin = [("representative_precursor", "tryptophan_derivative")] := rfl
theorem generalChemicalClassPeptideProtein : generalChemicalClass .peptideProtein = [("representative_precursor", "translated_polypeptide_precursor")] := rfl
theorem generalChemicalClassSteroid : generalChemicalClass .steroid = [("representative_precursor", "cholesterol")] := rfl
theorem generalChemicalClassEicosanoid : generalChemicalClass .eicosanoid = [("representative_precursor", "polyunsaturated_fatty_acid")] := rfl

inductive GeneralReceptorLocationCase where | peptideProtein | catecholamine | steroid | thyroid | calcitriol deriving DecidableEq, Repr
def generalReceptorLocation : GeneralReceptorLocationCase → List (String × String)
  | .peptideProtein => [("canonical_location", "cell_membrane")]
  | .catecholamine => [("canonical_location", "cell_membrane")]
  | .steroid => [("canonical_location", "intracellular_nuclear")]
  | .thyroid => [("canonical_location", "intracellular_nuclear")]
  | .calcitriol => [("canonical_location", "intracellular_nuclear")]
theorem generalReceptorLocationPeptideProtein : generalReceptorLocation .peptideProtein = [("canonical_location", "cell_membrane")] := rfl
theorem generalReceptorLocationCatecholamine : generalReceptorLocation .catecholamine = [("canonical_location", "cell_membrane")] := rfl
theorem generalReceptorLocationSteroid : generalReceptorLocation .steroid = [("canonical_location", "intracellular_nuclear")] := rfl
theorem generalReceptorLocationThyroid : generalReceptorLocation .thyroid = [("canonical_location", "intracellular_nuclear")] := rfl
theorem generalReceptorLocationCalcitriol : generalReceptorLocation .calcitriol = [("canonical_location", "intracellular_nuclear")] := rfl

inductive GeneralReceptorSignalCase where | tshReceptor | acthMc2R | glucagonReceptor | vasopressinV2 | vasopressinV1A | oxytocinReceptor | gnrhReceptor | trhReceptor | dopamineD2 | somatostatinReceptor | angiotensinAt1 | insulinReceptor | igf1Receptor | ghReceptor | prlReceptor | epoReceptor | leptinLongReceptor | anpNprA | nitricOxideSolubleGc | cortisolGr | aldosteroneMr | thyroidTr | calcitriolVdr deriving DecidableEq, Repr
def generalReceptorSignal : GeneralReceptorSignalCase → List (String × String)
  | .tshReceptor => [("signal_class", "gpcr_gs"), ("effector", "ac_camp")]
  | .acthMc2R => [("signal_class", "gpcr_gs"), ("effector", "ac_camp")]
  | .glucagonReceptor => [("signal_class", "gpcr_gs"), ("effector", "ac_camp")]
  | .vasopressinV2 => [("signal_class", "gpcr_gs"), ("effector", "ac_camp")]
  | .vasopressinV1A => [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")]
  | .oxytocinReceptor => [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")]
  | .gnrhReceptor => [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")]
  | .trhReceptor => [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")]
  | .dopamineD2 => [("signal_class", "gpcr_gi_o"), ("effector", "ac_inhibition")]
  | .somatostatinReceptor => [("signal_class", "gpcr_gi_o"), ("effector", "ac_inhibition")]
  | .angiotensinAt1 => [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")]
  | .insulinReceptor => [("signal_class", "intrinsic_rtk"), ("effector", "irs_pi3k_akt")]
  | .igf1Receptor => [("signal_class", "intrinsic_rtk"), ("effector", "tyrosine_phosphorylation")]
  | .ghReceptor => [("signal_class", "kinase_associated"), ("effector", "jak_stat")]
  | .prlReceptor => [("signal_class", "kinase_associated"), ("effector", "jak_stat")]
  | .epoReceptor => [("signal_class", "kinase_associated"), ("effector", "jak_stat")]
  | .leptinLongReceptor => [("signal_class", "kinase_associated"), ("effector", "jak_stat")]
  | .anpNprA => [("signal_class", "membrane_guanylyl_cyclase"), ("effector", "cgmp")]
  | .nitricOxideSolubleGc => [("signal_class", "soluble_guanylyl_cyclase"), ("effector", "cgmp")]
  | .cortisolGr => [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")]
  | .aldosteroneMr => [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")]
  | .thyroidTr => [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")]
  | .calcitriolVdr => [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")]
theorem generalReceptorSignalTshReceptor : generalReceptorSignal .tshReceptor = [("signal_class", "gpcr_gs"), ("effector", "ac_camp")] := rfl
theorem generalReceptorSignalActhMc2R : generalReceptorSignal .acthMc2R = [("signal_class", "gpcr_gs"), ("effector", "ac_camp")] := rfl
theorem generalReceptorSignalGlucagonReceptor : generalReceptorSignal .glucagonReceptor = [("signal_class", "gpcr_gs"), ("effector", "ac_camp")] := rfl
theorem generalReceptorSignalVasopressinV2 : generalReceptorSignal .vasopressinV2 = [("signal_class", "gpcr_gs"), ("effector", "ac_camp")] := rfl
theorem generalReceptorSignalVasopressinV1A : generalReceptorSignal .vasopressinV1A = [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")] := rfl
theorem generalReceptorSignalOxytocinReceptor : generalReceptorSignal .oxytocinReceptor = [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")] := rfl
theorem generalReceptorSignalGnrhReceptor : generalReceptorSignal .gnrhReceptor = [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")] := rfl
theorem generalReceptorSignalTrhReceptor : generalReceptorSignal .trhReceptor = [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")] := rfl
theorem generalReceptorSignalDopamineD2 : generalReceptorSignal .dopamineD2 = [("signal_class", "gpcr_gi_o"), ("effector", "ac_inhibition")] := rfl
theorem generalReceptorSignalSomatostatinReceptor : generalReceptorSignal .somatostatinReceptor = [("signal_class", "gpcr_gi_o"), ("effector", "ac_inhibition")] := rfl
theorem generalReceptorSignalAngiotensinAt1 : generalReceptorSignal .angiotensinAt1 = [("signal_class", "gpcr_gq"), ("effector", "plc_ip3_dag")] := rfl
theorem generalReceptorSignalInsulinReceptor : generalReceptorSignal .insulinReceptor = [("signal_class", "intrinsic_rtk"), ("effector", "irs_pi3k_akt")] := rfl
theorem generalReceptorSignalIgf1Receptor : generalReceptorSignal .igf1Receptor = [("signal_class", "intrinsic_rtk"), ("effector", "tyrosine_phosphorylation")] := rfl
theorem generalReceptorSignalGhReceptor : generalReceptorSignal .ghReceptor = [("signal_class", "kinase_associated"), ("effector", "jak_stat")] := rfl
theorem generalReceptorSignalPrlReceptor : generalReceptorSignal .prlReceptor = [("signal_class", "kinase_associated"), ("effector", "jak_stat")] := rfl
theorem generalReceptorSignalEpoReceptor : generalReceptorSignal .epoReceptor = [("signal_class", "kinase_associated"), ("effector", "jak_stat")] := rfl
theorem generalReceptorSignalLeptinLongReceptor : generalReceptorSignal .leptinLongReceptor = [("signal_class", "kinase_associated"), ("effector", "jak_stat")] := rfl
theorem generalReceptorSignalAnpNprA : generalReceptorSignal .anpNprA = [("signal_class", "membrane_guanylyl_cyclase"), ("effector", "cgmp")] := rfl
theorem generalReceptorSignalNitricOxideSolubleGc : generalReceptorSignal .nitricOxideSolubleGc = [("signal_class", "soluble_guanylyl_cyclase"), ("effector", "cgmp")] := rfl
theorem generalReceptorSignalCortisolGr : generalReceptorSignal .cortisolGr = [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")] := rfl
theorem generalReceptorSignalAldosteroneMr : generalReceptorSignal .aldosteroneMr = [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")] := rfl
theorem generalReceptorSignalThyroidTr : generalReceptorSignal .thyroidTr = [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")] := rfl
theorem generalReceptorSignalCalcitriolVdr : generalReceptorSignal .calcitriolVdr = [("signal_class", "nuclear_receptor"), ("effector", "gene_regulation")] := rfl

inductive GeneralGproteinCase where | gs | gi | gq deriving DecidableEq, Repr
def generalGprotein : GeneralGproteinCase → List (String × String)
  | .gs => [("target", "adenylyl_cyclase"), ("messenger_tendency", "camp_increase")]
  | .gi => [("target", "adenylyl_cyclase"), ("messenger_tendency", "camp_decrease")]
  | .gq => [("target", "phospholipase_c"), ("messenger_tendency", "ip3_dag_increase")]
theorem generalGproteinGs : generalGprotein .gs = [("target", "adenylyl_cyclase"), ("messenger_tendency", "camp_increase")] := rfl
theorem generalGproteinGi : generalGprotein .gi = [("target", "adenylyl_cyclase"), ("messenger_tendency", "camp_decrease")] := rfl
theorem generalGproteinGq : generalGprotein .gq = [("target", "phospholipase_c"), ("messenger_tendency", "ip3_dag_increase")] := rfl

inductive GeneralNuclearPathCase where | ligandAccess | receptorActivation | responseElementChange | transcriptionChange deriving DecidableEq, Repr
def generalNuclearPath : GeneralNuclearPathCase → List (String × String)
  | .ligandAccess => [("next_event", "receptor_binding_or_activation")]
  | .receptorActivation => [("next_event", "response_element_coregulator_change")]
  | .responseElementChange => [("next_event", "transcription_change")]
  | .transcriptionChange => [("next_event", "protein_expression_change")]
theorem generalNuclearPathLigandAccess : generalNuclearPath .ligandAccess = [("next_event", "receptor_binding_or_activation")] := rfl
theorem generalNuclearPathReceptorActivation : generalNuclearPath .receptorActivation = [("next_event", "response_element_coregulator_change")] := rfl
theorem generalNuclearPathResponseElementChange : generalNuclearPath .responseElementChange = [("next_event", "transcription_change")] := rfl
theorem generalNuclearPathTranscriptionChange : generalNuclearPath .transcriptionChange = [("next_event", "protein_expression_change")] := rfl

inductive GeneralInteractionCase where | synergy | antagonism | permissive | competition deriving DecidableEq, Repr
def generalInteraction : GeneralInteractionCase → List (String × String)
  | .synergy => [("meaning", "combined_effect_exceeds_additive_reference")]
  | .antagonism => [("meaning", "opposing_effects")]
  | .permissive => [("meaning", "enables_full_response_to_other_signal")]
  | .competition => [("meaning", "shared_binding_site_competition")]
theorem generalInteractionSynergy : generalInteraction .synergy = [("meaning", "combined_effect_exceeds_additive_reference")] := rfl
theorem generalInteractionAntagonism : generalInteraction .antagonism = [("meaning", "opposing_effects")] := rfl
theorem generalInteractionPermissive : generalInteraction .permissive = [("meaning", "enables_full_response_to_other_signal")] := rfl
theorem generalInteractionCompetition : generalInteraction .competition = [("meaning", "shared_binding_site_competition")] := rfl

inductive GeneralFeedbackScopeCase where | long | short | ultrashort | positive deriving DecidableEq, Repr
def generalFeedbackScope : GeneralFeedbackScopeCase → List (String × String)
  | .long => [("canonical_return_path", "target_hormone_to_hypothalamus_and_pituitary")]
  | .short => [("canonical_return_path", "pituitary_hormone_to_hypothalamus")]
  | .ultrashort => [("canonical_return_path", "hypothalamic_signal_to_own_controller")]
  | .positive => [("canonical_return_path", "response_reinforces_upstream_signal")]
theorem generalFeedbackScopeLong : generalFeedbackScope .long = [("canonical_return_path", "target_hormone_to_hypothalamus_and_pituitary")] := rfl
theorem generalFeedbackScopeShort : generalFeedbackScope .short = [("canonical_return_path", "pituitary_hormone_to_hypothalamus")] := rfl
theorem generalFeedbackScopeUltrashort : generalFeedbackScope .ultrashort = [("canonical_return_path", "hypothalamic_signal_to_own_controller")] := rfl
theorem generalFeedbackScopePositive : generalFeedbackScope .positive = [("canonical_return_path", "response_reinforces_upstream_signal")] := rfl

inductive PituitaryRouteCase where | anterior | posterior deriving DecidableEq, Repr
def pituitaryRoute : PituitaryRouteCase → List (String × String)
  | .anterior => [("route", "portal_vascular_system"), ("release_site", "anterior_pituitary_cells")]
  | .posterior => [("route", "hypothalamo_neurohypophyseal_axons"), ("release_site", "neurohypophyseal_terminals")]
theorem pituitaryRouteAnterior : pituitaryRoute .anterior = [("route", "portal_vascular_system"), ("release_site", "anterior_pituitary_cells")] := rfl
theorem pituitaryRoutePosterior : pituitaryRoute .posterior = [("route", "hypothalamo_neurohypophyseal_axons"), ("release_site", "neurohypophyseal_terminals")] := rfl

inductive PituitaryHypothalamicControlCase where | trh | crh | pulsatileGnrh | ghrh | somatostatin | dopamine deriving DecidableEq, Repr
def pituitaryHypothalamicControl : PituitaryHypothalamicControlCase → List (String × String)
  | .trh => [("pituitary_target", "tsh"), ("secretion_tendency", "increase")]
  | .crh => [("pituitary_target", "acth"), ("secretion_tendency", "increase")]
  | .pulsatileGnrh => [("pituitary_target", "fsh_lh"), ("secretion_tendency", "increase")]
  | .ghrh => [("pituitary_target", "gh"), ("secretion_tendency", "increase")]
  | .somatostatin => [("pituitary_target", "gh"), ("secretion_tendency", "decrease")]
  | .dopamine => [("pituitary_target", "prl"), ("secretion_tendency", "decrease")]
theorem pituitaryHypothalamicControlTrh : pituitaryHypothalamicControl .trh = [("pituitary_target", "tsh"), ("secretion_tendency", "increase")] := rfl
theorem pituitaryHypothalamicControlCrh : pituitaryHypothalamicControl .crh = [("pituitary_target", "acth"), ("secretion_tendency", "increase")] := rfl
theorem pituitaryHypothalamicControlPulsatileGnrh : pituitaryHypothalamicControl .pulsatileGnrh = [("pituitary_target", "fsh_lh"), ("secretion_tendency", "increase")] := rfl
theorem pituitaryHypothalamicControlGhrh : pituitaryHypothalamicControl .ghrh = [("pituitary_target", "gh"), ("secretion_tendency", "increase")] := rfl
theorem pituitaryHypothalamicControlSomatostatin : pituitaryHypothalamicControl .somatostatin = [("pituitary_target", "gh"), ("secretion_tendency", "decrease")] := rfl
theorem pituitaryHypothalamicControlDopamine : pituitaryHypothalamicControl .dopamine = [("pituitary_target", "prl"), ("secretion_tendency", "decrease")] := rfl

inductive PituitaryAnteriorCellCase where | somatotroph | lactotroph | thyrotroph | corticotroph | gonadotroph deriving DecidableEq, Repr
def pituitaryAnteriorCell : PituitaryAnteriorCellCase → List (String × String)
  | .somatotroph => [("hormone", "gh")]
  | .lactotroph => [("hormone", "prl")]
  | .thyrotroph => [("hormone", "tsh")]
  | .corticotroph => [("hormone", "acth")]
  | .gonadotroph => [("hormone", "fsh_lh")]
theorem pituitaryAnteriorCellSomatotroph : pituitaryAnteriorCell .somatotroph = [("hormone", "gh")] := rfl
theorem pituitaryAnteriorCellLactotroph : pituitaryAnteriorCell .lactotroph = [("hormone", "prl")] := rfl
theorem pituitaryAnteriorCellThyrotroph : pituitaryAnteriorCell .thyrotroph = [("hormone", "tsh")] := rfl
theorem pituitaryAnteriorCellCorticotroph : pituitaryAnteriorCell .corticotroph = [("hormone", "acth")] := rfl
theorem pituitaryAnteriorCellGonadotroph : pituitaryAnteriorCell .gonadotroph = [("hormone", "fsh_lh")] := rfl

inductive PituitaryAxisCase where | hpt | hpa | hpg | ghIgf deriving DecidableEq, Repr
def pituitaryAxis : PituitaryAxisCase → List (String × String)
  | .hpt => [("hypothalamus", "trh"), ("pituitary", "tsh"), ("target_output", "thyroid_hormones")]
  | .hpa => [("hypothalamus", "crh"), ("pituitary", "acth"), ("target_output", "cortisol")]
  | .hpg => [("hypothalamus", "pulsatile_gnrh"), ("pituitary", "fsh_lh"), ("target_output", "gonadal_hormones")]
  | .ghIgf => [("hypothalamus", "ghrh"), ("pituitary", "gh"), ("target_output", "igf1")]
theorem pituitaryAxisHpt : pituitaryAxis .hpt = [("hypothalamus", "trh"), ("pituitary", "tsh"), ("target_output", "thyroid_hormones")] := rfl
theorem pituitaryAxisHpa : pituitaryAxis .hpa = [("hypothalamus", "crh"), ("pituitary", "acth"), ("target_output", "cortisol")] := rfl
theorem pituitaryAxisHpg : pituitaryAxis .hpg = [("hypothalamus", "pulsatile_gnrh"), ("pituitary", "fsh_lh"), ("target_output", "gonadal_hormones")] := rfl
theorem pituitaryAxisGhIgf : pituitaryAxis .ghIgf = [("hypothalamus", "ghrh"), ("pituitary", "gh"), ("target_output", "igf1")] := rfl

inductive PituitaryGhActionCase where | direct | indirect deriving DecidableEq, Repr
def pituitaryGhAction : PituitaryGhActionCase → List (String × String)
  | .direct => [("principal_mechanism", "ghr_jak_stat_and_metabolic_regulation")]
  | .indirect => [("principal_mechanism", "igf1_mediated_growth_signals")]
theorem pituitaryGhActionDirect : pituitaryGhAction .direct = [("principal_mechanism", "ghr_jak_stat_and_metabolic_regulation")] := rfl
theorem pituitaryGhActionIndirect : pituitaryGhAction .indirect = [("principal_mechanism", "igf1_mediated_growth_signals")] := rfl

inductive PituitaryGhRegulationCase where | ghrh | somatostatin | igf1NegativeFeedback | slowWaveSleep deriving DecidableEq, Repr
def pituitaryGhRegulation : PituitaryGhRegulationCase → List (String × String)
  | .ghrh => [("gh_tendency", "increase")]
  | .somatostatin => [("gh_tendency", "decrease")]
  | .igf1NegativeFeedback => [("gh_tendency", "decrease")]
  | .slowWaveSleep => [("gh_tendency", "often_increase")]
theorem pituitaryGhRegulationGhrh : pituitaryGhRegulation .ghrh = [("gh_tendency", "increase")] := rfl
theorem pituitaryGhRegulationSomatostatin : pituitaryGhRegulation .somatostatin = [("gh_tendency", "decrease")] := rfl
theorem pituitaryGhRegulationIgf1NegativeFeedback : pituitaryGhRegulation .igf1NegativeFeedback = [("gh_tendency", "decrease")] := rfl
theorem pituitaryGhRegulationSlowWaveSleep : pituitaryGhRegulation .slowWaveSleep = [("gh_tendency", "often_increase")] := rfl

inductive PituitaryPrlRegulationCase where | dopamineIncreased | dopaminergicInhibitionReduced | sucklingReflex deriving DecidableEq, Repr
def pituitaryPrlRegulation : PituitaryPrlRegulationCase → List (String × String)
  | .dopamineIncreased => [("prl_tendency", "decrease")]
  | .dopaminergicInhibitionReduced => [("prl_tendency", "increase")]
  | .sucklingReflex => [("prl_tendency", "increase")]
theorem pituitaryPrlRegulationDopamineIncreased : pituitaryPrlRegulation .dopamineIncreased = [("prl_tendency", "decrease")] := rfl
theorem pituitaryPrlRegulationDopaminergicInhibitionReduced : pituitaryPrlRegulation .dopaminergicInhibitionReduced = [("prl_tendency", "increase")] := rfl
theorem pituitaryPrlRegulationSucklingReflex : pituitaryPrlRegulation .sucklingReflex = [("prl_tendency", "increase")] := rfl

inductive PituitaryLactationCase where | prolactin | oxytocin deriving DecidableEq, Repr
def pituitaryLactation : PituitaryLactationCase → List (String × String)
  | .prolactin => [("principal_role", "milk_production")]
  | .oxytocin => [("principal_role", "milk_ejection")]
theorem pituitaryLactationProlactin : pituitaryLactation .prolactin = [("principal_role", "milk_production")] := rfl
theorem pituitaryLactationOxytocin : pituitaryLactation .oxytocin = [("principal_role", "milk_ejection")] := rfl

inductive PituitaryPosteriorHormoneCase where | vasopressin | oxytocin deriving DecidableEq, Repr
def pituitaryPosteriorHormone : PituitaryPosteriorHormoneCase → List (String × String)
  | .vasopressin => [("synthesis", "hypothalamic_magnocellular_neurons"), ("release", "posterior_pituitary_terminals")]
  | .oxytocin => [("synthesis", "hypothalamic_magnocellular_neurons"), ("release", "posterior_pituitary_terminals")]
theorem pituitaryPosteriorHormoneVasopressin : pituitaryPosteriorHormone .vasopressin = [("synthesis", "hypothalamic_magnocellular_neurons"), ("release", "posterior_pituitary_terminals")] := rfl
theorem pituitaryPosteriorHormoneOxytocin : pituitaryPosteriorHormone .oxytocin = [("synthesis", "hypothalamic_magnocellular_neurons"), ("release", "posterior_pituitary_terminals")] := rfl

inductive PituitaryVpReceptorCase where | v2 | v1A deriving DecidableEq, Repr
def pituitaryVpReceptor : PituitaryVpReceptorCase → List (String × String)
  | .v2 => [("target", "collecting_duct_principal_cell"), ("principal_action", "aqp2_membrane_insertion_water_permeability_increase")]
  | .v1A => [("target", "vascular_smooth_muscle"), ("principal_action", "contraction")]
theorem pituitaryVpReceptorV2 : pituitaryVpReceptor .v2 = [("target", "collecting_duct_principal_cell"), ("principal_action", "aqp2_membrane_insertion_water_permeability_increase")] := rfl
theorem pituitaryVpReceptorV1A : pituitaryVpReceptor .v1A = [("target", "vascular_smooth_muscle"), ("principal_action", "contraction")] := rfl

inductive PituitaryVpRegulationCase where | effectiveOsmolalityIncrease | effectiveOsmolalityDecrease | effectiveCirculatingVolumeDecrease deriving DecidableEq, Repr
def pituitaryVpRegulation : PituitaryVpRegulationCase → List (String × String)
  | .effectiveOsmolalityIncrease => [("vp_tendency", "increase")]
  | .effectiveOsmolalityDecrease => [("vp_tendency", "decrease")]
  | .effectiveCirculatingVolumeDecrease => [("vp_tendency", "increase")]
theorem pituitaryVpRegulationEffectiveOsmolalityIncrease : pituitaryVpRegulation .effectiveOsmolalityIncrease = [("vp_tendency", "increase")] := rfl
theorem pituitaryVpRegulationEffectiveOsmolalityDecrease : pituitaryVpRegulation .effectiveOsmolalityDecrease = [("vp_tendency", "decrease")] := rfl
theorem pituitaryVpRegulationEffectiveCirculatingVolumeDecrease : pituitaryVpRegulation .effectiveCirculatingVolumeDecrease = [("vp_tendency", "increase")] := rfl

inductive PituitaryOtReflexCase where | cervicalStretchInLabor | sucklingRelatedInput deriving DecidableEq, Repr
def pituitaryOtReflex : PituitaryOtReflexCase → List (String × String)
  | .cervicalStretchInLabor => [("associated_response", "oxytocin_release_and_contraction")]
  | .sucklingRelatedInput => [("associated_response", "oxytocin_release_and_milk_ejection")]
theorem pituitaryOtReflexCervicalStretchInLabor : pituitaryOtReflex .cervicalStretchInLabor = [("associated_response", "oxytocin_release_and_contraction")] := rfl
theorem pituitaryOtReflexSucklingRelatedInput : pituitaryOtReflex .sucklingRelatedInput = [("associated_response", "oxytocin_release_and_milk_ejection")] := rfl

inductive PinealMelatoninCase where | biologicalDarkPhase | biologicalLightPhase deriving DecidableEq, Repr
def pinealMelatonin : PinealMelatoninCase → List (String × String)
  | .biologicalDarkPhase => [("tendency", "relatively_high")]
  | .biologicalLightPhase => [("tendency", "relatively_low")]
theorem pinealMelatoninBiologicalDarkPhase : pinealMelatonin .biologicalDarkPhase = [("tendency", "relatively_high")] := rfl
theorem pinealMelatoninBiologicalLightPhase : pinealMelatonin .biologicalLightPhase = [("tendency", "relatively_low")] := rfl

inductive ThyroidFollicularCellCase where | follicular | parafollicularC deriving DecidableEq, Repr
def thyroidFollicularCell : ThyroidFollicularCellCase → List (String × String)
  | .follicular => [("output", "t3_t4")]
  | .parafollicularC => [("output", "calcitonin")]
theorem thyroidFollicularCellFollicular : thyroidFollicularCell .follicular = [("output", "t3_t4")] := rfl
theorem thyroidFollicularCellParafollicularC : thyroidFollicularCell .parafollicularC = [("output", "calcitonin")] := rfl

inductive ThyroidSynthesisCase where | thyroglobulin | iodideTrapping | apicalTransport | oxidationOrganification | coupling | release | recycle deriving DecidableEq, Repr
def thyroidSynthesis : ThyroidSynthesisCase → List (String × String)
  | .thyroglobulin => [("principal_event", "synthesis_and_secretion_to_colloid")]
  | .iodideTrapping => [("principal_event", "basolateral_nis_uptake")]
  | .apicalTransport => [("principal_event", "iodide_to_follicular_lumen")]
  | .oxidationOrganification => [("principal_event", "tpo_dependent_iodination_on_tg")]
  | .coupling => [("principal_event", "iodotyrosyl_coupling")]
  | .release => [("principal_event", "endocytosis_proteolysis_and_t3_t4_export")]
  | .recycle => [("principal_event", "deiodination_of_uncoupled_mit_dit")]
theorem thyroidSynthesisThyroglobulin : thyroidSynthesis .thyroglobulin = [("principal_event", "synthesis_and_secretion_to_colloid")] := rfl
theorem thyroidSynthesisIodideTrapping : thyroidSynthesis .iodideTrapping = [("principal_event", "basolateral_nis_uptake")] := rfl
theorem thyroidSynthesisApicalTransport : thyroidSynthesis .apicalTransport = [("principal_event", "iodide_to_follicular_lumen")] := rfl
theorem thyroidSynthesisOxidationOrganification : thyroidSynthesis .oxidationOrganification = [("principal_event", "tpo_dependent_iodination_on_tg")] := rfl
theorem thyroidSynthesisCoupling : thyroidSynthesis .coupling = [("principal_event", "iodotyrosyl_coupling")] := rfl
theorem thyroidSynthesisRelease : thyroidSynthesis .release = [("principal_event", "endocytosis_proteolysis_and_t3_t4_export")] := rfl
theorem thyroidSynthesisRecycle : thyroidSynthesis .recycle = [("principal_event", "deiodination_of_uncoupled_mit_dit")] := rfl

inductive ThyroidCouplingCase where | mitDonorDitAcceptor | ditDonorDitAcceptor deriving DecidableEq, Repr
def thyroidCoupling : ThyroidCouplingCase → List (String × String)
  | .mitDonorDitAcceptor => [("product", "t3"), ("iodine_atoms", "3")]
  | .ditDonorDitAcceptor => [("product", "t4"), ("iodine_atoms", "4")]
theorem thyroidCouplingMitDonorDitAcceptor : thyroidCoupling .mitDonorDitAcceptor = [("product", "t3"), ("iodine_atoms", "3")] := rfl
theorem thyroidCouplingDitDonorDitAcceptor : thyroidCoupling .ditDonorDitAcceptor = [("product", "t4"), ("iodine_atoms", "4")] := rfl

inductive ThyroidDeiodinationCase where | outerRing | innerRing deriving DecidableEq, Repr
def thyroidDeiodination : ThyroidDeiodinationCase → List (String × String)
  | .outerRing => [("product", "t3")]
  | .innerRing => [("product", "reverse_t3")]
theorem thyroidDeiodinationOuterRing : thyroidDeiodination .outerRing = [("product", "t3")] := rfl
theorem thyroidDeiodinationInnerRing : thyroidDeiodination .innerRing = [("product", "reverse_t3")] := rfl

inductive ThyroidTransportCase where | bound | free deriving DecidableEq, Repr
def thyroidTransport : ThyroidTransportCase → List (String × String)
  | .bound => [("role", "transport_and_buffer_reservoir")]
  | .free => [("role", "available_for_tissue_signaling_and_feedback")]
theorem thyroidTransportBound : thyroidTransport .bound = [("role", "transport_and_buffer_reservoir")] := rfl
theorem thyroidTransportFree : thyroidTransport .free = [("role", "available_for_tissue_signaling_and_feedback")] := rfl

inductive ThyroidEffectsCase where | development | energy | cardiac | nervousSystem | lipoprotein | protein deriving DecidableEq, Repr
def thyroidEffects : ThyroidEffectsCase → List (String × String)
  | .development => [("representative_role", "supports_brain_and_skeletal_maturation")]
  | .energy => [("representative_role", "regulates_metabolic_turnover_and_heat_production")]
  | .cardiac => [("representative_role", "supports_rate_and_contractile_function")]
  | .nervousSystem => [("representative_role", "supports_neural_excitability")]
  | .lipoprotein => [("representative_role", "regulates_cholesterol_synthesis_and_clearance")]
  | .protein => [("representative_role", "supports_protein_turnover_and_growth")]
theorem thyroidEffectsDevelopment : thyroidEffects .development = [("representative_role", "supports_brain_and_skeletal_maturation")] := rfl
theorem thyroidEffectsEnergy : thyroidEffects .energy = [("representative_role", "regulates_metabolic_turnover_and_heat_production")] := rfl
theorem thyroidEffectsCardiac : thyroidEffects .cardiac = [("representative_role", "supports_rate_and_contractile_function")] := rfl
theorem thyroidEffectsNervousSystem : thyroidEffects .nervousSystem = [("representative_role", "supports_neural_excitability")] := rfl
theorem thyroidEffectsLipoprotein : thyroidEffects .lipoprotein = [("representative_role", "regulates_cholesterol_synthesis_and_clearance")] := rfl
theorem thyroidEffectsProtein : thyroidEffects .protein = [("representative_role", "supports_protein_turnover_and_growth")] := rfl

inductive ThyroidAxisFeedbackCase where | increase | decrease deriving DecidableEq, Repr
def thyroidAxisFeedback : ThyroidAxisFeedbackCase → List (String × String)
  | .increase => [("trh_tendency", "decrease"), ("tsh_tendency", "decrease")]
  | .decrease => [("trh_tendency", "increase"), ("tsh_tendency", "increase")]
theorem thyroidAxisFeedbackIncrease : thyroidAxisFeedback .increase = [("trh_tendency", "decrease"), ("tsh_tendency", "decrease")] := rfl
theorem thyroidAxisFeedbackDecrease : thyroidAxisFeedback .decrease = [("trh_tendency", "increase"), ("tsh_tendency", "increase")] := rfl

inductive ThyroidTshActionCase where | iodideUptake | hormoneSynthesis | hormoneRelease | follicularGrowth deriving DecidableEq, Repr
def thyroidTshAction : ThyroidTshActionCase → List (String × String)
  | .iodideUptake => [("tendency", "increase")]
  | .hormoneSynthesis => [("tendency", "increase")]
  | .hormoneRelease => [("tendency", "increase")]
  | .follicularGrowth => [("tendency", "increase")]
theorem thyroidTshActionIodideUptake : thyroidTshAction .iodideUptake = [("tendency", "increase")] := rfl
theorem thyroidTshActionHormoneSynthesis : thyroidTshAction .hormoneSynthesis = [("tendency", "increase")] := rfl
theorem thyroidTshActionHormoneRelease : thyroidTshAction .hormoneRelease = [("tendency", "increase")] := rfl
theorem thyroidTshActionFollicularGrowth : thyroidTshAction .follicularGrowth = [("tendency", "increase")] := rfl

inductive ThyroidIodineAutoregulationCase where | acuteExcessIodide | adaptedEscape deriving DecidableEq, Repr
def thyroidIodineAutoregulation : ThyroidIodineAutoregulationCase → List (String × String)
  | .acuteExcessIodide => [("canonical_tendency", "temporary_organification_inhibition")]
  | .adaptedEscape => [("canonical_tendency", "organification_can_recover")]
theorem thyroidIodineAutoregulationAcuteExcessIodide : thyroidIodineAutoregulation .acuteExcessIodide = [("canonical_tendency", "temporary_organification_inhibition")] := rfl
theorem thyroidIodineAutoregulationAdaptedEscape : thyroidIodineAutoregulation .adaptedEscape = [("canonical_tendency", "organification_can_recover")] := rfl

inductive CalciumPthFeedbackCase where | decrease | increase deriving DecidableEq, Repr
def calciumPthFeedback : CalciumPthFeedbackCase → List (String × String)
  | .decrease => [("pth_tendency", "increase")]
  | .increase => [("pth_tendency", "decrease")]
theorem calciumPthFeedbackDecrease : calciumPthFeedback .decrease = [("pth_tendency", "increase")] := rfl
theorem calciumPthFeedbackIncrease : calciumPthFeedback .increase = [("pth_tendency", "decrease")] := rfl

inductive CalciumPthTargetsCase where | renalCalcium | renalPhosphate | renal1AlphaHydroxylase | boneResorptionSignaling deriving DecidableEq, Repr
def calciumPthTargets : CalciumPthTargetsCase → List (String × String)
  | .renalCalcium => [("representative_action", "reabsorption_increase")]
  | .renalPhosphate => [("representative_action", "proximal_reabsorption_decrease")]
  | .renal1AlphaHydroxylase => [("representative_action", "activity_increase")]
  | .boneResorptionSignaling => [("representative_action", "osteoblast_lineage_rankl_mediated_regulation")]
theorem calciumPthTargetsRenalCalcium : calciumPthTargets .renalCalcium = [("representative_action", "reabsorption_increase")] := rfl
theorem calciumPthTargetsRenalPhosphate : calciumPthTargets .renalPhosphate = [("representative_action", "proximal_reabsorption_decrease")] := rfl
theorem calciumPthTargetsRenal1AlphaHydroxylase : calciumPthTargets .renal1AlphaHydroxylase = [("representative_action", "activity_increase")] := rfl
theorem calciumPthTargetsBoneResorptionSignaling : calciumPthTargets .boneResorptionSignaling = [("representative_action", "osteoblast_lineage_rankl_mediated_regulation")] := rfl

inductive CalciumPthBonePatternCase where | sustainedSignal | intermittentSignal deriving DecidableEq, Repr
def calciumPthBonePattern : CalciumPthBonePatternCase → List (String × String)
  | .sustainedSignal => [("representative_bias", "resorption_bias")]
  | .intermittentSignal => [("representative_bias", "formation_bias")]
theorem calciumPthBonePatternSustainedSignal : calciumPthBonePattern .sustainedSignal = [("representative_bias", "resorption_bias")] := rfl
theorem calciumPthBonePatternIntermittentSignal : calciumPthBonePattern .intermittentSignal = [("representative_bias", "formation_bias")] := rfl

inductive CalciumVitdActivationCase where | cutaneousPrecursor | cholecalciferol | value25HydroxyvitaminD deriving DecidableEq, Repr
def calciumVitdActivation : CalciumVitdActivationCase → List (String × String)
  | .cutaneousPrecursor => [("site", "skin"), ("product", "cholecalciferol")]
  | .cholecalciferol => [("site", "liver"), ("product", "25_hydroxyvitamin_d")]
  | .value25HydroxyvitaminD => [("site", "kidney"), ("product", "1_25_dihydroxyvitamin_d")]
theorem calciumVitdActivationCutaneousPrecursor : calciumVitdActivation .cutaneousPrecursor = [("site", "skin"), ("product", "cholecalciferol")] := rfl
theorem calciumVitdActivationCholecalciferol : calciumVitdActivation .cholecalciferol = [("site", "liver"), ("product", "25_hydroxyvitamin_d")] := rfl
theorem calciumVitdActivationValue25HydroxyvitaminD : calciumVitdActivation .value25HydroxyvitaminD = [("site", "kidney"), ("product", "1_25_dihydroxyvitamin_d")] := rfl

inductive CalciumCalcitriolTargetsCase where | intestinalCalcium | intestinalPhosphate | renalCalcium | bone deriving DecidableEq, Repr
def calciumCalcitriolTargets : CalciumCalcitriolTargetsCase → List (String × String)
  | .intestinalCalcium => [("principal_response", "absorption_increase")]
  | .intestinalPhosphate => [("principal_response", "absorption_increase")]
  | .renalCalcium => [("principal_response", "reabsorption_support")]
  | .bone => [("principal_response", "mineral_homeostasis_and_remodeling")]
theorem calciumCalcitriolTargetsIntestinalCalcium : calciumCalcitriolTargets .intestinalCalcium = [("principal_response", "absorption_increase")] := rfl
theorem calciumCalcitriolTargetsIntestinalPhosphate : calciumCalcitriolTargets .intestinalPhosphate = [("principal_response", "absorption_increase")] := rfl
theorem calciumCalcitriolTargetsRenalCalcium : calciumCalcitriolTargets .renalCalcium = [("principal_response", "reabsorption_support")] := rfl
theorem calciumCalcitriolTargetsBone : calciumCalcitriolTargets .bone = [("principal_response", "mineral_homeostasis_and_remodeling")] := rfl

inductive CalciumCalcitriolFeedbackCase where | pthIncrease | calcitriolFeedbackIncrease | lowCalciumRelatedSignal deriving DecidableEq, Repr
def calciumCalcitriolFeedback : CalciumCalcitriolFeedbackCase → List (String × String)
  | .pthIncrease => [("activation_tendency", "increase")]
  | .calcitriolFeedbackIncrease => [("activation_tendency", "decrease")]
  | .lowCalciumRelatedSignal => [("activation_tendency", "increase")]
theorem calciumCalcitriolFeedbackPthIncrease : calciumCalcitriolFeedback .pthIncrease = [("activation_tendency", "increase")] := rfl
theorem calciumCalcitriolFeedbackCalcitriolFeedbackIncrease : calciumCalcitriolFeedback .calcitriolFeedbackIncrease = [("activation_tendency", "decrease")] := rfl
theorem calciumCalcitriolFeedbackLowCalciumRelatedSignal : calciumCalcitriolFeedback .lowCalciumRelatedSignal = [("activation_tendency", "increase")] := rfl

inductive CalciumCalcitoninCase where | calciumIncrease | calcitoninIncrease deriving DecidableEq, Repr
def calciumCalcitonin : CalciumCalcitoninCase → List (String × String)
  | .calciumIncrease => [("principal_tendency", "calcitonin_release_increase")]
  | .calcitoninIncrease => [("principal_tendency", "osteoclast_activity_decrease")]
theorem calciumCalcitoninCalciumIncrease : calciumCalcitonin .calciumIncrease = [("principal_tendency", "calcitonin_release_increase")] := rfl
theorem calciumCalcitoninCalcitoninIncrease : calciumCalcitonin .calcitoninIncrease = [("principal_tendency", "osteoclast_activity_decrease")] := rfl

inductive AdrenalZoneCase where | glomerulosa | fasciculata | reticularis | medulla deriving DecidableEq, Repr
def adrenalZone : AdrenalZoneCase → List (String × String)
  | .glomerulosa => [("principal_hormone", "aldosterone")]
  | .fasciculata => [("principal_hormone", "cortisol")]
  | .reticularis => [("principal_hormone", "adrenal_androgens")]
  | .medulla => [("principal_hormone", "catecholamines")]
theorem adrenalZoneGlomerulosa : adrenalZone .glomerulosa = [("principal_hormone", "aldosterone")] := rfl
theorem adrenalZoneFasciculata : adrenalZone .fasciculata = [("principal_hormone", "cortisol")] := rfl
theorem adrenalZoneReticularis : adrenalZone .reticularis = [("principal_hormone", "adrenal_androgens")] := rfl
theorem adrenalZoneMedulla : adrenalZone .medulla = [("principal_hormone", "catecholamines")] := rfl

inductive AdrenalSteroidSynthesisCase where | mineralocorticoid | glucocorticoid | androgen deriving DecidableEq, Repr
def adrenalSteroidSynthesis : AdrenalSteroidSynthesisCase → List (String × String)
  | .mineralocorticoid => [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "aldosterone")]
  | .glucocorticoid => [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "cortisol")]
  | .androgen => [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "dhea_and_other_precursors")]
theorem adrenalSteroidSynthesisMineralocorticoid : adrenalSteroidSynthesis .mineralocorticoid = [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "aldosterone")] := rfl
theorem adrenalSteroidSynthesisGlucocorticoid : adrenalSteroidSynthesis .glucocorticoid = [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "cortisol")] := rfl
theorem adrenalSteroidSynthesisAndrogen : adrenalSteroidSynthesis .androgen = [("shared_precursor", "cholesterol_pregnenolone"), ("major_product", "dhea_and_other_precursors")] := rfl

inductive AdrenalCortisolEffectCase where | hepaticGlucose | peripheralProtein | vascular | immune | stress deriving DecidableEq, Repr
def adrenalCortisolEffect : AdrenalCortisolEffectCase → List (String × String)
  | .hepaticGlucose => [("representative_action", "gluconeogenesis_increase")]
  | .peripheralProtein => [("representative_action", "context_dependent_protein_turnover")]
  | .vascular => [("representative_action", "permissive_support_of_catecholamine_response")]
  | .immune => [("representative_action", "inflammatory_response_modulation")]
  | .stress => [("representative_action", "supports_integrated_stress_response")]
theorem adrenalCortisolEffectHepaticGlucose : adrenalCortisolEffect .hepaticGlucose = [("representative_action", "gluconeogenesis_increase")] := rfl
theorem adrenalCortisolEffectPeripheralProtein : adrenalCortisolEffect .peripheralProtein = [("representative_action", "context_dependent_protein_turnover")] := rfl
theorem adrenalCortisolEffectVascular : adrenalCortisolEffect .vascular = [("representative_action", "permissive_support_of_catecholamine_response")] := rfl
theorem adrenalCortisolEffectImmune : adrenalCortisolEffect .immune = [("representative_action", "inflammatory_response_modulation")] := rfl
theorem adrenalCortisolEffectStress : adrenalCortisolEffect .stress = [("representative_action", "supports_integrated_stress_response")] := rfl

inductive AdrenalHpaFeedbackCase where | increase | decrease deriving DecidableEq, Repr
def adrenalHpaFeedback : AdrenalHpaFeedbackCase → List (String × String)
  | .increase => [("crh_tendency", "decrease"), ("acth_tendency", "decrease")]
  | .decrease => [("crh_tendency", "increase"), ("acth_tendency", "increase")]
theorem adrenalHpaFeedbackIncrease : adrenalHpaFeedback .increase = [("crh_tendency", "decrease"), ("acth_tendency", "decrease")] := rfl
theorem adrenalHpaFeedbackDecrease : adrenalHpaFeedback .decrease = [("crh_tendency", "increase"), ("acth_tendency", "increase")] := rfl

inductive AdrenalAldosteroneActionCase where | sodiumReabsorption | potassiumSecretion deriving DecidableEq, Repr
def adrenalAldosteroneAction : AdrenalAldosteroneActionCase → List (String × String)
  | .sodiumReabsorption => [("tendency", "increase")]
  | .potassiumSecretion => [("tendency", "increase")]
theorem adrenalAldosteroneActionSodiumReabsorption : adrenalAldosteroneAction .sodiumReabsorption = [("tendency", "increase")] := rfl
theorem adrenalAldosteroneActionPotassiumSecretion : adrenalAldosteroneAction .potassiumSecretion = [("tendency", "increase")] := rfl

inductive AdrenalAldosteroneControlCase where | angiotensinIiIncrease | extracellularPotassiumIncrease | acthAcuteSignal deriving DecidableEq, Repr
def adrenalAldosteroneControl : AdrenalAldosteroneControlCase → List (String × String)
  | .angiotensinIiIncrease => [("tendency", "increase")]
  | .extracellularPotassiumIncrease => [("tendency", "increase")]
  | .acthAcuteSignal => [("tendency", "transient_increase_possible")]
theorem adrenalAldosteroneControlAngiotensinIiIncrease : adrenalAldosteroneControl .angiotensinIiIncrease = [("tendency", "increase")] := rfl
theorem adrenalAldosteroneControlExtracellularPotassiumIncrease : adrenalAldosteroneControl .extracellularPotassiumIncrease = [("tendency", "increase")] := rfl
theorem adrenalAldosteroneControlActhAcuteSignal : adrenalAldosteroneControl .acthAcuteSignal = [("tendency", "transient_increase_possible")] := rfl

inductive AdrenalMedullaActivationCase where | sympatheticPreganglionic | corticalCortisolSignal deriving DecidableEq, Repr
def adrenalMedullaActivation : AdrenalMedullaActivationCase → List (String × String)
  | .sympatheticPreganglionic => [("representative_effect", "catecholamine_release_increase")]
  | .corticalCortisolSignal => [("representative_effect", "supports_epinephrine_synthesis")]
theorem adrenalMedullaActivationSympatheticPreganglionic : adrenalMedullaActivation .sympatheticPreganglionic = [("representative_effect", "catecholamine_release_increase")] := rfl
theorem adrenalMedullaActivationCorticalCortisolSignal : adrenalMedullaActivation .corticalCortisolSignal = [("representative_effect", "supports_epinephrine_synthesis")] := rfl

inductive AdrenalStressComparisonCase where | sympathoadrenal | hpa deriving DecidableEq, Repr
def adrenalStressComparison : AdrenalStressComparisonCase → List (String × String)
  | .sympathoadrenal => [("principal_output", "catecholamines"), ("typical_time_course", "rapid")]
  | .hpa => [("principal_output", "cortisol"), ("typical_time_course", "relatively_slower_and_sustained")]
theorem adrenalStressComparisonSympathoadrenal : adrenalStressComparison .sympathoadrenal = [("principal_output", "catecholamines"), ("typical_time_course", "rapid")] := rfl
theorem adrenalStressComparisonHpa : adrenalStressComparison .hpa = [("principal_output", "cortisol"), ("typical_time_course", "relatively_slower_and_sustained")] := rfl

inductive IsletCellTypeCase where | alpha | beta | delta | pp deriving DecidableEq, Repr
def isletCellType : IsletCellTypeCase → List (String × String)
  | .alpha => [("hormone", "glucagon")]
  | .beta => [("hormone", "insulin")]
  | .delta => [("hormone", "somatostatin")]
  | .pp => [("hormone", "pancreatic_polypeptide")]
theorem isletCellTypeAlpha : isletCellType .alpha = [("hormone", "glucagon")] := rfl
theorem isletCellTypeBeta : isletCellType .beta = [("hormone", "insulin")] := rfl
theorem isletCellTypeDelta : isletCellType .delta = [("hormone", "somatostatin")] := rfl
theorem isletCellTypePp : isletCellType .pp = [("hormone", "pancreatic_polypeptide")] := rfl

inductive IsletInsulinProcessingCase where | preproinsulin | proinsulin deriving DecidableEq, Repr
def isletInsulinProcessing : IsletInsulinProcessingCase → List (String × String)
  | .preproinsulin => [("next_product", "proinsulin")]
  | .proinsulin => [("next_product", "insulin_and_c_peptide")]
theorem isletInsulinProcessingPreproinsulin : isletInsulinProcessing .preproinsulin = [("next_product", "proinsulin")] := rfl
theorem isletInsulinProcessingProinsulin : isletInsulinProcessing .proinsulin = [("next_product", "insulin_and_c_peptide")] := rfl

inductive IsletInsulinSignalingCase where | pi3KAkt | mapk deriving DecidableEq, Repr
def isletInsulinSignaling : IsletInsulinSignalingCase → List (String × String)
  | .pi3KAkt => [("principal_endpoint", "metabolic_signaling_and_glut4_trafficking")]
  | .mapk => [("principal_endpoint", "growth_related_gene_regulation")]
theorem isletInsulinSignalingPi3KAkt : isletInsulinSignaling .pi3KAkt = [("principal_endpoint", "metabolic_signaling_and_glut4_trafficking")] := rfl
theorem isletInsulinSignalingMapk : isletInsulinSignaling .mapk = [("principal_endpoint", "growth_related_gene_regulation")] := rfl

inductive IsletInsulinActionCase where | muscleGlut4 | adiposeGlut4 | hepaticGluconeogenesis | hepaticGlycogenSynthesis | adiposeLipolysis | proteinSynthesis deriving DecidableEq, Repr
def isletInsulinAction : IsletInsulinActionCase → List (String × String)
  | .muscleGlut4 => [("principal_tendency", "membrane_transport_increase")]
  | .adiposeGlut4 => [("principal_tendency", "membrane_transport_increase")]
  | .hepaticGluconeogenesis => [("principal_tendency", "decrease")]
  | .hepaticGlycogenSynthesis => [("principal_tendency", "increase")]
  | .adiposeLipolysis => [("principal_tendency", "decrease")]
  | .proteinSynthesis => [("principal_tendency", "increase")]
theorem isletInsulinActionMuscleGlut4 : isletInsulinAction .muscleGlut4 = [("principal_tendency", "membrane_transport_increase")] := rfl
theorem isletInsulinActionAdiposeGlut4 : isletInsulinAction .adiposeGlut4 = [("principal_tendency", "membrane_transport_increase")] := rfl
theorem isletInsulinActionHepaticGluconeogenesis : isletInsulinAction .hepaticGluconeogenesis = [("principal_tendency", "decrease")] := rfl
theorem isletInsulinActionHepaticGlycogenSynthesis : isletInsulinAction .hepaticGlycogenSynthesis = [("principal_tendency", "increase")] := rfl
theorem isletInsulinActionAdiposeLipolysis : isletInsulinAction .adiposeLipolysis = [("principal_tendency", "decrease")] := rfl
theorem isletInsulinActionProteinSynthesis : isletInsulinAction .proteinSynthesis = [("principal_tendency", "increase")] := rfl

inductive IsletBetaGlucosePathCase where | glucoseMetabolism | atpAdpRatioIncrease | katpClosure | potassiumEffluxDecrease | membraneDepolarization | voltageGatedCalciumChannelOpening | calciumInflux deriving DecidableEq, Repr
def isletBetaGlucosePath : IsletBetaGlucosePathCase → List (String × String)
  | .glucoseMetabolism => [("next_event", "atp_adp_ratio_increase")]
  | .atpAdpRatioIncrease => [("next_event", "katp_closure")]
  | .katpClosure => [("next_event", "potassium_efflux_decrease")]
  | .potassiumEffluxDecrease => [("next_event", "membrane_depolarization")]
  | .membraneDepolarization => [("next_event", "voltage_gated_calcium_channel_opening")]
  | .voltageGatedCalciumChannelOpening => [("next_event", "calcium_influx")]
  | .calciumInflux => [("next_event", "insulin_granule_exocytosis")]
theorem isletBetaGlucosePathGlucoseMetabolism : isletBetaGlucosePath .glucoseMetabolism = [("next_event", "atp_adp_ratio_increase")] := rfl
theorem isletBetaGlucosePathAtpAdpRatioIncrease : isletBetaGlucosePath .atpAdpRatioIncrease = [("next_event", "katp_closure")] := rfl
theorem isletBetaGlucosePathKatpClosure : isletBetaGlucosePath .katpClosure = [("next_event", "potassium_efflux_decrease")] := rfl
theorem isletBetaGlucosePathPotassiumEffluxDecrease : isletBetaGlucosePath .potassiumEffluxDecrease = [("next_event", "membrane_depolarization")] := rfl
theorem isletBetaGlucosePathMembraneDepolarization : isletBetaGlucosePath .membraneDepolarization = [("next_event", "voltage_gated_calcium_channel_opening")] := rfl
theorem isletBetaGlucosePathVoltageGatedCalciumChannelOpening : isletBetaGlucosePath .voltageGatedCalciumChannelOpening = [("next_event", "calcium_influx")] := rfl
theorem isletBetaGlucosePathCalciumInflux : isletBetaGlucosePath .calciumInflux = [("next_event", "insulin_granule_exocytosis")] := rfl

inductive IsletBiphasicCase where | first | second deriving DecidableEq, Repr
def isletBiphasic : IsletBiphasicCase → List (String × String)
  | .first => [("principal_feature", "rapid_release_of_readily_releasable_pool")]
  | .second => [("principal_feature", "sustained_recruitment_and_release")]
theorem isletBiphasicFirst : isletBiphasic .first = [("principal_feature", "rapid_release_of_readily_releasable_pool")] := rfl
theorem isletBiphasicSecond : isletBiphasic .second = [("principal_feature", "sustained_recruitment_and_release")] := rfl

inductive IsletInsulinRegulationCase where | glucoseIncrease | aminoAcidSignal | incretinWithGlucose | somatostatin | alpha2Adrenergic | vagalCholinergic deriving DecidableEq, Repr
def isletInsulinRegulation : IsletInsulinRegulationCase → List (String × String)
  | .glucoseIncrease => [("insulin_tendency", "increase")]
  | .aminoAcidSignal => [("insulin_tendency", "increase")]
  | .incretinWithGlucose => [("insulin_tendency", "increase")]
  | .somatostatin => [("insulin_tendency", "decrease")]
  | .alpha2Adrenergic => [("insulin_tendency", "decrease")]
  | .vagalCholinergic => [("insulin_tendency", "increase")]
theorem isletInsulinRegulationGlucoseIncrease : isletInsulinRegulation .glucoseIncrease = [("insulin_tendency", "increase")] := rfl
theorem isletInsulinRegulationAminoAcidSignal : isletInsulinRegulation .aminoAcidSignal = [("insulin_tendency", "increase")] := rfl
theorem isletInsulinRegulationIncretinWithGlucose : isletInsulinRegulation .incretinWithGlucose = [("insulin_tendency", "increase")] := rfl
theorem isletInsulinRegulationSomatostatin : isletInsulinRegulation .somatostatin = [("insulin_tendency", "decrease")] := rfl
theorem isletInsulinRegulationAlpha2Adrenergic : isletInsulinRegulation .alpha2Adrenergic = [("insulin_tendency", "decrease")] := rfl
theorem isletInsulinRegulationVagalCholinergic : isletInsulinRegulation .vagalCholinergic = [("insulin_tendency", "increase")] := rfl

inductive IsletGlucagonActionCase where | hepaticGlycogenolysis | hepaticGluconeogenesis | hepaticGlycogenSynthesis deriving DecidableEq, Repr
def isletGlucagonAction : IsletGlucagonActionCase → List (String × String)
  | .hepaticGlycogenolysis => [("tendency", "increase")]
  | .hepaticGluconeogenesis => [("tendency", "increase")]
  | .hepaticGlycogenSynthesis => [("tendency", "decrease")]
theorem isletGlucagonActionHepaticGlycogenolysis : isletGlucagonAction .hepaticGlycogenolysis = [("tendency", "increase")] := rfl
theorem isletGlucagonActionHepaticGluconeogenesis : isletGlucagonAction .hepaticGluconeogenesis = [("tendency", "increase")] := rfl
theorem isletGlucagonActionHepaticGlycogenSynthesis : isletGlucagonAction .hepaticGlycogenSynthesis = [("tendency", "decrease")] := rfl

inductive IsletGlucagonRegulationCase where | glucoseSignalDecrease | glucoseSignalIncrease | aminoAcids | localInsulinDirect | somatostatin | betaAdrenergic deriving DecidableEq, Repr
def isletGlucagonRegulation : IsletGlucagonRegulationCase → List (String × String)
  | .glucoseSignalDecrease => [("glucagon_tendency", "increase")]
  | .glucoseSignalIncrease => [("glucagon_tendency", "decrease")]
  | .aminoAcids => [("glucagon_tendency", "increase")]
  | .localInsulinDirect => [("glucagon_tendency", "decrease")]
  | .somatostatin => [("glucagon_tendency", "decrease")]
  | .betaAdrenergic => [("glucagon_tendency", "increase")]
theorem isletGlucagonRegulationGlucoseSignalDecrease : isletGlucagonRegulation .glucoseSignalDecrease = [("glucagon_tendency", "increase")] := rfl
theorem isletGlucagonRegulationGlucoseSignalIncrease : isletGlucagonRegulation .glucoseSignalIncrease = [("glucagon_tendency", "decrease")] := rfl
theorem isletGlucagonRegulationAminoAcids : isletGlucagonRegulation .aminoAcids = [("glucagon_tendency", "increase")] := rfl
theorem isletGlucagonRegulationLocalInsulinDirect : isletGlucagonRegulation .localInsulinDirect = [("glucagon_tendency", "decrease")] := rfl
theorem isletGlucagonRegulationSomatostatin : isletGlucagonRegulation .somatostatin = [("glucagon_tendency", "decrease")] := rfl
theorem isletGlucagonRegulationBetaAdrenergic : isletGlucagonRegulation .betaAdrenergic = [("glucagon_tendency", "increase")] := rfl

inductive IsletGlucoseHormoneCase where | insulin | glucagon | epinephrine | glucocorticoid deriving DecidableEq, Repr
def isletGlucoseHormone : IsletGlucoseHormoneCase → List (String × String)
  | .insulin => [("representative_glycemic_tendency", "lower")]
  | .glucagon => [("representative_glycemic_tendency", "raise")]
  | .epinephrine => [("representative_glycemic_tendency", "raise")]
  | .glucocorticoid => [("representative_glycemic_tendency", "raise")]
theorem isletGlucoseHormoneInsulin : isletGlucoseHormone .insulin = [("representative_glycemic_tendency", "lower")] := rfl
theorem isletGlucoseHormoneGlucagon : isletGlucoseHormone .glucagon = [("representative_glycemic_tendency", "raise")] := rfl
theorem isletGlucoseHormoneEpinephrine : isletGlucoseHormone .epinephrine = [("representative_glycemic_tendency", "raise")] := rfl
theorem isletGlucoseHormoneGlucocorticoid : isletGlucoseHormone .glucocorticoid = [("representative_glycemic_tendency", "raise")] := rfl

inductive IsletSecretionFeedbackCase where | increase | decrease deriving DecidableEq, Repr
def isletSecretionFeedback : IsletSecretionFeedbackCase → List (String × String)
  | .increase => [("insulin_tendency", "increase"), ("glucagon_tendency", "decrease")]
  | .decrease => [("insulin_tendency", "decrease"), ("glucagon_tendency", "increase")]
theorem isletSecretionFeedbackIncrease : isletSecretionFeedback .increase = [("insulin_tendency", "increase"), ("glucagon_tendency", "decrease")] := rfl
theorem isletSecretionFeedbackDecrease : isletSecretionFeedback .decrease = [("insulin_tendency", "decrease"), ("glucagon_tendency", "increase")] := rfl

inductive TissueEicosanoidPathCase where | membranePhospholipid | arachidonicAcidViaCox | pgh2ViaProstacyclinSynthase | pgh2ViaThromboxaneSynthase | pgh2ViaOtherSynthases deriving DecidableEq, Repr
def tissueEicosanoidPath : TissueEicosanoidPathCase → List (String × String)
  | .membranePhospholipid => [("product", "arachidonic_acid")]
  | .arachidonicAcidViaCox => [("product", "pgg2_pgh2")]
  | .pgh2ViaProstacyclinSynthase => [("product", "pgi2")]
  | .pgh2ViaThromboxaneSynthase => [("product", "txa2")]
  | .pgh2ViaOtherSynthases => [("product", "other_prostaglandins")]
theorem tissueEicosanoidPathMembranePhospholipid : tissueEicosanoidPath .membranePhospholipid = [("product", "arachidonic_acid")] := rfl
theorem tissueEicosanoidPathArachidonicAcidViaCox : tissueEicosanoidPath .arachidonicAcidViaCox = [("product", "pgg2_pgh2")] := rfl
theorem tissueEicosanoidPathPgh2ViaProstacyclinSynthase : tissueEicosanoidPath .pgh2ViaProstacyclinSynthase = [("product", "pgi2")] := rfl
theorem tissueEicosanoidPathPgh2ViaThromboxaneSynthase : tissueEicosanoidPath .pgh2ViaThromboxaneSynthase = [("product", "txa2")] := rfl
theorem tissueEicosanoidPathPgh2ViaOtherSynthases : tissueEicosanoidPath .pgh2ViaOtherSynthases = [("product", "other_prostaglandins")] := rfl

inductive TissueAdipokinesCase where | leptin | adiponectin deriving DecidableEq, Repr
def tissueAdipokines : TissueAdipokinesCase → List (String × String)
  | .leptin => [("representative_signal", "energy_store_related_signaling_to_central_networks")]
  | .adiponectin => [("representative_signal", "adipor_ampk_related_metabolic_signaling")]
theorem tissueAdipokinesLeptin : tissueAdipokines .leptin = [("representative_signal", "energy_store_related_signaling_to_central_networks")] := rfl
theorem tissueAdipokinesAdiponectin : tissueAdipokines .adiponectin = [("representative_signal", "adipor_ampk_related_metabolic_signaling")] := rfl

inductive TissueMusculoskeletalCase where | myostatin | fgf23 | osteocalcin deriving DecidableEq, Repr
def tissueMusculoskeletal : TissueMusculoskeletalCase → List (String × String)
  | .myostatin => [("source", "skeletal_muscle"), ("representative_role", "muscle_growth_regulation")]
  | .fgf23 => [("source", "bone_cells"), ("representative_role", "phosphate_homeostasis")]
  | .osteocalcin => [("source", "bone_cells"), ("representative_role", "bone_matrix_and_research_signaling")]
theorem tissueMusculoskeletalMyostatin : tissueMusculoskeletal .myostatin = [("source", "skeletal_muscle"), ("representative_role", "muscle_growth_regulation")] := rfl
theorem tissueMusculoskeletalFgf23 : tissueMusculoskeletal .fgf23 = [("source", "bone_cells"), ("representative_role", "phosphate_homeostasis")] := rfl
theorem tissueMusculoskeletalOsteocalcin : tissueMusculoskeletal .osteocalcin = [("source", "bone_cells"), ("representative_role", "bone_matrix_and_research_signaling")] := rfl

inductive TissueOrganOriginCase where | heart | liver | kidney deriving DecidableEq, Repr
def tissueOrganOrigin : TissueOrganOriginCase → List (String × String)
  | .heart => [("representative_signal", "natriuretic_peptides")]
  | .liver => [("representative_signal", "igf1")]
  | .kidney => [("representative_signal", "epo_renin_calcitriol")]
theorem tissueOrganOriginHeart : tissueOrganOrigin .heart = [("representative_signal", "natriuretic_peptides")] := rfl
theorem tissueOrganOriginLiver : tissueOrganOrigin .liver = [("representative_signal", "igf1")] := rfl
theorem tissueOrganOriginKidney : tissueOrganOrigin .kidney = [("representative_signal", "epo_renin_calcitriol")] := rfl

-- All five calculation functions use exact unbounded Lean Int.
def partitionNumerator (total boundBp : Int) : Int × Int := (total*boundBp,total*(10000-boundBp))
theorem partitionConservation (a b : Int) :
    (partitionNumerator a b).1+(partitionNumerator a b).2 = a*10000 := by
  simp [partitionNumerator, Int.mul_sub]; omega
theorem partitionZeroBound (a : Int) : partitionNumerator a 0=(0,a*10000) := by simp [partitionNumerator]
theorem partitionFullBound (a : Int) : partitionNumerator a 10000=(a*10000,0) := by simp [partitionNumerator]
theorem partitionNonnegative (a b : Int) (ha : 0≤a) (hb : 0≤b) (hc : b≤10000) :
    0≤(partitionNumerator a b).1 ∧ 0≤(partitionNumerator a b).2 := by
  constructor
  · exact Int.mul_nonneg ha hb
  · exact Int.mul_nonneg ha (by omega : 0≤10000-b)

-- Exact ratio represented by numerator / supplied positive input count.
def gainNumerator (outputCount : Int) : Int := outputCount
theorem gainZero : gainNumerator 0=0 := rfl
theorem gainSame (n : Int) : gainNumerator n=n := rfl
theorem gainLinear (a b : Int) : gainNumerator (a+b)=gainNumerator a+gainNumerator b := rfl

def nisCounts (n : Int) : Int × Int × Int := (2*n,n,n)
theorem nisCharge (n : Int) : (nisCounts n).1-(nisCounts n).2.1=(nisCounts n).2.2 := by simp [nisCounts]; omega
theorem nisZero : nisCounts 0=(0,0,0) := rfl
theorem nisLinear (a b : Int) :
    (nisCounts (a+b)).1=(nisCounts a).1+(nisCounts b).1 ∧
    (nisCounts (a+b)).2.1=(nisCounts a).2.1+(nisCounts b).2.1 ∧
    (nisCounts (a+b)).2.2=(nisCounts a).2.2+(nisCounts b).2.2 := by simp [nisCounts,Int.mul_add]

def iodineAtoms (t3 t4 : Int) : Int := 3*t3+4*t4
theorem iodineZero : iodineAtoms 0 0=0 := rfl
theorem iodineT3 (n : Int) : iodineAtoms n 0=3*n := by simp [iodineAtoms]
theorem iodineT4 (n : Int) : iodineAtoms 0 n=4*n := by simp [iodineAtoms]
theorem iodineAdditive (a b c d : Int) : iodineAtoms (a+c) (b+d)=iodineAtoms a b+iodineAtoms c d := by unfold iodineAtoms; omega

def processedCounts (n : Int) : Int × Int := (n,n)
theorem processingEquimolar (n : Int) : (processedCounts n).1=(processedCounts n).2 := rfl
theorem processingInput (n : Int) : processedCounts n=(n,n) := rfl
theorem processingZero : processedCounts 0=(0,0) := rfl

-- Check cross-model relationships on the exact fields returned by the CLI.
def fieldValue (key : String) (fields : List (String × String)) : Option String :=
  (fields.find? (fun p => p.1 == key)).map Prod.snd
theorem hptFeedbackBoth (v : ThyroidAxisFeedbackCase) :
  fieldValue "trh_tendency" (thyroidAxisFeedback v)=fieldValue "tsh_tendency" (thyroidAxisFeedback v) := by cases v <;> decide
theorem hpaFeedbackBoth (v : AdrenalHpaFeedbackCase) :
  fieldValue "crh_tendency" (adrenalHpaFeedback v)=fieldValue "acth_tendency" (adrenalHpaFeedback v) := by cases v <;> decide
theorem glucoseFeedbackOpposes (v : IsletSecretionFeedbackCase) :
  fieldValue "insulin_tendency" (isletSecretionFeedback v) ≠ fieldValue "glucagon_tendency" (isletSecretionFeedback v) := by cases v <;> decide
theorem posteriorSharedRoute :
  pituitaryPosteriorHormone .vasopressin=pituitaryPosteriorHormone .oxytocin := rfl
theorem milkFunctionsDiffer :
  pituitaryLactation .prolactin ≠ pituitaryLactation .oxytocin := by decide
theorem pthOppositeDirections :
  calciumPthFeedback .increase ≠ calciumPthFeedback .decrease := by decide
end Endocrine
