import Std
namespace Reproduction

-- Source-linked educational encodings. Proofs are about these models, not clinical truth.

inductive MaleTestisCellsCase where | germ | sertoli | leydig deriving DecidableEq, Repr
def maleTestisCells : MaleTestisCellsCase → List (String × String)
  | .germ => [("site", "seminiferous_epithelium"), ("role", "gamete_development")]
  | .sertoli => [("site", "seminiferous_epithelium"), ("role", "germ_cell_support")]
  | .leydig => [("site", "interstitium"), ("role", "androgen_synthesis")]
theorem maleTestisCellsGerm : maleTestisCells .germ = [("site", "seminiferous_epithelium"), ("role", "gamete_development")] := rfl
theorem maleTestisCellsSertoli : maleTestisCells .sertoli = [("site", "seminiferous_epithelium"), ("role", "germ_cell_support")] := rfl
theorem maleTestisCellsLeydig : maleTestisCells .leydig = [("site", "interstitium"), ("role", "androgen_synthesis")] := rfl

inductive MaleSpermatogenesisStageCase where | differentiatingSpermatogonium | primarySpermatocyte | secondarySpermatocyte | spermatid deriving DecidableEq, Repr
def maleSpermatogenesisStage : MaleSpermatogenesisStageCase → List (String × String)
  | .differentiatingSpermatogonium => [("next_stage", "primary_spermatocyte"), ("principal_process", "mitotic_differentiation_and_dna_replication")]
  | .primarySpermatocyte => [("next_stage", "secondary_spermatocytes"), ("principal_process", "meiosis_i")]
  | .secondarySpermatocyte => [("next_stage", "spermatids"), ("principal_process", "meiosis_ii")]
  | .spermatid => [("next_stage", "spermatozoon"), ("principal_process", "spermiogenesis")]
theorem maleSpermatogenesisStageDifferentiatingSpermatogonium : maleSpermatogenesisStage .differentiatingSpermatogonium = [("next_stage", "primary_spermatocyte"), ("principal_process", "mitotic_differentiation_and_dna_replication")] := rfl
theorem maleSpermatogenesisStagePrimarySpermatocyte : maleSpermatogenesisStage .primarySpermatocyte = [("next_stage", "secondary_spermatocytes"), ("principal_process", "meiosis_i")] := rfl
theorem maleSpermatogenesisStageSecondarySpermatocyte : maleSpermatogenesisStage .secondarySpermatocyte = [("next_stage", "spermatids"), ("principal_process", "meiosis_ii")] := rfl
theorem maleSpermatogenesisStageSpermatid : maleSpermatogenesisStage .spermatid = [("next_stage", "spermatozoon"), ("principal_process", "spermiogenesis")] := rfl

inductive MaleMeiosisStateCase where | spermatogoniumG1 | primarySpermatocytePostS | secondarySpermatocyte | spermatid | spermatozoon deriving DecidableEq, Repr
def maleMeiosisState : MaleMeiosisStateCase → List (String × String)
  | .spermatogoniumG1 => [("chromosome_sets", "2"), ("dna_content_c", "2")]
  | .primarySpermatocytePostS => [("chromosome_sets", "2"), ("dna_content_c", "4")]
  | .secondarySpermatocyte => [("chromosome_sets", "1"), ("dna_content_c", "2")]
  | .spermatid => [("chromosome_sets", "1"), ("dna_content_c", "1")]
  | .spermatozoon => [("chromosome_sets", "1"), ("dna_content_c", "1")]
theorem maleMeiosisStateSpermatogoniumG1 : maleMeiosisState .spermatogoniumG1 = [("chromosome_sets", "2"), ("dna_content_c", "2")] := rfl
theorem maleMeiosisStatePrimarySpermatocytePostS : maleMeiosisState .primarySpermatocytePostS = [("chromosome_sets", "2"), ("dna_content_c", "4")] := rfl
theorem maleMeiosisStateSecondarySpermatocyte : maleMeiosisState .secondarySpermatocyte = [("chromosome_sets", "1"), ("dna_content_c", "2")] := rfl
theorem maleMeiosisStateSpermatid : maleMeiosisState .spermatid = [("chromosome_sets", "1"), ("dna_content_c", "1")] := rfl
theorem maleMeiosisStateSpermatozoon : maleMeiosisState .spermatozoon = [("chromosome_sets", "1"), ("dna_content_c", "1")] := rfl

inductive MaleSertoliFunctionCase where | barrier | androgenEnvironment | feedback | structuralSupport | clearance deriving DecidableEq, Repr
def maleSertoliFunction : MaleSertoliFunctionCase → List (String × String)
  | .barrier => [("mechanism", "inter_sertoli_tight_junctions")]
  | .androgenEnvironment => [("mechanism", "androgen_binding_protein")]
  | .feedback => [("mechanism", "inhibin_related_fsh_inhibition")]
  | .structuralSupport => [("mechanism", "support_and_nutrient_exchange")]
  | .clearance => [("mechanism", "phagocytosis_of_residual_material")]
theorem maleSertoliFunctionBarrier : maleSertoliFunction .barrier = [("mechanism", "inter_sertoli_tight_junctions")] := rfl
theorem maleSertoliFunctionAndrogenEnvironment : maleSertoliFunction .androgenEnvironment = [("mechanism", "androgen_binding_protein")] := rfl
theorem maleSertoliFunctionFeedback : maleSertoliFunction .feedback = [("mechanism", "inhibin_related_fsh_inhibition")] := rfl
theorem maleSertoliFunctionStructuralSupport : maleSertoliFunction .structuralSupport = [("mechanism", "support_and_nutrient_exchange")] := rfl
theorem maleSertoliFunctionClearance : maleSertoliFunction .clearance = [("mechanism", "phagocytosis_of_residual_material")] := rfl

