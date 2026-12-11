import Std
namespace Digestion

-- Bounded teaching models. Proofs establish properties of the encoded model, not biological truth.

inductive Plexus where | myenteric | submucosal deriving DecidableEq, Repr
def neuralPlexus : Plexus → List (String × String)
  | .myenteric => [("location", "between_circular_longitudinal_muscle"), ("principal_target", "smooth_muscle_activity")]
  | .submucosal => [("location", "submucosa"), ("principal_target", "gland_and_epithelial_function")]
theorem neuralPlexusMyenteric : neuralPlexus .myenteric = [("location", "between_circular_longitudinal_muscle"), ("principal_target", "smooth_muscle_activity")] := rfl
theorem neuralPlexusSubmucosal : neuralPlexus .submucosal = [("location", "submucosa"), ("principal_target", "gland_and_epithelial_function")] := rfl

inductive Hormone where | gastrin | cck | secretin | gip | motilin deriving DecidableEq, Repr
def hormoneProfile : Hormone → List (String × String)
  | .gastrin => [("cell", "G"), ("site", "antrum_duodenum"), ("stimulus", "protein_products_vagal_signals_distension"), ("principal_effect", "acid_pepsinogen_increase_emptying_delay")]
  | .cck => [("cell", "I"), ("site", "upper_small_intestine"), ("stimulus", "protein_products_fatty_acids"), ("principal_effect", "pancreatic_enzymes_gallbladder_contraction")]
  | .secretin => [("cell", "S"), ("site", "upper_small_intestine"), ("stimulus", "acid_fatty_acids"), ("principal_effect", "bicarbonate_rich_pancreatic_biliary_secretion")]
  | .gip => [("cell", "K"), ("site", "upper_small_intestine"), ("stimulus", "glucose_fatty_acids_amino_acids"), ("principal_effect", "insulin_increase_gastric_secretion_inhibition")]
  | .motilin => [("cell", "Mo"), ("site", "small_intestine"), ("stimulus", "vagal_signals_acid_fat"), ("principal_effect", "interdigestive_motility")]
theorem hormoneProfileGastrin : hormoneProfile .gastrin = [("cell", "G"), ("site", "antrum_duodenum"), ("stimulus", "protein_products_vagal_signals_distension"), ("principal_effect", "acid_pepsinogen_increase_emptying_delay")] := rfl
theorem hormoneProfileCck : hormoneProfile .cck = [("cell", "I"), ("site", "upper_small_intestine"), ("stimulus", "protein_products_fatty_acids"), ("principal_effect", "pancreatic_enzymes_gallbladder_contraction")] := rfl
theorem hormoneProfileSecretin : hormoneProfile .secretin = [("cell", "S"), ("site", "upper_small_intestine"), ("stimulus", "acid_fatty_acids"), ("principal_effect", "bicarbonate_rich_pancreatic_biliary_secretion")] := rfl
theorem hormoneProfileGip : hormoneProfile .gip = [("cell", "K"), ("site", "upper_small_intestine"), ("stimulus", "glucose_fatty_acids_amino_acids"), ("principal_effect", "insulin_increase_gastric_secretion_inhibition")] := rfl
theorem hormoneProfileMotilin : hormoneProfile .motilin = [("cell", "Mo"), ("site", "small_intestine"), ("stimulus", "vagal_signals_acid_fat"), ("principal_effect", "interdigestive_motility")] := rfl

inductive SalivaControl where | parasympathetic | sympathetic deriving DecidableEq, Repr
def oralSalivaControl : SalivaControl → List (String × String)
  | .parasympathetic => [("quantity", "more"), ("consistency", "watery_low_solids")]
  | .sympathetic => [("quantity", "less"), ("consistency", "viscous_high_solids")]
theorem oralSalivaControlParasympathetic : oralSalivaControl .parasympathetic = [("quantity", "more"), ("consistency", "watery_low_solids")] := rfl
theorem oralSalivaControlSympathetic : oralSalivaControl .sympathetic = [("quantity", "less"), ("consistency", "viscous_high_solids")] := rfl

