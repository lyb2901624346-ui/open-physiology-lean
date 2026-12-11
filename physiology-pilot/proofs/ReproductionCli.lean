import Reproduction
import CellCli
import RespirationCli
namespace ReproductionCli
open Reproduction
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def frac (n d : Int) (unit : String) := ok [("numerator",toString n),("denominator",toString d),("unit",q unit)]
def runReproductionRule : List String → Except String String
 | ["reproduction.male.testis_cells",x] => do
   match ← choose x ([("germ", .germ), ("sertoli", .sertoli), ("leydig", .leydig)] : List (String × MaleTestisCellsCase)) with
   | some v => return ok ((maleTestisCells v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.spermatogenesis_stage",x] => do
   match ← choose x ([("differentiating_spermatogonium", .differentiatingSpermatogonium), ("primary_spermatocyte", .primarySpermatocyte), ("secondary_spermatocyte", .secondarySpermatocyte), ("spermatid", .spermatid)] : List (String × MaleSpermatogenesisStageCase)) with
   | some v => return ok ((maleSpermatogenesisStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.meiosis_state",x] => do
   match ← choose x ([("spermatogonium_g1", .spermatogoniumG1), ("primary_spermatocyte_post_s", .primarySpermatocytePostS), ("secondary_spermatocyte", .secondarySpermatocyte), ("spermatid", .spermatid), ("spermatozoon", .spermatozoon)] : List (String × MaleMeiosisStateCase)) with
   | some v => return ok ((maleMeiosisState v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.sertoli_function",x] => do
   match ← choose x ([("barrier", .barrier), ("androgen_environment", .androgenEnvironment), ("feedback", .feedback), ("structural_support", .structuralSupport), ("clearance", .clearance)] : List (String × MaleSertoliFunctionCase)) with
   | some v => return ok ((maleSertoliFunction v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.sperm_maturation",x] => do
   match ← choose x ([("testis", .testis), ("epididymis", .epididymis), ("capacitation", .capacitation)] : List (String × MaleSpermMaturationCase)) with
   | some v => return ok ((maleSpermMaturation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.androgen_conversion",x] => do
   match ← choose x ([("five_alpha_reductase", .fiveAlphaReductase), ("aromatase", .aromatase)] : List (String × MaleAndrogenConversionCase)) with
   | some v => return ok ((maleAndrogenConversion v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.androgen_receptor",x] => do
   match ← choose x ([("genomic", .genomic), ("nongenomic", .nongenomic)] : List (String × MaleAndrogenReceptorCase)) with
   | some v => return ok ((maleAndrogenReceptor v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.hpg_forward",x] => do
   match ← choose x ([("pulsatile_gnrh", .pulsatileGnrh), ("fsh", .fsh), ("lh", .lh)] : List (String × MaleHpgForwardCase)) with
   | some v => return ok ((maleHpgForward v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.hpg_feedback",x] => do
   match ← choose x ([("androgen_feedback", .androgenFeedback), ("inhibin_feedback", .inhibinFeedback)] : List (String × MaleHpgFeedbackCase)) with
   | some v => return ok ((maleHpgFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.oocyte_stage",x] => do
   match ← choose x ([("primary_oocyte", .primaryOocyte), ("secondary_oocyte", .secondaryOocyte), ("completed_meiosis_ii", .completedMeiosisIi)] : List (String × FemaleOocyteStageCase)) with
   | some v => return ok ((femaleOocyteStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.oocyte_meiosis_state",x] => do
   match ← choose x ([("primary_oocyte_post_s", .primaryOocytePostS), ("secondary_oocyte", .secondaryOocyte), ("ovum_after_meiosis_ii", .ovumAfterMeiosisIi)] : List (String × FemaleOocyteMeiosisStateCase)) with
   | some v => return ok ((femaleOocyteMeiosisState v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.follicle_stage",x] => do
   match ← choose x ([("primordial", .primordial), ("primary", .primary), ("antral", .antral), ("mature", .mature)] : List (String × FemaleFollicleStageCase)) with
   | some v => return ok ((femaleFollicleStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.follicle_regulation",x] => do
   match ← choose x ([("early_growth", .earlyGrowth), ("later_growth", .laterGrowth), ("cyclic_recruitment", .cyclicRecruitment), ("dominant_selection", .dominantSelection), ("atresia", .atresia)] : List (String × FemaleFollicleRegulationCase)) with
   | some v => return ok ((femaleFollicleRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.two_cell",x] => do
   match ← choose x ([("theca_interna", .thecaInterna), ("granulosa", .granulosa)] : List (String × FemaleTwoCellCase)) with
   | some v => return ok ((femaleTwoCell v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.ovarian_structure",x] => do
   match ← choose x ([("follicle", .follicle), ("corpus_luteum", .corpusLuteum), ("corpus_albicans", .corpusAlbicans)] : List (String × FemaleOvarianStructureCase)) with
   | some v => return ok ((femaleOvarianStructure v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.ovulation_trigger",x] => do
   match ← choose x ([("mature_follicle_sustained_estradiol", .matureFollicleSustainedEstradiol), ("positive_feedback", .positiveFeedback), ("lh_surge", .lhSurge)] : List (String × FemaleOvulationTriggerCase)) with
   | some v => return ok ((femaleOvulationTrigger v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.hormonal_effect",x] => do
   match ← choose x ([("endometrium_estrogen", .endometriumEstrogen), ("endometrium_progesterone_after_priming", .endometriumProgesteroneAfterPriming), ("cervical_mucus_estrogen", .cervicalMucusEstrogen), ("cervical_mucus_progesterone", .cervicalMucusProgesterone), ("uterine_muscle_progesterone", .uterineMuscleProgesterone), ("breast_estrogen", .breastEstrogen), ("breast_progesterone_context", .breastProgesteroneContext)] : List (String × FemaleHormonalEffectCase)) with
   | some v => return ok ((femaleHormonalEffect v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.endometrial_phase",x] => do
   match ← choose x ([("menstrual", .menstrual), ("proliferative", .proliferative), ("secretory", .secretory)] : List (String × FemaleEndometrialPhaseCase)) with
   | some v => return ok ((femaleEndometrialPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.cycle_correspondence",x] => do
   match ← choose x ([("early_follicular", .earlyFollicular), ("later_follicular", .laterFollicular), ("luteal", .luteal)] : List (String × FemaleCycleCorrespondenceCase)) with
   | some v => return ok ((femaleCycleCorrespondence v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.hpg_feedback",x] => do
   match ← choose x ([("ordinary_ovarian_steroids", .ordinaryOvarianSteroids), ("sustained_preovulatory_estradiol", .sustainedPreovulatoryEstradiol), ("luteal_steroids", .lutealSteroids), ("inhibin", .inhibin)] : List (String × FemaleHpgFeedbackCase)) with
   | some v => return ok ((femaleHpgFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.gnrh_pattern",x] => do
   match ← choose x ([("physiological_pulsatile", .physiologicalPulsatile), ("sustained_receptor_stimulation", .sustainedReceptorStimulation)] : List (String × FemaleGnrhPatternCase)) with
   | some v => return ok ((femaleGnrhPattern v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.luteal_outcome",x] => do
   match ← choose x ([("no_pregnancy_maintenance_signal", .noPregnancyMaintenanceSignal), ("early_pregnancy_hcg_signal", .earlyPregnancyHcgSignal)] : List (String × FemaleLutealOutcomeCase)) with
   | some v => return ok ((femaleLutealOutcome v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.female.ovarian_aging",x] => do
   match ← choose x ([("reduced_follicular_feedback", .reducedFollicularFeedback), ("variable_perimenopausal_function", .variablePerimenopausalFunction)] : List (String × FemaleOvarianAgingCase)) with
   | some v => return ok ((femaleOvarianAging v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.fertilization_stage",x] => do
   match ← choose x ([("capacitation", .capacitation), ("acrosome_reaction", .acrosomeReaction), ("zona_interaction", .zonaInteraction), ("gamete_membrane_fusion", .gameteMembraneFusion), ("cortical_granule_response", .corticalGranuleResponse), ("oocyte_activation", .oocyteActivation), ("pronuclear_stage", .pronuclearStage)] : List (String × PregnancyFertilizationStageCase)) with
   | some v => return ok ((pregnancyFertilizationStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.preimplantation",x] => do
   match ← choose x ([("zygote", .zygote), ("cleavage_stages", .cleavageStages), ("morula", .morula), ("blastocyst", .blastocyst)] : List (String × PregnancyPreimplantationCase)) with
   | some v => return ok ((pregnancyPreimplantation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.implantation_sync",x] => do
   match ← choose x ([("neither_ready", .neitherReady), ("embryo_only_ready", .embryoOnlyReady), ("endometrium_only_ready", .endometriumOnlyReady), ("both_ready", .bothReady)] : List (String × PregnancyImplantationSyncCase)) with
   | some v => return ok ((pregnancyImplantationSync v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.implantation_stage",x] => do
   match ← choose x ([("apposition", .apposition), ("adhesion", .adhesion), ("invasion", .invasion)] : List (String × PregnancyImplantationStageCase)) with
   | some v => return ok ((pregnancyImplantationStage v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.luteal_placental_shift",x] => do
   match ← choose x ([("early_luteal_support", .earlyLutealSupport), ("established_placental_function", .establishedPlacentalFunction)] : List (String × PregnancyLutealPlacentalShiftCase)) with
   | some v => return ok ((pregnancyLutealPlacentalShift v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.placental_exchange",x] => do
   match ← choose x ([("oxygen_carbon_dioxide", .oxygenCarbonDioxide), ("glucose", .glucose), ("amino_acids", .aminoAcids)] : List (String × PregnancyPlacentalExchangeCase)) with
   | some v => return ok ((pregnancyPlacentalExchange v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.placental_hormone",x] => do
   match ← choose x ([("hcg", .hcg), ("hpl", .hpl), ("estrogens", .estrogens), ("progesterone", .progesterone)] : List (String × PregnancyPlacentalHormoneCase)) with
   | some v => return ok ((pregnancyPlacentalHormone v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.maternal_adaptation",x] => do
   match ← choose x ([("blood_volume", .bloodVolume), ("cardiac_output", .cardiacOutput), ("plasma_vs_red_cell_volume", .plasmaVsRedCellVolume), ("pulmonary_ventilation", .pulmonaryVentilation)] : List (String × PregnancyMaternalAdaptationCase)) with
   | some v => return ok ((pregnancyMaternalAdaptation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.uterine_phase",x] => do
   match ← choose x ([("quiescence", .quiescence), ("activation", .activation), ("contraction", .contraction), ("involution", .involution)] : List (String × PregnancyUterinePhaseCase)) with
   | some v => return ok ((pregnancyUterinePhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.labor_feedback",x] => do
   match ← choose x ([("labor_cervical_stretch", .laborCervicalStretch), ("oxytocin_signal", .oxytocinSignal), ("contraction_related_mechanical_feedback", .contractionRelatedMechanicalFeedback)] : List (String × PregnancyLaborFeedbackCase)) with
   | some v => return ok ((pregnancyLaborFeedback v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.pregnancy.labor_regulation",x] => do
   match ← choose x ([("fetal_placental", .fetalPlacental), ("uterine_tissue", .uterineTissue), ("local_prostaglandin", .localProstaglandin), ("maternal_oxytocin", .maternalOxytocin)] : List (String × PregnancyLaborRegulationCase)) with
   | some v => return ok ((pregnancyLaborRegulation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.sexual.maturation_axis",x] => do
   match ← choose x ([("prepubertal_typical", .prepubertalTypical), ("pubertal_activation", .pubertalActivation)] : List (String × SexualMaturationAxisCase)) with
   | some v => return ok ((sexualMaturationAxis v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.sexual.autonomic_reflex",x] => do
   match ← choose x ([("erectile_tissue_vasodilation", .erectileTissueVasodilation), ("emission", .emission), ("expulsive_muscle_reflex", .expulsiveMuscleReflex)] : List (String × SexualAutonomicReflexCase)) with
   | some v => return ok ((sexualAutonomicReflex v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.sexual.contraception_mechanism",x] => do
   match ← choose x ([("barrier", .barrier), ("ovulation_suppression", .ovulationSuppression), ("gamete_transport_interruption", .gameteTransportInterruption)] : List (String × SexualContraceptionMechanismCase)) with
   | some v => return ok ((sexualContraceptionMechanism v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["reproduction.male.meiosis_yield",guard,primary_count] => do
   match ← parseBoolInput guard, ← parseIntInput primary_count with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       let (secondary,spermatid) := spermYield a
       return ok [("secondary_cells",toString secondary),("spermatid_cells",toString spermatid)]
   | _,_ => return statusJson "missing_input"
 | ["reproduction.female.oocyte_yield",guard,primary_count] => do
   match ← parseBoolInput guard, ← parseIntInput primary_count with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a<0 then return statusJson "invalid_input"
     else
       return ok [("functional_ovum_count",toString (ovumYield a))]
   | _,_ => return statusJson "missing_input"
 | ["reproduction.pregnancy.chromosomes",guard,haploid_chromosome_count] => do
   match ← parseBoolInput guard, ← parseIntInput haploid_chromosome_count with
   | some false,_ => return statusJson "outside_model"
   | some true,some a =>
     if a≤0 then return statusJson "invalid_input"
     else
       return ok [("combined_chromosome_count",toString (zygoteChromosomes a))]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown reproduction rule or wrong argument count"
end ReproductionCli