inductive MaleSpermMaturationCase where | testis | epididymis | capacitation deriving DecidableEq, Repr
def maleSpermMaturation : MaleSpermMaturationCase → List (String × String)
  | .testis => [("principal_event", "spermiogenesis")]
  | .epididymis => [("principal_event", "functional_maturation_and_storage")]
  | .capacitation => [("principal_event", "functional_changes_enabling_fertilization")]
theorem maleSpermMaturationTestis : maleSpermMaturation .testis = [("principal_event", "spermiogenesis")] := rfl
theorem maleSpermMaturationEpididymis : maleSpermMaturation .epididymis = [("principal_event", "functional_maturation_and_storage")] := rfl
theorem maleSpermMaturationCapacitation : maleSpermMaturation .capacitation = [("principal_event", "functional_changes_enabling_fertilization")] := rfl

inductive MaleAndrogenConversionCase where | fiveAlphaReductase | aromatase deriving DecidableEq, Repr
def maleAndrogenConversion : MaleAndrogenConversionCase → List (String × String)
  | .fiveAlphaReductase => [("substrate", "testosterone"), ("product", "dihydrotestosterone")]
  | .aromatase => [("substrate", "testosterone"), ("product", "estradiol")]
theorem maleAndrogenConversionFiveAlphaReductase : maleAndrogenConversion .fiveAlphaReductase = [("substrate", "testosterone"), ("product", "dihydrotestosterone")] := rfl
theorem maleAndrogenConversionAromatase : maleAndrogenConversion .aromatase = [("substrate", "testosterone"), ("product", "estradiol")] := rfl

inductive MaleAndrogenReceptorCase where | genomic | nongenomic deriving DecidableEq, Repr
def maleAndrogenReceptor : MaleAndrogenReceptorCase → List (String × String)
  | .genomic => [("representative_mechanism", "androgen_receptor_mediated_gene_regulation")]
  | .nongenomic => [("representative_mechanism", "rapid_cell_signaling")]
theorem maleAndrogenReceptorGenomic : maleAndrogenReceptor .genomic = [("representative_mechanism", "androgen_receptor_mediated_gene_regulation")] := rfl
theorem maleAndrogenReceptorNongenomic : maleAndrogenReceptor .nongenomic = [("representative_mechanism", "rapid_cell_signaling")] := rfl

inductive MaleHpgForwardCase where | pulsatileGnrh | fsh | lh deriving DecidableEq, Repr
def maleHpgForward : MaleHpgForwardCase → List (String × String)
  | .pulsatileGnrh => [("target", "pituitary_gonadotroph"), ("principal_effect", "fsh_lh_release")]
  | .fsh => [("target", "sertoli"), ("principal_effect", "support_spermatogenesis")]
  | .lh => [("target", "leydig"), ("principal_effect", "testosterone_synthesis")]
theorem maleHpgForwardPulsatileGnrh : maleHpgForward .pulsatileGnrh = [("target", "pituitary_gonadotroph"), ("principal_effect", "fsh_lh_release")] := rfl
theorem maleHpgForwardFsh : maleHpgForward .fsh = [("target", "sertoli"), ("principal_effect", "support_spermatogenesis")] := rfl
theorem maleHpgForwardLh : maleHpgForward .lh = [("target", "leydig"), ("principal_effect", "testosterone_synthesis")] := rfl

inductive MaleHpgFeedbackCase where | androgenFeedback | inhibinFeedback deriving DecidableEq, Repr
def maleHpgFeedback : MaleHpgFeedbackCase → List (String × String)
  | .androgenFeedback => [("dominant_feedback", "gnrh_lh_inhibition")]
  | .inhibinFeedback => [("dominant_feedback", "preferential_fsh_inhibition")]
theorem maleHpgFeedbackAndrogenFeedback : maleHpgFeedback .androgenFeedback = [("dominant_feedback", "gnrh_lh_inhibition")] := rfl
theorem maleHpgFeedbackInhibinFeedback : maleHpgFeedback .inhibinFeedback = [("dominant_feedback", "preferential_fsh_inhibition")] := rfl

inductive FemaleOocyteStageCase where | primaryOocyte | secondaryOocyte | completedMeiosisIi deriving DecidableEq, Repr
def femaleOocyteStage : FemaleOocyteStageCase → List (String × String)
  | .primaryOocyte => [("arrest_or_state", "prophase_i"), ("next_event", "meiotic_resumption_near_ovulation")]
  | .secondaryOocyte => [("arrest_or_state", "metaphase_ii"), ("next_event", "completion_of_meiosis_ii_after_activation")]
  | .completedMeiosisIi => [("arrest_or_state", "haploid_ovum"), ("next_event", "pronuclear_stage_if_fertilized")]
theorem femaleOocyteStagePrimaryOocyte : femaleOocyteStage .primaryOocyte = [("arrest_or_state", "prophase_i"), ("next_event", "meiotic_resumption_near_ovulation")] := rfl
theorem femaleOocyteStageSecondaryOocyte : femaleOocyteStage .secondaryOocyte = [("arrest_or_state", "metaphase_ii"), ("next_event", "completion_of_meiosis_ii_after_activation")] := rfl
theorem femaleOocyteStageCompletedMeiosisIi : femaleOocyteStage .completedMeiosisIi = [("arrest_or_state", "haploid_ovum"), ("next_event", "pronuclear_stage_if_fertilized")] := rfl