inductive SwallowPhase where | oral | pharyngeal | esophageal deriving DecidableEq, Repr
def oralSwallowPhase : SwallowPhase → List (String × String)
  | .oral => [("control", "voluntary"), ("event", "tongue_propels_bolus_to_pharynx")]
  | .pharyngeal => [("control", "reflex"), ("event", "airway_protection_upper_esophageal_sphincter_relaxation")]
  | .esophageal => [("control", "reflex"), ("event", "peristalsis_lower_esophageal_sphincter_relaxation")]
theorem oralSwallowPhaseOral : oralSwallowPhase .oral = [("control", "voluntary"), ("event", "tongue_propels_bolus_to_pharynx")] := rfl
theorem oralSwallowPhasePharyngeal : oralSwallowPhase .pharyngeal = [("control", "reflex"), ("event", "airway_protection_upper_esophageal_sphincter_relaxation")] := rfl
theorem oralSwallowPhaseEsophageal : oralSwallowPhase .esophageal = [("control", "reflex"), ("event", "peristalsis_lower_esophageal_sphincter_relaxation")] := rfl

inductive GastricCell where | parietal | chief | surfaceMucous | g | ecl | d deriving DecidableEq, Repr
def gastricCellProduct : GastricCell → List (String × String)
  | .parietal => [("product", "hydrochloric_acid_intrinsic_factor")]
  | .chief => [("product", "pepsinogen")]
  | .surfaceMucous => [("product", "mucus_bicarbonate")]
  | .g => [("product", "gastrin")]
  | .ecl => [("product", "histamine")]
  | .d => [("product", "somatostatin")]
theorem gastricCellProductParietal : gastricCellProduct .parietal = [("product", "hydrochloric_acid_intrinsic_factor")] := rfl
theorem gastricCellProductChief : gastricCellProduct .chief = [("product", "pepsinogen")] := rfl
theorem gastricCellProductSurfaceMucous : gastricCellProduct .surfaceMucous = [("product", "mucus_bicarbonate")] := rfl
theorem gastricCellProductG : gastricCellProduct .g = [("product", "gastrin")] := rfl
theorem gastricCellProductEcl : gastricCellProduct .ecl = [("product", "histamine")] := rfl
theorem gastricCellProductD : gastricCellProduct .d = [("product", "somatostatin")] := rfl

inductive AcidTransport where | apicalProtonPump | basolateralAnionExchanger | apicalChlorideChannel | apicalPotassiumChannel deriving DecidableEq, Repr
def gastricAcidTransport : AcidTransport → List (String × String)
  | .apicalProtonPump => [("mechanism", "h_k_atpase"), ("direction", "h_to_lumen_k_to_cell")]
  | .basolateralAnionExchanger => [("mechanism", "cl_hco3_exchange"), ("direction", "hco3_to_blood_cl_to_cell")]
  | .apicalChlorideChannel => [("mechanism", "chloride_channel"), ("direction", "cl_to_lumen")]
  | .apicalPotassiumChannel => [("mechanism", "potassium_channel"), ("direction", "k_to_lumen")]
theorem gastricAcidTransportApicalProtonPump : gastricAcidTransport .apicalProtonPump = [("mechanism", "h_k_atpase"), ("direction", "h_to_lumen_k_to_cell")] := rfl
theorem gastricAcidTransportBasolateralAnionExchanger : gastricAcidTransport .basolateralAnionExchanger = [("mechanism", "cl_hco3_exchange"), ("direction", "hco3_to_blood_cl_to_cell")] := rfl
theorem gastricAcidTransportApicalChlorideChannel : gastricAcidTransport .apicalChlorideChannel = [("mechanism", "chloride_channel"), ("direction", "cl_to_lumen")] := rfl
theorem gastricAcidTransportApicalPotassiumChannel : gastricAcidTransport .apicalPotassiumChannel = [("mechanism", "potassium_channel"), ("direction", "k_to_lumen")] := rfl

