import Digestion
import CellCli
import RespirationCli
namespace DigestionCli
open Digestion
open CellCli (parseIntInput parseBoolInput statusJson)
open RespirationCli (q ok choose)
def runDigestionRule : List String → Except String String
 | ["digestion.neural.plexus",x] => do
   match ← choose x ([("myenteric", .myenteric), ("submucosal", .submucosal)] : List (String × Plexus)) with
   | some v => return ok ((neuralPlexus v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.hormone.profile",x] => do
   match ← choose x ([("gastrin", .gastrin), ("cck", .cck), ("secretin", .secretin), ("gip", .gip), ("motilin", .motilin)] : List (String × Hormone)) with
   | some v => return ok ((hormoneProfile v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.oral.saliva_control",x] => do
   match ← choose x ([("parasympathetic", .parasympathetic), ("sympathetic", .sympathetic)] : List (String × SalivaControl)) with
   | some v => return ok ((oralSalivaControl v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.oral.swallow_phase",x] => do
   match ← choose x ([("oral", .oral), ("pharyngeal", .pharyngeal), ("esophageal", .esophageal)] : List (String × SwallowPhase)) with
   | some v => return ok ((oralSwallowPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.gastric.cell_product",x] => do
   match ← choose x ([("parietal", .parietal), ("chief", .chief), ("surface_mucous", .surfaceMucous), ("g", .g), ("ecl", .ecl), ("d", .d)] : List (String × GastricCell)) with
   | some v => return ok ((gastricCellProduct v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.gastric.acid_transport",x] => do
   match ← choose x ([("apical_proton_pump", .apicalProtonPump), ("basolateral_anion_exchanger", .basolateralAnionExchanger), ("apical_chloride_channel", .apicalChlorideChannel), ("apical_potassium_channel", .apicalPotassiumChannel)] : List (String × AcidTransport)) with
   | some v => return ok ((gastricAcidTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.gastric.acid_signaling",x] => do
   match ← choose x ([("acetylcholine", .acetylcholine), ("gastrin", .gastrin), ("histamine", .histamine), ("somatostatin", .somatostatin)] : List (String × AcidSignal)) with
   | some v => return ok ((gastricAcidSignaling v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.gastric.secretion_phase",x] => do
   match ← choose x ([("cephalic", .cephalic), ("gastric", .gastric), ("intestinal", .intestinal)] : List (String × SecretionPhase)) with
   | some v => return ok ((gastricSecretionPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.gastric.emptying",x] => do
   match ← choose x ([("gastric_distension_neural", .gastricDistensionNeural), ("gastrin", .gastrin), ("duodenal_acid", .duodenalAcid), ("duodenal_fat", .duodenalFat), ("duodenal_hypertonicity", .duodenalHypertonicity), ("duodenal_distension", .duodenalDistension)] : List (String × EmptyingFactor)) with
   | some v => return ok ((gastricEmptying v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.motility.mmc_phase",x] => do
   match ← choose x ([("i", .i), ("ii", .ii), ("iii", .iii), ("iv", .iv)] : List (String × MmcPhase)) with
   | some v => return ok ((motilityMmcPhase v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.pancreas.cell_product",x] => do
   match ← choose x ([("duct", .duct), ("acinar", .acinar)] : List (String × PancreaticCell)) with
   | some v => return ok ((pancreasCellProduct v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.pancreas.protease_activation",x] => do
   match ← choose x ([("trypsinogen", .trypsinogen), ("chymotrypsinogen", .chymotrypsinogen), ("procarboxypeptidase", .procarboxypeptidase)] : List (String × ProteaseZymogen)) with
   | some v => return ok ((pancreasProteaseActivation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.pancreas.secretion_control",x] => do
   match ← choose x ([("secretin", .secretin), ("cck", .cck), ("vagal", .vagal)] : List (String × PancreasSignal)) with
   | some v => return ok ((pancreasSecretionControl v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.enzymes.substrate",x] => do
   match ← choose x ([("pancreatic_amylase", .pancreaticAmylase), ("pancreatic_lipase", .pancreaticLipase), ("trypsin", .trypsin), ("chymotrypsin", .chymotrypsin), ("carboxypeptidase", .carboxypeptidase), ("cholesterol_esterase", .cholesterolEsterase), ("phospholipase_a2", .phospholipaseA2)] : List (String × DigestiveEnzyme)) with
   | some v => return ok ((enzymesSubstrate v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.bile.recirculation",x] => do
   match ← choose x ([("liver_secretion", .liverSecretion), ("intestinal_lumen", .intestinalLumen), ("ileal_absorption", .ilealAbsorption), ("portal_blood", .portalBlood)] : List (String × BileStage)) with
   | some v => return ok ((bileRecirculation v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.motility.small_intestine",x] => do
   match ← choose x ([("tonic", .tonic), ("segmentation", .segmentation), ("peristalsis", .peristalsis), ("mmc", .mmc)] : List (String × SmallIntestineMotion)) with
   | some v => return ok ((motilitySmallIntestine v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.motility.colon",x] => do
   match ← choose x ([("haustral_shuttling", .haustralShuttling), ("segmental_propulsion", .segmentalPropulsion), ("multihaustral_propulsion", .multihaustralPropulsion), ("mass_peristalsis", .massPeristalsis)] : List (String × ColonMotion)) with
   | some v => return ok ((motilityColon v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.sugar_transport",x] => do
   match ← choose x ([("glucose", .glucose), ("galactose", .galactose)] : List (String × Sugar)) with
   | some v => return ok ((absorptionSugarTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.amino_transport",x] => do
   match ← choose x ([("amino_acid", .aminoAcid), ("dipeptide", .dipeptide), ("tripeptide", .tripeptide)] : List (String × ProteinProduct)) with
   | some v => return ok ((absorptionAminoTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.lipid_route",x] => do
   match ← choose x ([("short_medium", .shortMedium), ("long", .long)] : List (String × LipidChain)) with
   | some v => return ok ((absorptionLipidRoute v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.iron_transport",x] => do
   match ← choose x ([("apical", .apical), ("basolateral", .basolateral), ("intracellular_storage", .intracellularStorage)] : List (String × IronSite)) with
   | some v => return ok ((absorptionIronTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.calcium_transport",x] => do
   match ← choose x ([("entry", .entry), ("cytosolic_transfer", .cytosolicTransfer), ("exit", .exit)] : List (String × CalciumStep)) with
   | some v => return ok ((absorptionCalciumTransport v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.absorption.b12",x] => do
   match ← choose x ([("stomach_release", .stomachRelease), ("stomach_binding", .stomachBinding), ("small_intestine_release", .smallIntestineRelease), ("small_intestine_binding", .smallIntestineBinding), ("ileal_uptake", .ilealUptake)] : List (String × B12Stage)) with
   | some v => return ok ((absorptionB12 v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"
 | ["digestion.barrier.component",x] => do
   match ← choose x ([("biological", .biological), ("chemical", .chemical), ("mechanical", .mechanical), ("immune", .immune)] : List (String × Barrier)) with
   | some v => return ok ((barrierComponent v).map fun (k,value) => (k,q value))
   | none => return statusJson "missing_input"

 | ["digestion.motility.slow_wave",guard,p,m,e] => do
   match ← parseBoolInput guard, ← parseIntInput p, ← parseIntInput m, ← parseIntInput e with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some d =>
     if b ≥ d then return statusJson "invalid_input"
     else return statusJson (match slowWave a b d with
       | .none => "no_evoked_contraction"
       | .small => "small_contraction"
       | .spike => "spike_associated_contraction")
   | _,_,_,_ => return statusJson "missing_input"
 | ["digestion.gastric.pump_stoich",guard,n] => do
   match ← parseBoolInput guard, ← parseIntInput n with
   | some false,_ => return statusJson "outside_model"
   | some true,some v =>
     if v < 0 then return statusJson "invalid_input"
     else
       let (h,k) := pumpExchange v.toNat
       return ok [("h_to_lumen",toString h),("k_to_cell",toString k)]
   | _,_ => return statusJson "missing_input"
 | ["digestion.absorption.water_balance",guard,i,s,e] => do
   match ← parseBoolInput guard, ← parseIntInput i, ← parseIntInput s, ← parseIntInput e with
   | some false,_,_,_ => return statusJson "outside_model"
   | some true,some a,some b,some d =>
     if a < 0 ∨ b < 0 ∨ d < 0 ∨ d > a+b then return statusJson "invalid_input"
     else return ok [("net_absorbed_ml",toString (waterBalance a.toNat b.toNat d.toNat))]
   | _,_,_,_ => return statusJson "missing_input"
 | ["digestion.absorption.sglt1_stoich",guard,n] => do
   match ← parseBoolInput guard, ← parseIntInput n with
   | some false,_ => return statusJson "outside_model"
   | some true,some v =>
     if v < 0 then return statusJson "invalid_input"
     else
       let (na,sugar) := sglt1 v.toNat
       return ok [("sodium_count",toString na),("sugar_count",toString sugar)]
   | _,_ => return statusJson "missing_input"
 | _ => .error "unknown digestion rule or wrong argument count"
end DigestionCli
