use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum Plexus {
    #[serde(rename = "myenteric")]
    Myenteric,
    #[serde(rename = "submucosal")]
    Submucosal,
}
impl Plexus {
    fn argument(self) -> String {
        match self {
            Self::Myenteric => "myenteric",
            Self::Submucosal => "submucosal",
        }.into()
    }
}

#[derive(Deserialize)]
enum Hormone {
    #[serde(rename = "gastrin")]
    Gastrin,
    #[serde(rename = "cck")]
    Cck,
    #[serde(rename = "secretin")]
    Secretin,
    #[serde(rename = "gip")]
    Gip,
    #[serde(rename = "motilin")]
    Motilin,
}
impl Hormone {
    fn argument(self) -> String {
        match self {
            Self::Gastrin => "gastrin",
            Self::Cck => "cck",
            Self::Secretin => "secretin",
            Self::Gip => "gip",
            Self::Motilin => "motilin",
        }.into()
    }
}

#[derive(Deserialize)]
enum SalivaControl {
    #[serde(rename = "parasympathetic")]
    Parasympathetic,
    #[serde(rename = "sympathetic")]
    Sympathetic,
}
impl SalivaControl {
    fn argument(self) -> String {
        match self {
            Self::Parasympathetic => "parasympathetic",
            Self::Sympathetic => "sympathetic",
        }.into()
    }
}

#[derive(Deserialize)]
enum SwallowPhase {
    #[serde(rename = "oral")]
    Oral,
    #[serde(rename = "pharyngeal")]
    Pharyngeal,
    #[serde(rename = "esophageal")]
    Esophageal,
}
impl SwallowPhase {
    fn argument(self) -> String {
        match self {
            Self::Oral => "oral",
            Self::Pharyngeal => "pharyngeal",
            Self::Esophageal => "esophageal",
        }.into()
    }
}

#[derive(Deserialize)]
enum GastricCell {
    #[serde(rename = "parietal")]
    Parietal,
    #[serde(rename = "chief")]
    Chief,
    #[serde(rename = "surface_mucous")]
    SurfaceMucous,
    #[serde(rename = "g")]
    G,
    #[serde(rename = "ecl")]
    Ecl,
    #[serde(rename = "d")]
    D,
}
impl GastricCell {
    fn argument(self) -> String {
        match self {
            Self::Parietal => "parietal",
            Self::Chief => "chief",
            Self::SurfaceMucous => "surface_mucous",
            Self::G => "g",
            Self::Ecl => "ecl",
            Self::D => "d",
        }.into()
    }
}

#[derive(Deserialize)]
enum AcidTransport {
    #[serde(rename = "apical_proton_pump")]
    ApicalProtonPump,
    #[serde(rename = "basolateral_anion_exchanger")]
    BasolateralAnionExchanger,
    #[serde(rename = "apical_chloride_channel")]
    ApicalChlorideChannel,
    #[serde(rename = "apical_potassium_channel")]
    ApicalPotassiumChannel,
}
impl AcidTransport {
    fn argument(self) -> String {
        match self {
            Self::ApicalProtonPump => "apical_proton_pump",
            Self::BasolateralAnionExchanger => "basolateral_anion_exchanger",
            Self::ApicalChlorideChannel => "apical_chloride_channel",
            Self::ApicalPotassiumChannel => "apical_potassium_channel",
        }.into()
    }
}

#[derive(Deserialize)]
enum AcidSignal {
    #[serde(rename = "acetylcholine")]
    Acetylcholine,
    #[serde(rename = "gastrin")]
    Gastrin,
    #[serde(rename = "histamine")]
    Histamine,
    #[serde(rename = "somatostatin")]
    Somatostatin,
}
impl AcidSignal {
    fn argument(self) -> String {
        match self {
            Self::Acetylcholine => "acetylcholine",
            Self::Gastrin => "gastrin",
            Self::Histamine => "histamine",
            Self::Somatostatin => "somatostatin",
        }.into()
    }
}