inductive AcidSignal where | acetylcholine | gastrin | histamine | somatostatin deriving DecidableEq, Repr
def gastricAcidSignaling : AcidSignal → List (String × String)
  | .acetylcholine => [("receptor", "M3"), ("principal_pathway", "PLC_IP3_Ca_DG_PKC"), ("effect", "increase")]
  | .gastrin => [("receptor", "CCKB"), ("principal_pathway", "PLC_IP3_Ca_DG_PKC"), ("effect", "increase")]
  | .histamine => [("receptor", "H2"), ("principal_pathway", "Gs_AC_cAMP_PKA"), ("effect", "increase")]
  | .somatostatin => [("receptor", "SST"), ("principal_pathway", "inhibitory_signaling"), ("effect", "decrease")]
theorem gastricAcidSignalingAcetylcholine : gastricAcidSignaling .acetylcholine = [("receptor", "M3"), ("principal_pathway", "PLC_IP3_Ca_DG_PKC"), ("effect", "increase")] := rfl
theorem gastricAcidSignalingGastrin : gastricAcidSignaling .gastrin = [("receptor", "CCKB"), ("principal_pathway", "PLC_IP3_Ca_DG_PKC"), ("effect", "increase")] := rfl
theorem gastricAcidSignalingHistamine : gastricAcidSignaling .histamine = [("receptor", "H2"), ("principal_pathway", "Gs_AC_cAMP_PKA"), ("effect", "increase")] := rfl
theorem gastricAcidSignalingSomatostatin : gastricAcidSignaling .somatostatin = [("receptor", "SST"), ("principal_pathway", "inhibitory_signaling"), ("effect", "decrease")] := rfl

inductive SecretionPhase where | cephalic | gastric | intestinal deriving DecidableEq, Repr
def gastricSecretionPhase : SecretionPhase → List (String × String)
  | .cephalic => [("approximate_percent", "30"), ("primary_trigger", "food_sensory_oral_stimuli"), ("regulation", "vagal_reflex")]
  | .gastric => [("approximate_percent", "60"), ("primary_trigger", "gastric_distension_protein_products"), ("regulation", "vagal_local_reflex_gastrin")]
  | .intestinal => [("approximate_percent", "10"), ("primary_trigger", "intestinal_mechanical_chemical_stimuli"), ("regulation", "humoral")]
theorem gastricSecretionPhaseCephalic : gastricSecretionPhase .cephalic = [("approximate_percent", "30"), ("primary_trigger", "food_sensory_oral_stimuli"), ("regulation", "vagal_reflex")] := rfl
theorem gastricSecretionPhaseGastric : gastricSecretionPhase .gastric = [("approximate_percent", "60"), ("primary_trigger", "gastric_distension_protein_products"), ("regulation", "vagal_local_reflex_gastrin")] := rfl
theorem gastricSecretionPhaseIntestinal : gastricSecretionPhase .intestinal = [("approximate_percent", "10"), ("primary_trigger", "intestinal_mechanical_chemical_stimuli"), ("regulation", "humoral")] := rfl

inductive EmptyingFactor where | gastricDistensionNeural | gastrin | duodenalAcid | duodenalFat | duodenalHypertonicity | duodenalDistension deriving DecidableEq, Repr
def gastricEmptying : EmptyingFactor → List (String × String)
  | .gastricDistensionNeural => [("tendency", "accelerate"), ("mechanism", "vagovagal_local_reflex")]
  | .gastrin => [("tendency", "slow"), ("mechanism", "pyloric_contraction_net_effect")]
  | .duodenalAcid => [("tendency", "slow"), ("mechanism", "enterogastric_reflex_hormones")]
  | .duodenalFat => [("tendency", "slow"), ("mechanism", "enterogastric_reflex_hormones")]
  | .duodenalHypertonicity => [("tendency", "slow"), ("mechanism", "enterogastric_reflex")]
  | .duodenalDistension => [("tendency", "slow"), ("mechanism", "enterogastric_reflex")]