inductive FemaleOocyteMeiosisStateCase where | primaryOocytePostS | secondaryOocyte | ovumAfterMeiosisIi deriving DecidableEq, Repr
def femaleOocyteMeiosisState : FemaleOocyteMeiosisStateCase → List (String × String)
  | .primaryOocytePostS => [("chromosome_sets", "2"), ("dna_content_c", "4")]
  | .secondaryOocyte => [("chromosome_sets", "1"), ("dna_content_c", "2")]
  | .ovumAfterMeiosisIi => [("chromosome_sets", "1"), ("dna_content_c", "1")]
theorem femaleOocyteMeiosisStatePrimaryOocytePostS : femaleOocyteMeiosisState .primaryOocytePostS = [("chromosome_sets", "2"), ("dna_content_c", "4")] := rfl
theorem femaleOocyteMeiosisStateSecondaryOocyte : femaleOocyteMeiosisState .secondaryOocyte = [("chromosome_sets", "1"), ("dna_content_c", "2")] := rfl
theorem femaleOocyteMeiosisStateOvumAfterMeiosisIi : femaleOocyteMeiosisState .ovumAfterMeiosisIi = [("chromosome_sets", "1"), ("dna_content_c", "1")] := rfl

inductive FemaleFollicleStageCase where | primordial | primary | antral | mature deriving DecidableEq, Repr
def femaleFollicleStage : FemaleFollicleStageCase → List (String × String)
  | .primordial => [("feature", "primary_oocyte_with_flattened_pregranulosa_cells")]
  | .primary => [("feature", "cuboidal_granulosa_and_developing_zona")]
  | .antral => [("feature", "fluid_filled_antrum_and_theca")]
  | .mature => [("feature", "large_antrum_cumulus_and_corona")]
theorem femaleFollicleStagePrimordial : femaleFollicleStage .primordial = [("feature", "primary_oocyte_with_flattened_pregranulosa_cells")] := rfl
theorem femaleFollicleStagePrimary : femaleFollicleStage .primary = [("feature", "cuboidal_granulosa_and_developing_zona")] := rfl
theorem femaleFollicleStageAntral : femaleFollicleStage .antral = [("feature", "fluid_filled_antrum_and_theca")] := rfl
theorem femaleFollicleStageMature : femaleFollicleStage .mature = [("feature", "large_antrum_cumulus_and_corona")] := rfl

inductive FemaleFollicleRegulationCase where | earlyGrowth | laterGrowth | cyclicRecruitment | dominantSelection | atresia deriving DecidableEq, Repr
def femaleFollicleRegulation : FemaleFollicleRegulationCase → List (String × String)
  | .earlyGrowth => [("principal_feature", "relatively_gonadotropin_independent")]
  | .laterGrowth => [("principal_feature", "increasing_gonadotropin_support")]
  | .cyclicRecruitment => [("principal_feature", "fsh_dependent_antral_cohort")]
  | .dominantSelection => [("principal_feature", "differential_follicle_responsiveness")]
  | .atresia => [("principal_feature", "follicle_regression")]
theorem femaleFollicleRegulationEarlyGrowth : femaleFollicleRegulation .earlyGrowth = [("principal_feature", "relatively_gonadotropin_independent")] := rfl
theorem femaleFollicleRegulationLaterGrowth : femaleFollicleRegulation .laterGrowth = [("principal_feature", "increasing_gonadotropin_support")] := rfl
theorem femaleFollicleRegulationCyclicRecruitment : femaleFollicleRegulation .cyclicRecruitment = [("principal_feature", "fsh_dependent_antral_cohort")] := rfl
theorem femaleFollicleRegulationDominantSelection : femaleFollicleRegulation .dominantSelection = [("principal_feature", "differential_follicle_responsiveness")] := rfl
theorem femaleFollicleRegulationAtresia : femaleFollicleRegulation .atresia = [("principal_feature", "follicle_regression")] := rfl

inductive FemaleTwoCellCase where | thecaInterna | granulosa deriving DecidableEq, Repr
def femaleTwoCell : FemaleTwoCellCase → List (String × String)
  | .thecaInterna => [("principal_gonadotropin", "lh"), ("principal_product", "androgen_precursors"), ("process", "steroidogenesis")]
  | .granulosa => [("principal_gonadotropin", "fsh"), ("principal_product", "estrogens"), ("process", "aromatization")]
theorem femaleTwoCellThecaInterna : femaleTwoCell .thecaInterna = [("principal_gonadotropin", "lh"), ("principal_product", "androgen_precursors"), ("process", "steroidogenesis")] := rfl
theorem femaleTwoCellGranulosa : femaleTwoCell .granulosa = [("principal_gonadotropin", "fsh"), ("principal_product", "estrogens"), ("process", "aromatization")] := rfl

inductive FemaleOvarianStructureCase where | follicle | corpusLuteum | corpusAlbicans deriving DecidableEq, Repr
def femaleOvarianStructure : FemaleOvarianStructureCase → List (String × String)
  | .follicle => [("principal_role", "oocyte_support_and_estrogen_production")]
  | .corpusLuteum => [("principal_role", "progesterone_and_estrogen_production")]
  | .corpusAlbicans => [("principal_role", "fibrous_regression_remnant")]
theorem femaleOvarianStructureFollicle : femaleOvarianStructure .follicle = [("principal_role", "oocyte_support_and_estrogen_production")] := rfl
theorem femaleOvarianStructureCorpusLuteum : femaleOvarianStructure .corpusLuteum = [("principal_role", "progesterone_and_estrogen_production")] := rfl
theorem femaleOvarianStructureCorpusAlbicans : femaleOvarianStructure .corpusAlbicans = [("principal_role", "fibrous_regression_remnant")] := rfl