#[derive(Deserialize)]
enum SecretionPhase {
    #[serde(rename = "cephalic")]
    Cephalic,
    #[serde(rename = "gastric")]
    Gastric,
    #[serde(rename = "intestinal")]
    Intestinal,
}
impl SecretionPhase {
    fn argument(self) -> String {
        match self {
            Self::Cephalic => "cephalic",
            Self::Gastric => "gastric",
            Self::Intestinal => "intestinal",
        }.into()
    }
}

#[derive(Deserialize)]
enum EmptyingFactor {
    #[serde(rename = "gastric_distension_neural")]
    GastricDistensionNeural,
    #[serde(rename = "gastrin")]
    Gastrin,
    #[serde(rename = "duodenal_acid")]
    DuodenalAcid,
    #[serde(rename = "duodenal_fat")]
    DuodenalFat,
    #[serde(rename = "duodenal_hypertonicity")]
    DuodenalHypertonicity,
    #[serde(rename = "duodenal_distension")]
    DuodenalDistension,
}
impl EmptyingFactor {
    fn argument(self) -> String {
        match self {
            Self::GastricDistensionNeural => "gastric_distension_neural",
            Self::Gastrin => "gastrin",
            Self::DuodenalAcid => "duodenal_acid",
            Self::DuodenalFat => "duodenal_fat",
            Self::DuodenalHypertonicity => "duodenal_hypertonicity",
            Self::DuodenalDistension => "duodenal_distension",
        }.into()
    }
}

#[derive(Deserialize)]
enum MmcPhase {
    #[serde(rename = "i")]
    I,
    #[serde(rename = "ii")]
    Ii,
    #[serde(rename = "iii")]
    Iii,
    #[serde(rename = "iv")]
    Iv,
}
impl MmcPhase {
    fn argument(self) -> String {
        match self {
            Self::I => "i",
            Self::Ii => "ii",
            Self::Iii => "iii",
            Self::Iv => "iv",
        }.into()
    }
}

#[derive(Deserialize)]
enum PancreaticCell {
    #[serde(rename = "duct")]
    Duct,
    #[serde(rename = "acinar")]
    Acinar,
}
impl PancreaticCell {
    fn argument(self) -> String {
        match self {
            Self::Duct => "duct",
            Self::Acinar => "acinar",
        }.into()
    }
}

#[derive(Deserialize)]
enum ProteaseZymogen {
    #[serde(rename = "trypsinogen")]
    Trypsinogen,
    #[serde(rename = "chymotrypsinogen")]
    Chymotrypsinogen,
    #[serde(rename = "procarboxypeptidase")]
    Procarboxypeptidase,
}
impl ProteaseZymogen {
    fn argument(self) -> String {
        match self {
            Self::Trypsinogen => "trypsinogen",
            Self::Chymotrypsinogen => "chymotrypsinogen",
            Self::Procarboxypeptidase => "procarboxypeptidase",
        }.into()
    }
}

#[derive(Deserialize)]
enum PancreasSignal {
    #[serde(rename = "secretin")]
    Secretin,
    #[serde(rename = "cck")]
    Cck,
    #[serde(rename = "vagal")]
    Vagal,
}
impl PancreasSignal {
    fn argument(self) -> String {
        match self {
            Self::Secretin => "secretin",
            Self::Cck => "cck",
            Self::Vagal => "vagal",
        }.into()
    }
}

#[derive(Deserialize)]
enum DigestiveEnzyme {
    #[serde(rename = "pancreatic_amylase")]
    PancreaticAmylase,
    #[serde(rename = "pancreatic_lipase")]
    PancreaticLipase,
    #[serde(rename = "trypsin")]
    Trypsin,
    #[serde(rename = "chymotrypsin")]
    Chymotrypsin,
    #[serde(rename = "carboxypeptidase")]
    Carboxypeptidase,
    #[serde(rename = "cholesterol_esterase")]
    CholesterolEsterase,
    #[serde(rename = "phospholipase_a2")]
    PhospholipaseA2,
}
impl DigestiveEnzyme {
    fn argument(self) -> String {
        match self {
            Self::PancreaticAmylase => "pancreatic_amylase",
            Self::PancreaticLipase => "pancreatic_lipase",
            Self::Trypsin => "trypsin",
            Self::Chymotrypsin => "chymotrypsin",
            Self::Carboxypeptidase => "carboxypeptidase",
            Self::CholesterolEsterase => "cholesterol_esterase",
            Self::PhospholipaseA2 => "phospholipase_a2",
        }.into()
    }
}