theorem gastricEmptyingGastricDistensionNeural : gastricEmptying .gastricDistensionNeural = [("tendency", "accelerate"), ("mechanism", "vagovagal_local_reflex")] := rfl
theorem gastricEmptyingGastrin : gastricEmptying .gastrin = [("tendency", "slow"), ("mechanism", "pyloric_contraction_net_effect")] := rfl
theorem gastricEmptyingDuodenalAcid : gastricEmptying .duodenalAcid = [("tendency", "slow"), ("mechanism", "enterogastric_reflex_hormones")] := rfl
theorem gastricEmptyingDuodenalFat : gastricEmptying .duodenalFat = [("tendency", "slow"), ("mechanism", "enterogastric_reflex_hormones")] := rfl
theorem gastricEmptyingDuodenalHypertonicity : gastricEmptying .duodenalHypertonicity = [("tendency", "slow"), ("mechanism", "enterogastric_reflex")] := rfl
theorem gastricEmptyingDuodenalDistension : gastricEmptying .duodenalDistension = [("tendency", "slow"), ("mechanism", "enterogastric_reflex")] := rfl

inductive MmcPhase where | i | ii | iii | iv deriving DecidableEq, Repr
def motilityMmcPhase : MmcPhase → List (String × String)
  | .i => [("electrical", "slow_waves_only"), ("motility", "quiescent"), ("approximate_duration_min", "45-60")]
  | .ii => [("electrical", "irregular_spikes"), ("motility", "irregular_contractions"), ("approximate_duration_min", "30-45")]
  | .iii => [("electrical", "spike_bursts"), ("motility", "regular_high_amplitude_contractions"), ("approximate_duration_min", "5-10")]
  | .iv => [("electrical", "transition"), ("motility", "transition_to_phase_i"), ("approximate_duration_min", "about_5")]
theorem motilityMmcPhaseI : motilityMmcPhase .i = [("electrical", "slow_waves_only"), ("motility", "quiescent"), ("approximate_duration_min", "45-60")] := rfl
theorem motilityMmcPhaseIi : motilityMmcPhase .ii = [("electrical", "irregular_spikes"), ("motility", "irregular_contractions"), ("approximate_duration_min", "30-45")] := rfl
theorem motilityMmcPhaseIii : motilityMmcPhase .iii = [("electrical", "spike_bursts"), ("motility", "regular_high_amplitude_contractions"), ("approximate_duration_min", "5-10")] := rfl
theorem motilityMmcPhaseIv : motilityMmcPhase .iv = [("electrical", "transition"), ("motility", "transition_to_phase_i"), ("approximate_duration_min", "about_5")] := rfl

inductive PancreaticCell where | duct | acinar deriving DecidableEq, Repr
def pancreasCellProduct : PancreaticCell → List (String × String)
  | .duct => [("product", "bicarbonate_rich_fluid")]
  | .acinar => [("product", "digestive_enzymes")]
theorem pancreasCellProductDuct : pancreasCellProduct .duct = [("product", "bicarbonate_rich_fluid")] := rfl
theorem pancreasCellProductAcinar : pancreasCellProduct .acinar = [("product", "digestive_enzymes")] := rfl

inductive ProteaseZymogen where | trypsinogen | chymotrypsinogen | procarboxypeptidase deriving DecidableEq, Repr
def pancreasProteaseActivation : ProteaseZymogen → List (String × String)
  | .trypsinogen => [("principal_activator", "enteropeptidase_or_trypsin"), ("active_enzyme", "trypsin")]
  | .chymotrypsinogen => [("principal_activator", "trypsin"), ("active_enzyme", "chymotrypsin")]
  | .procarboxypeptidase => [("principal_activator", "trypsin"), ("active_enzyme", "carboxypeptidase")]
theorem pancreasProteaseActivationTrypsinogen : pancreasProteaseActivation .trypsinogen = [("principal_activator", "enteropeptidase_or_trypsin"), ("active_enzyme", "trypsin")] := rfl
theorem pancreasProteaseActivationChymotrypsinogen : pancreasProteaseActivation .chymotrypsinogen = [("principal_activator", "trypsin"), ("active_enzyme", "chymotrypsin")] := rfl
theorem pancreasProteaseActivationProcarboxypeptidase : pancreasProteaseActivation .procarboxypeptidase = [("principal_activator", "trypsin"), ("active_enzyme", "carboxypeptidase")] := rfl

inductive PancreasSignal where | secretin | cck | vagal deriving DecidableEq, Repr
def pancreasSecretionControl : PancreasSignal → List (String × String)
  | .secretin => [("target", "duct_cell"), ("dominant_secretion", "water_bicarbonate")]
  | .cck => [("target", "acinar_cell"), ("dominant_secretion", "enzymes")]
  | .vagal => [("target", "acinar_cell"), ("dominant_secretion", "enzyme_rich")]