inductive FemaleOvulationTriggerCase where | matureFollicleSustainedEstradiol | positiveFeedback | lhSurge deriving DecidableEq, Repr
def femaleOvulationTrigger : FemaleOvulationTriggerCase → List (String × String)
  | .matureFollicleSustainedEstradiol => [("next_event", "positive_feedback")]
  | .positiveFeedback => [("next_event", "lh_surge")]
  | .lhSurge => [("next_event", "ovulatory_and_luteinization_processes")]
theorem femaleOvulationTriggerMatureFollicleSustainedEstradiol : femaleOvulationTrigger .matureFollicleSustainedEstradiol = [("next_event", "positive_feedback")] := rfl
theorem femaleOvulationTriggerPositiveFeedback : femaleOvulationTrigger .positiveFeedback = [("next_event", "lh_surge")] := rfl
theorem femaleOvulationTriggerLhSurge : femaleOvulationTrigger .lhSurge = [("next_event", "ovulatory_and_luteinization_processes")] := rfl

inductive FemaleHormonalEffectCase where | endometriumEstrogen | endometriumProgesteroneAfterPriming | cervicalMucusEstrogen | cervicalMucusProgesterone | uterineMuscleProgesterone | breastEstrogen | breastProgesteroneContext deriving DecidableEq, Repr
def femaleHormonalEffect : FemaleHormonalEffectCase → List (String × String)
  | .endometriumEstrogen => [("principal_tendency", "proliferation")]
  | .endometriumProgesteroneAfterPriming => [("principal_tendency", "secretory_differentiation")]
  | .cervicalMucusEstrogen => [("principal_tendency", "relatively_thinner")]
  | .cervicalMucusProgesterone => [("principal_tendency", "relatively_thicker")]
  | .uterineMuscleProgesterone => [("principal_tendency", "reduced_excitability")]
  | .breastEstrogen => [("principal_tendency", "ductal_development")]
  | .breastProgesteroneContext => [("principal_tendency", "lobuloalveolar_development_support")]
theorem femaleHormonalEffectEndometriumEstrogen : femaleHormonalEffect .endometriumEstrogen = [("principal_tendency", "proliferation")] := rfl
theorem femaleHormonalEffectEndometriumProgesteroneAfterPriming : femaleHormonalEffect .endometriumProgesteroneAfterPriming = [("principal_tendency", "secretory_differentiation")] := rfl
theorem femaleHormonalEffectCervicalMucusEstrogen : femaleHormonalEffect .cervicalMucusEstrogen = [("principal_tendency", "relatively_thinner")] := rfl
theorem femaleHormonalEffectCervicalMucusProgesterone : femaleHormonalEffect .cervicalMucusProgesterone = [("principal_tendency", "relatively_thicker")] := rfl
theorem femaleHormonalEffectUterineMuscleProgesterone : femaleHormonalEffect .uterineMuscleProgesterone = [("principal_tendency", "reduced_excitability")] := rfl
theorem femaleHormonalEffectBreastEstrogen : femaleHormonalEffect .breastEstrogen = [("principal_tendency", "ductal_development")] := rfl
theorem femaleHormonalEffectBreastProgesteroneContext : femaleHormonalEffect .breastProgesteroneContext = [("principal_tendency", "lobuloalveolar_development_support")] := rfl

inductive FemaleEndometrialPhaseCase where | menstrual | proliferative | secretory deriving DecidableEq, Repr
def femaleEndometrialPhase : FemaleEndometrialPhaseCase → List (String × String)
  | .menstrual => [("hormonal_context", "withdrawal_of_ovarian_steroids"), ("tissue_feature", "functional_layer_shedding")]
  | .proliferative => [("hormonal_context", "estrogen_related_signal"), ("tissue_feature", "repair_and_proliferation")]
  | .secretory => [("hormonal_context", "progesterone_after_estrogen_priming"), ("tissue_feature", "glandular_secretory_differentiation")]
theorem femaleEndometrialPhaseMenstrual : femaleEndometrialPhase .menstrual = [("hormonal_context", "withdrawal_of_ovarian_steroids"), ("tissue_feature", "functional_layer_shedding")] := rfl
theorem femaleEndometrialPhaseProliferative : femaleEndometrialPhase .proliferative = [("hormonal_context", "estrogen_related_signal"), ("tissue_feature", "repair_and_proliferation")] := rfl
theorem femaleEndometrialPhaseSecretory : femaleEndometrialPhase .secretory = [("hormonal_context", "progesterone_after_estrogen_priming"), ("tissue_feature", "glandular_secretory_differentiation")] := rfl

inductive FemaleCycleCorrespondenceCase where | earlyFollicular | laterFollicular | luteal deriving DecidableEq, Repr
def femaleCycleCorrespondence : FemaleCycleCorrespondenceCase → List (String × String)
  | .earlyFollicular => [("endometrial_phase", "menstrual_or_early_repair")]
  | .laterFollicular => [("endometrial_phase", "proliferative")]
  | .luteal => [("endometrial_phase", "secretory")]
theorem femaleCycleCorrespondenceEarlyFollicular : femaleCycleCorrespondence .earlyFollicular = [("endometrial_phase", "menstrual_or_early_repair")] := rfl
theorem femaleCycleCorrespondenceLaterFollicular : femaleCycleCorrespondence .laterFollicular = [("endometrial_phase", "proliferative")] := rfl
theorem femaleCycleCorrespondenceLuteal : femaleCycleCorrespondence .luteal = [("endometrial_phase", "secretory")] := rfl

inductive FemaleHpgFeedbackCase where | ordinaryOvarianSteroids | sustainedPreovulatoryEstradiol | lutealSteroids | inhibin deriving DecidableEq, Repr
def femaleHpgFeedback : FemaleHpgFeedbackCase → List (String × String)
  | .ordinaryOvarianSteroids => [("dominant_tendency", "negative_feedback")]
  | .sustainedPreovulatoryEstradiol => [("dominant_tendency", "positive_feedback_lh_surge")]
  | .lutealSteroids => [("dominant_tendency", "negative_feedback")]
  | .inhibin => [("dominant_tendency", "preferential_fsh_inhibition")]