#[derive(Deserialize)]
enum BileStage {
    #[serde(rename = "liver_secretion")]
    LiverSecretion,
    #[serde(rename = "intestinal_lumen")]
    IntestinalLumen,
    #[serde(rename = "ileal_absorption")]
    IlealAbsorption,
    #[serde(rename = "portal_blood")]
    PortalBlood,
}
impl BileStage {
    fn argument(self) -> String {
        match self {
            Self::LiverSecretion => "liver_secretion",
            Self::IntestinalLumen => "intestinal_lumen",
            Self::IlealAbsorption => "ileal_absorption",
            Self::PortalBlood => "portal_blood",
        }.into()
    }
}

#[derive(Deserialize)]
enum SmallIntestineMotion {
    #[serde(rename = "tonic")]
    Tonic,
    #[serde(rename = "segmentation")]
    Segmentation,
    #[serde(rename = "peristalsis")]
    Peristalsis,
    #[serde(rename = "mmc")]
    Mmc,
}
impl SmallIntestineMotion {
    fn argument(self) -> String {
        match self {
            Self::Tonic => "tonic",
            Self::Segmentation => "segmentation",
            Self::Peristalsis => "peristalsis",
            Self::Mmc => "mmc",
        }.into()
    }
}

#[derive(Deserialize)]
enum ColonMotion {
    #[serde(rename = "haustral_shuttling")]
    HaustralShuttling,
    #[serde(rename = "segmental_propulsion")]
    SegmentalPropulsion,
    #[serde(rename = "multihaustral_propulsion")]
    MultihaustralPropulsion,
    #[serde(rename = "mass_peristalsis")]
    MassPeristalsis,
}
impl ColonMotion {
    fn argument(self) -> String {
        match self {
            Self::HaustralShuttling => "haustral_shuttling",
            Self::SegmentalPropulsion => "segmental_propulsion",
            Self::MultihaustralPropulsion => "multihaustral_propulsion",
            Self::MassPeristalsis => "mass_peristalsis",
        }.into()
    }
}

#[derive(Deserialize)]
enum Sugar {
    #[serde(rename = "glucose")]
    Glucose,
    #[serde(rename = "galactose")]
    Galactose,
}
impl Sugar {
    fn argument(self) -> String {
        match self {
            Self::Glucose => "glucose",
            Self::Galactose => "galactose",
        }.into()
    }
}

#[derive(Deserialize)]
enum ProteinProduct {
    #[serde(rename = "amino_acid")]
    AminoAcid,
    #[serde(rename = "dipeptide")]
    Dipeptide,
    #[serde(rename = "tripeptide")]
    Tripeptide,
}
impl ProteinProduct {
    fn argument(self) -> String {
        match self {
            Self::AminoAcid => "amino_acid",
            Self::Dipeptide => "dipeptide",
            Self::Tripeptide => "tripeptide",
        }.into()
    }
}

#[derive(Deserialize)]
enum LipidChain {
    #[serde(rename = "short_medium")]
    ShortMedium,
    #[serde(rename = "long")]
    Long,
}
impl LipidChain {
    fn argument(self) -> String {
        match self {
            Self::ShortMedium => "short_medium",
            Self::Long => "long",
        }.into()
    }
}

#[derive(Deserialize)]
enum IronSite {
    #[serde(rename = "apical")]
    Apical,
    #[serde(rename = "basolateral")]
    Basolateral,
    #[serde(rename = "intracellular_storage")]
    IntracellularStorage,
}
impl IronSite {
    fn argument(self) -> String {
        match self {
            Self::Apical => "apical",
            Self::Basolateral => "basolateral",
            Self::IntracellularStorage => "intracellular_storage",
        }.into()
    }
}

#[derive(Deserialize)]
enum CalciumStep {
    #[serde(rename = "entry")]
    Entry,
    #[serde(rename = "cytosolic_transfer")]
    CytosolicTransfer,
    #[serde(rename = "exit")]
    Exit,
}
impl CalciumStep {
    fn argument(self) -> String {
        match self {
            Self::Entry => "entry",
            Self::CytosolicTransfer => "cytosolic_transfer",
            Self::Exit => "exit",
        }.into()
    }
}