theorem pancreasSecretionControlSecretin : pancreasSecretionControl .secretin = [("target", "duct_cell"), ("dominant_secretion", "water_bicarbonate")] := rfl
theorem pancreasSecretionControlCck : pancreasSecretionControl .cck = [("target", "acinar_cell"), ("dominant_secretion", "enzymes")] := rfl
theorem pancreasSecretionControlVagal : pancreasSecretionControl .vagal = [("target", "acinar_cell"), ("dominant_secretion", "enzyme_rich")] := rfl

inductive DigestiveEnzyme where | pancreaticAmylase | pancreaticLipase | trypsin | chymotrypsin | carboxypeptidase | cholesterolEsterase | phospholipaseA2 deriving DecidableEq, Repr
def enzymesSubstrate : DigestiveEnzyme → List (String × String)
  | .pancreaticAmylase => [("substrate", "starch"), ("products", "dextrins_maltose")]
  | .pancreaticLipase => [("substrate", "triacylglycerol"), ("products", "fatty_acids_monoacylglycerol_glycerol")]
  | .trypsin => [("substrate", "protein"), ("products", "smaller_peptides")]
  | .chymotrypsin => [("substrate", "protein"), ("products", "smaller_peptides")]
  | .carboxypeptidase => [("substrate", "peptides"), ("products", "terminal_amino_acids")]
  | .cholesterolEsterase => [("substrate", "cholesterol_ester"), ("products", "free_cholesterol_fatty_acid")]
  | .phospholipaseA2 => [("substrate", "phospholipid"), ("products", "lysophospholipid_fatty_acid")]
theorem enzymesSubstratePancreaticAmylase : enzymesSubstrate .pancreaticAmylase = [("substrate", "starch"), ("products", "dextrins_maltose")] := rfl
theorem enzymesSubstratePancreaticLipase : enzymesSubstrate .pancreaticLipase = [("substrate", "triacylglycerol"), ("products", "fatty_acids_monoacylglycerol_glycerol")] := rfl
theorem enzymesSubstrateTrypsin : enzymesSubstrate .trypsin = [("substrate", "protein"), ("products", "smaller_peptides")] := rfl
theorem enzymesSubstrateChymotrypsin : enzymesSubstrate .chymotrypsin = [("substrate", "protein"), ("products", "smaller_peptides")] := rfl
theorem enzymesSubstrateCarboxypeptidase : enzymesSubstrate .carboxypeptidase = [("substrate", "peptides"), ("products", "terminal_amino_acids")] := rfl
theorem enzymesSubstrateCholesterolEsterase : enzymesSubstrate .cholesterolEsterase = [("substrate", "cholesterol_ester"), ("products", "free_cholesterol_fatty_acid")] := rfl
theorem enzymesSubstratePhospholipaseA2 : enzymesSubstrate .phospholipaseA2 = [("substrate", "phospholipid"), ("products", "lysophospholipid_fatty_acid")] := rfl

inductive BileStage where | liverSecretion | intestinalLumen | ilealAbsorption | portalBlood deriving DecidableEq, Repr
def bileRecirculation : BileStage → List (String × String)
  | .liverSecretion => [("next_stage", "intestinal_lumen")]
  | .intestinalLumen => [("next_stage", "ileal_absorption")]
  | .ilealAbsorption => [("next_stage", "portal_blood")]
  | .portalBlood => [("next_stage", "liver_secretion")]
theorem bileRecirculationLiverSecretion : bileRecirculation .liverSecretion = [("next_stage", "intestinal_lumen")] := rfl
theorem bileRecirculationIntestinalLumen : bileRecirculation .intestinalLumen = [("next_stage", "ileal_absorption")] := rfl
theorem bileRecirculationIlealAbsorption : bileRecirculation .ilealAbsorption = [("next_stage", "portal_blood")] := rfl
theorem bileRecirculationPortalBlood : bileRecirculation .portalBlood = [("next_stage", "liver_secretion")] := rfl