theorem femaleHpgFeedbackOrdinaryOvarianSteroids : femaleHpgFeedback .ordinaryOvarianSteroids = [("dominant_tendency", "negative_feedback")] := rfl
theorem femaleHpgFeedbackSustainedPreovulatoryEstradiol : femaleHpgFeedback .sustainedPreovulatoryEstradiol = [("dominant_tendency", "positive_feedback_lh_surge")] := rfl
theorem femaleHpgFeedbackLutealSteroids : femaleHpgFeedback .lutealSteroids = [("dominant_tendency", "negative_feedback")] := rfl
theorem femaleHpgFeedbackInhibin : femaleHpgFeedback .inhibin = [("dominant_tendency", "preferential_fsh_inhibition")] := rfl

inductive FemaleGnrhPatternCase where | physiologicalPulsatile | sustainedReceptorStimulation deriving DecidableEq, Repr
def femaleGnrhPattern : FemaleGnrhPatternCase → List (String × String)
  | .physiologicalPulsatile => [("representative_longer_term_response", "supports_gonadotropin_secretion")]
  | .sustainedReceptorStimulation => [("representative_longer_term_response", "desensitization_possible")]
theorem femaleGnrhPatternPhysiologicalPulsatile : femaleGnrhPattern .physiologicalPulsatile = [("representative_longer_term_response", "supports_gonadotropin_secretion")] := rfl
theorem femaleGnrhPatternSustainedReceptorStimulation : femaleGnrhPattern .sustainedReceptorStimulation = [("representative_longer_term_response", "desensitization_possible")] := rfl

inductive FemaleLutealOutcomeCase where | noPregnancyMaintenanceSignal | earlyPregnancyHcgSignal deriving DecidableEq, Repr
def femaleLutealOutcome : FemaleLutealOutcomeCase → List (String × String)
  | .noPregnancyMaintenanceSignal => [("luteal_tendency", "regression")]
  | .earlyPregnancyHcgSignal => [("luteal_tendency", "maintenance")]
theorem femaleLutealOutcomeNoPregnancyMaintenanceSignal : femaleLutealOutcome .noPregnancyMaintenanceSignal = [("luteal_tendency", "regression")] := rfl
theorem femaleLutealOutcomeEarlyPregnancyHcgSignal : femaleLutealOutcome .earlyPregnancyHcgSignal = [("luteal_tendency", "maintenance")] := rfl

inductive FemaleOvarianAgingCase where | reducedFollicularFeedback | variablePerimenopausalFunction deriving DecidableEq, Repr
def femaleOvarianAging : FemaleOvarianAgingCase → List (String × String)
  | .reducedFollicularFeedback => [("representative_axis_tendency", "gonadotropin_tendency_increase")]
  | .variablePerimenopausalFunction => [("representative_axis_tendency", "cycle_and_hormone_variability")]
theorem femaleOvarianAgingReducedFollicularFeedback : femaleOvarianAging .reducedFollicularFeedback = [("representative_axis_tendency", "gonadotropin_tendency_increase")] := rfl
theorem femaleOvarianAgingVariablePerimenopausalFunction : femaleOvarianAging .variablePerimenopausalFunction = [("representative_axis_tendency", "cycle_and_hormone_variability")] := rfl

inductive PregnancyFertilizationStageCase where | capacitation | acrosomeReaction | zonaInteraction | gameteMembraneFusion | corticalGranuleResponse | oocyteActivation | pronuclearStage deriving DecidableEq, Repr
def pregnancyFertilizationStage : PregnancyFertilizationStageCase → List (String × String)
  | .capacitation => [("principal_event", "functional_changes_supporting_fertilization")]
  | .acrosomeReaction => [("principal_event", "acrosomal_membrane_and_content_changes")]
  | .zonaInteraction => [("principal_event", "sperm_interaction_with_and_passage_of_zona")]
  | .gameteMembraneFusion => [("principal_event", "oocyte_activation")]
  | .corticalGranuleResponse => [("principal_event", "zona_modification_against_polyspermy")]
  | .oocyteActivation => [("principal_event", "completion_of_meiosis_ii")]
  | .pronuclearStage => [("principal_event", "maternal_paternal_genetic_contribution")]
theorem pregnancyFertilizationStageCapacitation : pregnancyFertilizationStage .capacitation = [("principal_event", "functional_changes_supporting_fertilization")] := rfl
theorem pregnancyFertilizationStageAcrosomeReaction : pregnancyFertilizationStage .acrosomeReaction = [("principal_event", "acrosomal_membrane_and_content_changes")] := rfl
theorem pregnancyFertilizationStageZonaInteraction : pregnancyFertilizationStage .zonaInteraction = [("principal_event", "sperm_interaction_with_and_passage_of_zona")] := rfl
theorem pregnancyFertilizationStageGameteMembraneFusion : pregnancyFertilizationStage .gameteMembraneFusion = [("principal_event", "oocyte_activation")] := rfl
theorem pregnancyFertilizationStageCorticalGranuleResponse : pregnancyFertilizationStage .corticalGranuleResponse = [("principal_event", "zona_modification_against_polyspermy")] := rfl
theorem pregnancyFertilizationStageOocyteActivation : pregnancyFertilizationStage .oocyteActivation = [("principal_event", "completion_of_meiosis_ii")] := rfl
theorem pregnancyFertilizationStagePronuclearStage : pregnancyFertilizationStage .pronuclearStage = [("principal_event", "maternal_paternal_genetic_contribution")] := rfl