#[derive(Deserialize)]
enum B12Stage {
    #[serde(rename = "stomach_release")]
    StomachRelease,
    #[serde(rename = "stomach_binding")]
    StomachBinding,
    #[serde(rename = "small_intestine_release")]
    SmallIntestineRelease,
    #[serde(rename = "small_intestine_binding")]
    SmallIntestineBinding,
    #[serde(rename = "ileal_uptake")]
    IlealUptake,
}
impl B12Stage {
    fn argument(self) -> String {
        match self {
            Self::StomachRelease => "stomach_release",
            Self::StomachBinding => "stomach_binding",
            Self::SmallIntestineRelease => "small_intestine_release",
            Self::SmallIntestineBinding => "small_intestine_binding",
            Self::IlealUptake => "ileal_uptake",
        }.into()
    }
}

#[derive(Deserialize)]
enum Barrier {
    #[serde(rename = "biological")]
    Biological,
    #[serde(rename = "chemical")]
    Chemical,
    #[serde(rename = "mechanical")]
    Mechanical,
    #[serde(rename = "immune")]
    Immune,
}
impl Barrier {
    fn argument(self) -> String {
        match self {
            Self::Biological => "biological",
            Self::Chemical => "chemical",
            Self::Mechanical => "mechanical",
            Self::Immune => "immune",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct NeuralPlexusInput {
    plexus: Option<Plexus>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct HormoneProfileInput {
    hormone: Option<Hormone>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OralSalivaControlInput {
    nerve: Option<SalivaControl>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OralSwallowPhaseInput {
    phase: Option<SwallowPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricCellProductInput {
    cell: Option<GastricCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricAcidTransportInput {
    site: Option<AcidTransport>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricAcidSignalingInput {
    signal: Option<AcidSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricSecretionPhaseInput {
    phase: Option<SecretionPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricEmptyingInput {
    factor: Option<EmptyingFactor>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotilityMmcPhaseInput {
    phase: Option<MmcPhase>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PancreasCellProductInput {
    cell: Option<PancreaticCell>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PancreasProteaseActivationInput {
    zymogen: Option<ProteaseZymogen>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PancreasSecretionControlInput {
    signal: Option<PancreasSignal>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct EnzymesSubstrateInput {
    enzyme: Option<DigestiveEnzyme>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BileRecirculationInput {
    stage: Option<BileStage>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotilitySmallIntestineInput {
    motion: Option<SmallIntestineMotion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotilityColonInput {
    motion: Option<ColonMotion>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionSugarTransportInput {
    sugar: Option<Sugar>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionAminoTransportInput {
    product: Option<ProteinProduct>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionLipidRouteInput {
    chain: Option<LipidChain>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionIronTransportInput {
    site: Option<IronSite>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionCalciumTransportInput {
    step: Option<CalciumStep>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionB12Input {
    stage: Option<B12Stage>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct BarrierComponentInput {
    barrier: Option<Barrier>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct MotilitySlowWaveInput {
    normal_threshold_model: Option<bool>,
    peak_mv: Option<i64>,
    mechanical_threshold_mv: Option<i64>,
    electrical_threshold_mv: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct GastricPumpStoichInput {
    ideal_exchange: Option<bool>,
    exchange_units: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionWaterBalanceInput {
    steady_interval_model: Option<bool>,
    intake_ml: Option<i64>,
    secretion_ml: Option<i64>,
    ileal_outflow_ml: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AbsorptionSglt1StoichInput {
    ideal_coupling: Option<bool>,
    transport_units: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "digestion.neural.plexus" => {
            let v: NeuralPlexusInput = serde_json::from_str(input)?;
            vec![v.plexus.map(Plexus::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.hormone.profile" => {
            let v: HormoneProfileInput = serde_json::from_str(input)?;
            vec![v.hormone.map(Hormone::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.oral.saliva_control" => {
            let v: OralSalivaControlInput = serde_json::from_str(input)?;
            vec![v.nerve.map(SalivaControl::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.oral.swallow_phase" => {
            let v: OralSwallowPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(SwallowPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.gastric.cell_product" => {
            let v: GastricCellProductInput = serde_json::from_str(input)?;
            vec![v.cell.map(GastricCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.gastric.acid_transport" => {
            let v: GastricAcidTransportInput = serde_json::from_str(input)?;
            vec![v.site.map(AcidTransport::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.gastric.acid_signaling" => {
            let v: GastricAcidSignalingInput = serde_json::from_str(input)?;
            vec![v.signal.map(AcidSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.gastric.secretion_phase" => {
            let v: GastricSecretionPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(SecretionPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.gastric.emptying" => {
            let v: GastricEmptyingInput = serde_json::from_str(input)?;
            vec![v.factor.map(EmptyingFactor::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.motility.mmc_phase" => {
            let v: MotilityMmcPhaseInput = serde_json::from_str(input)?;
            vec![v.phase.map(MmcPhase::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.pancreas.cell_product" => {
            let v: PancreasCellProductInput = serde_json::from_str(input)?;
            vec![v.cell.map(PancreaticCell::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.pancreas.protease_activation" => {
            let v: PancreasProteaseActivationInput = serde_json::from_str(input)?;
            vec![v.zymogen.map(ProteaseZymogen::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.pancreas.secretion_control" => {
            let v: PancreasSecretionControlInput = serde_json::from_str(input)?;
            vec![v.signal.map(PancreasSignal::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.enzymes.substrate" => {
            let v: EnzymesSubstrateInput = serde_json::from_str(input)?;
            vec![v.enzyme.map(DigestiveEnzyme::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.bile.recirculation" => {
            let v: BileRecirculationInput = serde_json::from_str(input)?;
            vec![v.stage.map(BileStage::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.motility.small_intestine" => {
            let v: MotilitySmallIntestineInput = serde_json::from_str(input)?;
            vec![v.motion.map(SmallIntestineMotion::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.motility.colon" => {
            let v: MotilityColonInput = serde_json::from_str(input)?;
            vec![v.motion.map(ColonMotion::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.sugar_transport" => {
            let v: AbsorptionSugarTransportInput = serde_json::from_str(input)?;
            vec![v.sugar.map(Sugar::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.amino_transport" => {
            let v: AbsorptionAminoTransportInput = serde_json::from_str(input)?;
            vec![v.product.map(ProteinProduct::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.lipid_route" => {
            let v: AbsorptionLipidRouteInput = serde_json::from_str(input)?;
            vec![v.chain.map(LipidChain::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.iron_transport" => {
            let v: AbsorptionIronTransportInput = serde_json::from_str(input)?;
            vec![v.site.map(IronSite::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.calcium_transport" => {
            let v: AbsorptionCalciumTransportInput = serde_json::from_str(input)?;
            vec![v.step.map(CalciumStep::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.absorption.b12" => {
            let v: AbsorptionB12Input = serde_json::from_str(input)?;
            vec![v.stage.map(B12Stage::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.barrier.component" => {
            let v: BarrierComponentInput = serde_json::from_str(input)?;
            vec![v.barrier.map(Barrier::argument).unwrap_or_else(|| "missing".into())]
        }
        "digestion.motility.slow_wave" => {
            let v: MotilitySlowWaveInput = serde_json::from_str(input)?;
            vec![arg(v.normal_threshold_model),
                 arg(v.peak_mv),
                 arg(v.mechanical_threshold_mv),
                 arg(v.electrical_threshold_mv)]
        }
        "digestion.gastric.pump_stoich" => {
            let v: GastricPumpStoichInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_exchange),
                 arg(v.exchange_units)]
        }
        "digestion.absorption.water_balance" => {
            let v: AbsorptionWaterBalanceInput = serde_json::from_str(input)?;
            vec![arg(v.steady_interval_model),
                 arg(v.intake_ml),
                 arg(v.secretion_ml),
                 arg(v.ileal_outflow_ml)]
        }
        "digestion.absorption.sglt1_stoich" => {
            let v: AbsorptionSglt1StoichInput = serde_json::from_str(input)?;
            vec![arg(v.ideal_coupling),
                 arg(v.transport_units)]
        }
        _ => return Err("unknown digestion rule".into()),
    };
    Ok(args)
}