inductive SmallIntestineMotion where | tonic | segmentation | peristalsis | mmc deriving DecidableEq, Repr
def motilitySmallIntestine : SmallIntestineMotion → List (String × String)
  | .tonic => [("principal_function", "baseline_tone")]
  | .segmentation => [("principal_function", "mixing_and_mucosal_contact")]
  | .peristalsis => [("principal_function", "propulsion")]
  | .mmc => [("principal_function", "interdigestive_clearance")]
theorem motilitySmallIntestineTonic : motilitySmallIntestine .tonic = [("principal_function", "baseline_tone")] := rfl
theorem motilitySmallIntestineSegmentation : motilitySmallIntestine .segmentation = [("principal_function", "mixing_and_mucosal_contact")] := rfl
theorem motilitySmallIntestinePeristalsis : motilitySmallIntestine .peristalsis = [("principal_function", "propulsion")] := rfl
theorem motilitySmallIntestineMmc : motilitySmallIntestine .mmc = [("principal_function", "interdigestive_clearance")] := rfl

inductive ColonMotion where | haustralShuttling | segmentalPropulsion | multihaustralPropulsion | massPeristalsis deriving DecidableEq, Repr
def motilityColon : ColonMotion → List (String × String)
  | .haustralShuttling => [("principal_function", "local_mixing_water_absorption")]
  | .segmentalPropulsion => [("principal_function", "short_distance_propulsion")]
  | .multihaustralPropulsion => [("principal_function", "multi_segment_propulsion")]
  | .massPeristalsis => [("principal_function", "long_distance_propulsion")]
theorem motilityColonHaustralShuttling : motilityColon .haustralShuttling = [("principal_function", "local_mixing_water_absorption")] := rfl
theorem motilityColonSegmentalPropulsion : motilityColon .segmentalPropulsion = [("principal_function", "short_distance_propulsion")] := rfl
theorem motilityColonMultihaustralPropulsion : motilityColon .multihaustralPropulsion = [("principal_function", "multi_segment_propulsion")] := rfl
theorem motilityColonMassPeristalsis : motilityColon .massPeristalsis = [("principal_function", "long_distance_propulsion")] := rfl

inductive Sugar where | glucose | galactose deriving DecidableEq, Repr
def absorptionSugarTransport : Sugar → List (String × String)
  | .glucose => [("apical_transport", "SGLT1_sodium_coupled"), ("basolateral_transport", "GLUT2_facilitated_diffusion")]
  | .galactose => [("apical_transport", "SGLT1_sodium_coupled"), ("basolateral_transport", "GLUT2_facilitated_diffusion")]
theorem absorptionSugarTransportGlucose : absorptionSugarTransport .glucose = [("apical_transport", "SGLT1_sodium_coupled"), ("basolateral_transport", "GLUT2_facilitated_diffusion")] := rfl
theorem absorptionSugarTransportGalactose : absorptionSugarTransport .galactose = [("apical_transport", "SGLT1_sodium_coupled"), ("basolateral_transport", "GLUT2_facilitated_diffusion")] := rfl

inductive ProteinProduct where | aminoAcid | dipeptide | tripeptide deriving DecidableEq, Repr
def absorptionAminoTransport : ProteinProduct → List (String × String)
  | .aminoAcid => [("apical_transport", "amino_acid_carrier_secondary_active"), ("intracellular_fate", "amino_acid"), ("blood_route", "facilitated_exit_portal_blood")]
  | .dipeptide => [("apical_transport", "dipeptide_carrier"), ("intracellular_fate", "hydrolysis_to_amino_acids"), ("blood_route", "amino_acids_portal_blood")]
  | .tripeptide => [("apical_transport", "tripeptide_carrier"), ("intracellular_fate", "hydrolysis_to_amino_acids"), ("blood_route", "amino_acids_portal_blood")]