inductive PregnancyPreimplantationCase where | zygote | cleavageStages | morula | blastocyst deriving DecidableEq, Repr
def pregnancyPreimplantation : PregnancyPreimplantationCase → List (String × String)
  | .zygote => [("next_stage", "cleavage_stages")]
  | .cleavageStages => [("next_stage", "morula")]
  | .morula => [("next_stage", "blastocyst")]
  | .blastocyst => [("next_stage", "implantation_process_if_conditions_permit")]
theorem pregnancyPreimplantationZygote : pregnancyPreimplantation .zygote = [("next_stage", "cleavage_stages")] := rfl
theorem pregnancyPreimplantationCleavageStages : pregnancyPreimplantation .cleavageStages = [("next_stage", "morula")] := rfl
theorem pregnancyPreimplantationMorula : pregnancyPreimplantation .morula = [("next_stage", "blastocyst")] := rfl
theorem pregnancyPreimplantationBlastocyst : pregnancyPreimplantation .blastocyst = [("next_stage", "implantation_process_if_conditions_permit")] := rfl

inductive PregnancyImplantationSyncCase where | neitherReady | embryoOnlyReady | endometriumOnlyReady | bothReady deriving DecidableEq, Repr
def pregnancyImplantationSync : PregnancyImplantationSyncCase → List (String × String)
  | .neitherReady => [("model_result", "necessary_conditions_not_met")]
  | .embryoOnlyReady => [("model_result", "necessary_conditions_not_met")]
  | .endometriumOnlyReady => [("model_result", "necessary_conditions_not_met")]
  | .bothReady => [("model_result", "two_prerequisites_met_not_sufficient")]
theorem pregnancyImplantationSyncNeitherReady : pregnancyImplantationSync .neitherReady = [("model_result", "necessary_conditions_not_met")] := rfl
theorem pregnancyImplantationSyncEmbryoOnlyReady : pregnancyImplantationSync .embryoOnlyReady = [("model_result", "necessary_conditions_not_met")] := rfl
theorem pregnancyImplantationSyncEndometriumOnlyReady : pregnancyImplantationSync .endometriumOnlyReady = [("model_result", "necessary_conditions_not_met")] := rfl
theorem pregnancyImplantationSyncBothReady : pregnancyImplantationSync .bothReady = [("model_result", "two_prerequisites_met_not_sufficient")] := rfl

inductive PregnancyImplantationStageCase where | apposition | adhesion | invasion deriving DecidableEq, Repr
def pregnancyImplantationStage : PregnancyImplantationStageCase → List (String × String)
  | .apposition => [("principal_event", "blastocyst_positioning_near_endometrium")]
  | .adhesion => [("principal_event", "attachment_to_receptive_endometrium")]
  | .invasion => [("principal_event", "trophoblast_penetration_and_placental_development")]
theorem pregnancyImplantationStageApposition : pregnancyImplantationStage .apposition = [("principal_event", "blastocyst_positioning_near_endometrium")] := rfl
theorem pregnancyImplantationStageAdhesion : pregnancyImplantationStage .adhesion = [("principal_event", "attachment_to_receptive_endometrium")] := rfl
theorem pregnancyImplantationStageInvasion : pregnancyImplantationStage .invasion = [("principal_event", "trophoblast_penetration_and_placental_development")] := rfl

inductive PregnancyLutealPlacentalShiftCase where | earlyLutealSupport | establishedPlacentalFunction deriving DecidableEq, Repr
def pregnancyLutealPlacentalShift : PregnancyLutealPlacentalShiftCase → List (String × String)
  | .earlyLutealSupport => [("principal_steroid_support", "corpus_luteum_supported_by_hcg")]
  | .establishedPlacentalFunction => [("principal_steroid_support", "placenta_major_steroid_source")]
theorem pregnancyLutealPlacentalShiftEarlyLutealSupport : pregnancyLutealPlacentalShift .earlyLutealSupport = [("principal_steroid_support", "corpus_luteum_supported_by_hcg")] := rfl
theorem pregnancyLutealPlacentalShiftEstablishedPlacentalFunction : pregnancyLutealPlacentalShift .establishedPlacentalFunction = [("principal_steroid_support", "placenta_major_steroid_source")] := rfl

inductive PregnancyPlacentalExchangeCase where | oxygenCarbonDioxide | glucose | aminoAcids deriving DecidableEq, Repr
def pregnancyPlacentalExchange : PregnancyPlacentalExchangeCase → List (String × String)
  | .oxygenCarbonDioxide => [("representative_mechanism", "diffusion")]
  | .glucose => [("representative_mechanism", "facilitated_transport")]
  | .aminoAcids => [("representative_mechanism", "transporter_mediated")]
theorem pregnancyPlacentalExchangeOxygenCarbonDioxide : pregnancyPlacentalExchange .oxygenCarbonDioxide = [("representative_mechanism", "diffusion")] := rfl
theorem pregnancyPlacentalExchangeGlucose : pregnancyPlacentalExchange .glucose = [("representative_mechanism", "facilitated_transport")] := rfl
theorem pregnancyPlacentalExchangeAminoAcids : pregnancyPlacentalExchange .aminoAcids = [("representative_mechanism", "transporter_mediated")] := rfl

inductive PregnancyPlacentalHormoneCase where | hcg | hpl | estrogens | progesterone deriving DecidableEq, Repr
def pregnancyPlacentalHormone : PregnancyPlacentalHormoneCase → List (String × String)
  | .hcg => [("representative_role", "early_corpus_luteum_support")]
  | .hpl => [("representative_role", "maternal_fetal_metabolic_adaptation")]
  | .estrogens => [("representative_role", "reproductive_tissue_adaptation")]
  | .progesterone => [("representative_role", "support_of_quiescent_uterine_environment")]