theorem absorptionAminoTransportAminoAcid : absorptionAminoTransport .aminoAcid = [("apical_transport", "amino_acid_carrier_secondary_active"), ("intracellular_fate", "amino_acid"), ("blood_route", "facilitated_exit_portal_blood")] := rfl
theorem absorptionAminoTransportDipeptide : absorptionAminoTransport .dipeptide = [("apical_transport", "dipeptide_carrier"), ("intracellular_fate", "hydrolysis_to_amino_acids"), ("blood_route", "amino_acids_portal_blood")] := rfl
theorem absorptionAminoTransportTripeptide : absorptionAminoTransport .tripeptide = [("apical_transport", "tripeptide_carrier"), ("intracellular_fate", "hydrolysis_to_amino_acids"), ("blood_route", "amino_acids_portal_blood")] := rfl

inductive LipidChain where | shortMedium | long deriving DecidableEq, Repr
def absorptionLipidRoute : LipidChain → List (String × String)
  | .shortMedium => [("intracellular_processing", "largely_no_reesterification"), ("dominant_route", "portal_blood")]
  | .long => [("intracellular_processing", "reesterification_chylomicron_assembly"), ("dominant_route", "lymph")]
theorem absorptionLipidRouteShortMedium : absorptionLipidRoute .shortMedium = [("intracellular_processing", "largely_no_reesterification"), ("dominant_route", "portal_blood")] := rfl
theorem absorptionLipidRouteLong : absorptionLipidRoute .long = [("intracellular_processing", "reesterification_chylomicron_assembly"), ("dominant_route", "lymph")] := rfl

inductive IronSite where | apical | basolateral | intracellularStorage deriving DecidableEq, Repr
def absorptionIronTransport : IronSite → List (String × String)
  | .apical => [("transporter", "DMT1"), ("cargo", "Fe2+"), ("direction", "lumen_to_enterocyte")]
  | .basolateral => [("transporter", "FPN1"), ("cargo", "Fe2+"), ("direction", "enterocyte_to_interstitium")]
  | .intracellularStorage => [("transporter", "ferritin"), ("cargo", "Fe3+"), ("direction", "storage")]
theorem absorptionIronTransportApical : absorptionIronTransport .apical = [("transporter", "DMT1"), ("cargo", "Fe2+"), ("direction", "lumen_to_enterocyte")] := rfl
theorem absorptionIronTransportBasolateral : absorptionIronTransport .basolateral = [("transporter", "FPN1"), ("cargo", "Fe2+"), ("direction", "enterocyte_to_interstitium")] := rfl
theorem absorptionIronTransportIntracellularStorage : absorptionIronTransport .intracellularStorage = [("transporter", "ferritin"), ("cargo", "Fe3+"), ("direction", "storage")] := rfl

inductive CalciumStep where | entry | cytosolicTransfer | exit deriving DecidableEq, Repr
def absorptionCalciumTransport : CalciumStep → List (String × String)
  | .entry => [("mechanism", "calcium_channel"), ("location", "apical_membrane")]
  | .cytosolicTransfer => [("mechanism", "calbindin"), ("location", "cytosol")]
  | .exit => [("mechanism", "calcium_pump_Na_Ca_exchanger"), ("location", "basolateral_membrane")]
theorem absorptionCalciumTransportEntry : absorptionCalciumTransport .entry = [("mechanism", "calcium_channel"), ("location", "apical_membrane")] := rfl
theorem absorptionCalciumTransportCytosolicTransfer : absorptionCalciumTransport .cytosolicTransfer = [("mechanism", "calbindin"), ("location", "cytosol")] := rfl
theorem absorptionCalciumTransportExit : absorptionCalciumTransport .exit = [("mechanism", "calcium_pump_Na_Ca_exchanger"), ("location", "basolateral_membrane")] := rfl

inductive B12Stage where | stomachRelease | stomachBinding | smallIntestineRelease | smallIntestineBinding | ilealUptake deriving DecidableEq, Repr
def absorptionB12 : B12Stage → List (String × String)
  | .stomachRelease => [("event", "food_bound_B12_released"), ("carrier_or_mechanism", "acid_pepsin")]
  | .stomachBinding => [("event", "B12_binds_R_protein"), ("carrier_or_mechanism", "R_protein")]
  | .smallIntestineRelease => [("event", "R_protein_degraded"), ("carrier_or_mechanism", "trypsin")]
  | .smallIntestineBinding => [("event", "B12_binds_intrinsic_factor"), ("carrier_or_mechanism", "intrinsic_factor")]
  | .ilealUptake => [("event", "complex_receptor_mediated_uptake"), ("carrier_or_mechanism", "ileal_apical_receptor")]
theorem absorptionB12StomachRelease : absorptionB12 .stomachRelease = [("event", "food_bound_B12_released"), ("carrier_or_mechanism", "acid_pepsin")] := rfl
theorem absorptionB12StomachBinding : absorptionB12 .stomachBinding = [("event", "B12_binds_R_protein"), ("carrier_or_mechanism", "R_protein")] := rfl
theorem absorptionB12SmallIntestineRelease : absorptionB12 .smallIntestineRelease = [("event", "R_protein_degraded"), ("carrier_or_mechanism", "trypsin")] := rfl
theorem absorptionB12SmallIntestineBinding : absorptionB12 .smallIntestineBinding = [("event", "B12_binds_intrinsic_factor"), ("carrier_or_mechanism", "intrinsic_factor")] := rfl
theorem absorptionB12IlealUptake : absorptionB12 .ilealUptake = [("event", "complex_receptor_mediated_uptake"), ("carrier_or_mechanism", "ileal_apical_receptor")] := rfl

inductive Barrier where | biological | chemical | mechanical | immune deriving DecidableEq, Repr
def barrierComponent : Barrier → List (String × String)
  | .biological => [("principal_component", "resident_microbiota")]
  | .chemical => [("principal_component", "mucus_digestive_secretion_antimicrobial_products")]
  | .mechanical => [("principal_component", "epithelial_intercellular_junctions")]
  | .immune => [("principal_component", "gut_associated_lymphoid_tissue_immune_cells")]
theorem barrierComponentBiological : barrierComponent .biological = [("principal_component", "resident_microbiota")] := rfl
theorem barrierComponentChemical : barrierComponent .chemical = [("principal_component", "mucus_digestive_secretion_antimicrobial_products")] := rfl
theorem barrierComponentMechanical : barrierComponent .mechanical = [("principal_component", "epithelial_intercellular_junctions")] := rfl
theorem barrierComponentImmune : barrierComponent .immune = [("principal_component", "gut_associated_lymphoid_tissue_immune_cells")] := rfl

inductive SlowWaveEffect where | none | small | spike deriving DecidableEq, Repr
def slowWave (peak mechanical electrical : Int) : SlowWaveEffect :=
  if peak < mechanical then .none else if peak < electrical then .small else .spike
theorem belowMechanical (p m e : Int) (h : p < m) :
    slowWave p m e = .none := by simp [slowWave,h]
theorem betweenThresholds (p m e : Int) (hm : m ≤ p) (he : p < e) :
    slowWave p m e = .small := by
  have hn : ¬ p < m := by omega
  simp [slowWave,hn,he]
theorem atElectrical (p m e : Int) (hm : m < e) (he : e ≤ p) :
    slowWave p m e = .spike := by
  have hn : ¬ p < m := by omega
  have hn2 : ¬ p < e := by omega
  simp [slowWave,hn,hn2]

def pumpExchange (n : Nat) : Nat × Nat := (n,n)
theorem pumpBalanced (n : Nat) : (pumpExchange n).1 = (pumpExchange n).2 := rfl
theorem pumpZero : pumpExchange 0 = (0,0) := rfl
theorem pumpExample : pumpExchange 10 = (10,10) := rfl

def waterBalance (intake secretion exitVolume : Nat) := intake+secretion-exitVolume
theorem waterConservation (i s e : Nat) (h : e ≤ i+s) :
    waterBalance i s e + e = i+s := by unfold waterBalance; omega
theorem waterBound (i s e : Nat) : waterBalance i s e ≤ i+s := by unfold waterBalance; omega
theorem waterExample : waterBalance 1500 7000 500 = 8000 := rfl

def sglt1 (n : Nat) : Nat × Nat := (2*n,n)
theorem sgltRatio (n : Nat) : (sglt1 n).1 = 2*(sglt1 n).2 := rfl
theorem sgltZero : sglt1 0 = (0,0) := rfl
theorem sgltExample : sglt1 10 = (20,10) := rfl
end Digestion