theorem pregnancyPlacentalHormoneHcg : pregnancyPlacentalHormone .hcg = [("representative_role", "early_corpus_luteum_support")] := rfl
theorem pregnancyPlacentalHormoneHpl : pregnancyPlacentalHormone .hpl = [("representative_role", "maternal_fetal_metabolic_adaptation")] := rfl
theorem pregnancyPlacentalHormoneEstrogens : pregnancyPlacentalHormone .estrogens = [("representative_role", "reproductive_tissue_adaptation")] := rfl
theorem pregnancyPlacentalHormoneProgesterone : pregnancyPlacentalHormone .progesterone = [("representative_role", "support_of_quiescent_uterine_environment")] := rfl

inductive PregnancyMaternalAdaptationCase where | bloodVolume | cardiacOutput | plasmaVsRedCellVolume | pulmonaryVentilation deriving DecidableEq, Repr
def pregnancyMaternalAdaptation : PregnancyMaternalAdaptationCase → List (String × String)
  | .bloodVolume => [("representative_tendency", "increase")]
  | .cardiacOutput => [("representative_tendency", "increase")]
  | .plasmaVsRedCellVolume => [("representative_tendency", "plasma_increase_relatively_greater")]
  | .pulmonaryVentilation => [("representative_tendency", "increase")]
theorem pregnancyMaternalAdaptationBloodVolume : pregnancyMaternalAdaptation .bloodVolume = [("representative_tendency", "increase")] := rfl
theorem pregnancyMaternalAdaptationCardiacOutput : pregnancyMaternalAdaptation .cardiacOutput = [("representative_tendency", "increase")] := rfl
theorem pregnancyMaternalAdaptationPlasmaVsRedCellVolume : pregnancyMaternalAdaptation .plasmaVsRedCellVolume = [("representative_tendency", "plasma_increase_relatively_greater")] := rfl
theorem pregnancyMaternalAdaptationPulmonaryVentilation : pregnancyMaternalAdaptation .pulmonaryVentilation = [("representative_tendency", "increase")] := rfl

inductive PregnancyUterinePhaseCase where | quiescence | activation | contraction | involution deriving DecidableEq, Repr
def pregnancyUterinePhase : PregnancyUterinePhaseCase → List (String × String)
  | .quiescence => [("representative_state", "relatively_low_contractile_activity")]
  | .activation => [("representative_state", "increased_responsiveness_and_connectivity")]
  | .contraction => [("representative_state", "coordinated_labor_activity")]
  | .involution => [("representative_state", "postpartum_recovery")]
theorem pregnancyUterinePhaseQuiescence : pregnancyUterinePhase .quiescence = [("representative_state", "relatively_low_contractile_activity")] := rfl
theorem pregnancyUterinePhaseActivation : pregnancyUterinePhase .activation = [("representative_state", "increased_responsiveness_and_connectivity")] := rfl
theorem pregnancyUterinePhaseContraction : pregnancyUterinePhase .contraction = [("representative_state", "coordinated_labor_activity")] := rfl
theorem pregnancyUterinePhaseInvolution : pregnancyUterinePhase .involution = [("representative_state", "postpartum_recovery")] := rfl

inductive PregnancyLaborFeedbackCase where | laborCervicalStretch | oxytocinSignal | contractionRelatedMechanicalFeedback deriving DecidableEq, Repr
def pregnancyLaborFeedback : PregnancyLaborFeedbackCase → List (String × String)
  | .laborCervicalStretch => [("associated_event", "neuroendocrine_oxytocin_release")]
  | .oxytocinSignal => [("associated_event", "uterine_contraction")]
  | .contractionRelatedMechanicalFeedback => [("associated_event", "reinforced_afferent_input")]
theorem pregnancyLaborFeedbackLaborCervicalStretch : pregnancyLaborFeedback .laborCervicalStretch = [("associated_event", "neuroendocrine_oxytocin_release")] := rfl
theorem pregnancyLaborFeedbackOxytocinSignal : pregnancyLaborFeedback .oxytocinSignal = [("associated_event", "uterine_contraction")] := rfl
theorem pregnancyLaborFeedbackContractionRelatedMechanicalFeedback : pregnancyLaborFeedback .contractionRelatedMechanicalFeedback = [("associated_event", "reinforced_afferent_input")] := rfl

inductive PregnancyLaborRegulationCase where | fetalPlacental | uterineTissue | localProstaglandin | maternalOxytocin deriving DecidableEq, Repr
def pregnancyLaborRegulation : PregnancyLaborRegulationCase → List (String × String)
  | .fetalPlacental => [("representative_contribution", "developmental_and_endocrine_signals")]
  | .uterineTissue => [("representative_contribution", "functional_progesterone_withdrawal_and_responsiveness")]
  | .localProstaglandin => [("representative_contribution", "contractile_and_cervical_remodeling_signals")]
  | .maternalOxytocin => [("representative_contribution", "contraction_amplification")]
theorem pregnancyLaborRegulationFetalPlacental : pregnancyLaborRegulation .fetalPlacental = [("representative_contribution", "developmental_and_endocrine_signals")] := rfl
theorem pregnancyLaborRegulationUterineTissue : pregnancyLaborRegulation .uterineTissue = [("representative_contribution", "functional_progesterone_withdrawal_and_responsiveness")] := rfl
theorem pregnancyLaborRegulationLocalProstaglandin : pregnancyLaborRegulation .localProstaglandin = [("representative_contribution", "contractile_and_cervical_remodeling_signals")] := rfl
theorem pregnancyLaborRegulationMaternalOxytocin : pregnancyLaborRegulation .maternalOxytocin = [("representative_contribution", "contraction_amplification")] := rfl

inductive SexualMaturationAxisCase where | prepubertalTypical | pubertalActivation deriving DecidableEq, Repr
def sexualMaturationAxis : SexualMaturationAxisCase → List (String × String)
  | .prepubertalTypical => [("representative_axis_feature", "relatively_low_axis_activity")]
  | .pubertalActivation => [("representative_axis_feature", "increased_pulsatile_hpg_activity")]
theorem sexualMaturationAxisPrepubertalTypical : sexualMaturationAxis .prepubertalTypical = [("representative_axis_feature", "relatively_low_axis_activity")] := rfl
theorem sexualMaturationAxisPubertalActivation : sexualMaturationAxis .pubertalActivation = [("representative_axis_feature", "increased_pulsatile_hpg_activity")] := rfl

inductive SexualAutonomicReflexCase where | erectileTissueVasodilation | emission | expulsiveMuscleReflex deriving DecidableEq, Repr
def sexualAutonomicReflex : SexualAutonomicReflexCase → List (String × String)
  | .erectileTissueVasodilation => [("representative_system", "parasympathetic_and_local_nitrergic")]
  | .emission => [("representative_system", "sympathetic")]
  | .expulsiveMuscleReflex => [("representative_system", "somatic_motor")]
theorem sexualAutonomicReflexErectileTissueVasodilation : sexualAutonomicReflex .erectileTissueVasodilation = [("representative_system", "parasympathetic_and_local_nitrergic")] := rfl
theorem sexualAutonomicReflexEmission : sexualAutonomicReflex .emission = [("representative_system", "sympathetic")] := rfl
theorem sexualAutonomicReflexExpulsiveMuscleReflex : sexualAutonomicReflex .expulsiveMuscleReflex = [("representative_system", "somatic_motor")] := rfl

inductive SexualContraceptionMechanismCase where | barrier | ovulationSuppression | gameteTransportInterruption deriving DecidableEq, Repr
def sexualContraceptionMechanism : SexualContraceptionMechanismCase → List (String × String)
  | .barrier => [("principal_stage_affected", "gamete_contact")]
  | .ovulationSuppression => [("principal_stage_affected", "ovulation")]
  | .gameteTransportInterruption => [("principal_stage_affected", "gamete_transport")]
theorem sexualContraceptionMechanismBarrier : sexualContraceptionMechanism .barrier = [("principal_stage_affected", "gamete_contact")] := rfl
theorem sexualContraceptionMechanismOvulationSuppression : sexualContraceptionMechanism .ovulationSuppression = [("principal_stage_affected", "ovulation")] := rfl
theorem sexualContraceptionMechanismGameteTransportInterruption : sexualContraceptionMechanism .gameteTransportInterruption = [("principal_stage_affected", "gamete_transport")] := rfl

-- Precise bookkeeping under the declared ideal cell-lineage assumptions.
def spermYield (n : Int) : Int × Int := (2*n,4*n)
theorem spermFour (n : Int) : (spermYield n).2=4*n := rfl
theorem spermTwo (n : Int) : (spermYield n).1=2*n := rfl
theorem spermAdditive (a b : Int) :
    (spermYield (a+b)).1=(spermYield a).1+(spermYield b).1 ∧
    (spermYield (a+b)).2=(spermYield a).2+(spermYield b).2 := by
  simp [spermYield,Int.mul_add]
theorem spermZero : spermYield 0=(0,0) := rfl

def ovumYield (n : Int) : Int := n
theorem ovumOne (n : Int) : ovumYield n=n := rfl
theorem ovumZero : ovumYield 0=0 := rfl
theorem ovumAdditive (a b : Int) : ovumYield (a+b)=ovumYield a + ovumYield b := rfl
theorem idealYieldContrast (n : Int) :
    (spermYield n).2=4*ovumYield n := rfl

def zygoteChromosomes (haploid : Int) : Int := 2*haploid
theorem zygoteDouble (n : Int) : zygoteChromosomes n=n+n := by unfold zygoteChromosomes; omega
theorem zygoteHuman : zygoteChromosomes 23=46 := rfl
theorem zygoteAdditive (a b : Int) : zygoteChromosomes (a+b)=zygoteChromosomes a+zygoteChromosomes b := by unfold zygoteChromosomes; omega

-- Cross-check the actual model values rather than placing clinical assertions in the kernel.
def fieldValue (key : String) (fields : List (String × String)) : Option String :=
  (fields.find? (fun p => p.1 == key)).map Prod.snd
theorem matureGametesSamePloidy :
  maleMeiosisState .spermatozoon=femaleOocyteMeiosisState .ovumAfterMeiosisIi := rfl
theorem malePrimarySecondarySetsDiffer :
  fieldValue "chromosome_sets" (maleMeiosisState .primarySpermatocytePostS) ≠
  fieldValue "chromosome_sets" (maleMeiosisState .secondarySpermatocyte) := by decide
theorem twoCellGonadotropinsDiffer :
  fieldValue "principal_gonadotropin" (femaleTwoCell .thecaInterna) ≠
  fieldValue "principal_gonadotropin" (femaleTwoCell .granulosa) := by decide
theorem feedbackDependsOnContext :
  femaleHpgFeedback .ordinaryOvarianSteroids ≠ femaleHpgFeedback .sustainedPreovulatoryEstradiol := by decide
theorem partialImplantationReadiness :
  pregnancyImplantationSync .embryoOnlyReady=pregnancyImplantationSync .endometriumOnlyReady := rfl
theorem bothReadyNotGuarantee :
  fieldValue "model_result" (pregnancyImplantationSync .bothReady)=some "two_prerequisites_met_not_sufficient" := rfl
end Reproduction
