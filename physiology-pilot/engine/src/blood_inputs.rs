use crate::{AnyError, arg};
use serde::Deserialize;

#[derive(Deserialize)]
enum PlateletEvent {
    #[serde(rename = "adhesion")]
    Adhesion,
    #[serde(rename = "aggregation")]
    Aggregation,
}
impl PlateletEvent {
    fn argument(self) -> String {
        match self {
            Self::Adhesion => "adhesion",
            Self::Aggregation => "aggregation",
        }.into()
    }
}

#[derive(Deserialize)]
enum Complex {
    #[serde(rename = "intrinsic_tenase")]
    IntrinsicTenase,
    #[serde(rename = "extrinsic_tenase")]
    ExtrinsicTenase,
    #[serde(rename = "prothrombinase")]
    Prothrombinase,
}
impl Complex {
    fn argument(self) -> String {
        match self {
            Self::IntrinsicTenase => "intrinsic_tenase",
            Self::ExtrinsicTenase => "extrinsic_tenase",
            Self::Prothrombinase => "prothrombinase",
        }.into()
    }
}

#[derive(Deserialize)]
enum FibrinolyticAgent {
    #[serde(rename = "tpa")]
    Tpa,
    #[serde(rename = "upa")]
    Upa,
    #[serde(rename = "plasmin")]
    Plasmin,
    #[serde(rename = "pai1")]
    Pai1,
    #[serde(rename = "alpha2_antiplasmin")]
    Alpha2Antiplasmin,
    #[serde(rename = "tafi")]
    Tafi,
}
impl FibrinolyticAgent {
    fn argument(self) -> String {
        match self {
            Self::Tpa => "tpa",
            Self::Upa => "upa",
            Self::Plasmin => "plasmin",
            Self::Pai1 => "pai1",
            Self::Alpha2Antiplasmin => "alpha2_antiplasmin",
            Self::Tafi => "tafi",
        }.into()
    }
}

#[derive(Deserialize)]
enum Abo {
    #[serde(rename = "A")]
    A,
    #[serde(rename = "B")]
    B,
    #[serde(rename = "AB")]
    AB,
    #[serde(rename = "O")]
    O,
}
impl Abo {
    fn argument(self) -> String {
        match self {
            Self::A => "A",
            Self::B => "B",
            Self::AB => "AB",
            Self::O => "O",
        }.into()
    }
}

#[derive(Deserialize)]
enum Allele {
    #[serde(rename = "A")]
    A,
    #[serde(rename = "B")]
    B,
    #[serde(rename = "O")]
    O,
}
impl Allele {
    fn argument(self) -> String {
        match self {
            Self::A => "A",
            Self::B => "B",
            Self::O => "O",
        }.into()
    }
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CompositionHematocrit {
    packed_ul: Option<i64>,
    total_ul: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlasmaAlbuminRatio {
    albumin_mg_per_l: Option<i64>,
    globulin_mg_per_l: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct OsmosisClassify {
    simple_membrane_same_units: Option<bool>,
    inside_total: Option<i64>,
    outside_total: Option<i64>,
    inside_effective: Option<i64>,
    outside_effective: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlasmaPhRange {
    ph_x100: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CellsDifferentialCount {
    total_cells_per_ul: Option<i64>,
    fraction_bp: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RbcProductionResources {
    protein: Option<bool>,
    iron: Option<bool>,
    folate: Option<bool>,
    b12: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct PlateletBinding {
    event: Option<PlateletEvent>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CoagulationVitaminK {
    factor: Option<i64>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct CoagulationComplex {
    complex: Option<Complex>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct FibrinolysisRole {
    agent: Option<FibrinolyticAgent>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AboAntigens {
    ordinary_adult_abo_model: Option<bool>,
    group: Option<Abo>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AboGenotype {
    ordinary_h_present_model: Option<bool>,
    first_allele: Option<Allele>,
    second_allele: Option<Allele>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AboTyping {
    ordinary_adult_abo_model: Option<bool>,
    forward_a: Option<bool>,
    forward_b: Option<bool>,
    reverse_a: Option<bool>,
    reverse_b: Option<bool>,
    o_cell_control: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct AboRbcAntigenConflict {
    ordinary_adult_abo_model: Option<bool>,
    donor: Option<Abo>,
    recipient: Option<Abo>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct RhDAntigen {
    d_present: Option<bool>,
}

#[derive(Deserialize)]
#[serde(deny_unknown_fields)]
struct VolumeEstimate {
    mass_g: Option<i64>,
}

pub fn arguments(rule: &str, input: &str) -> Result<Vec<String>, AnyError> {
    let args = match rule {
        "blood.composition.hematocrit" => {
            let v: CompositionHematocrit = serde_json::from_str(input)?;
            vec![arg(v.packed_ul), arg(v.total_ul)]
        }
        "blood.plasma.albumin_ratio" => {
            let v: PlasmaAlbuminRatio = serde_json::from_str(input)?;
            vec![arg(v.albumin_mg_per_l), arg(v.globulin_mg_per_l)]
        }
        "blood.osmosis.classify" => {
            let v: OsmosisClassify = serde_json::from_str(input)?;
            vec![arg(v.simple_membrane_same_units), arg(v.inside_total), arg(v.outside_total), arg(v.inside_effective), arg(v.outside_effective)]
        }
        "blood.plasma.ph_range" => {
            let v: PlasmaPhRange = serde_json::from_str(input)?;
            vec![arg(v.ph_x100)]
        }
        "blood.cells.differential_count" => {
            let v: CellsDifferentialCount = serde_json::from_str(input)?;
            vec![arg(v.total_cells_per_ul), arg(v.fraction_bp)]
        }
        "blood.rbc.production_resources" => {
            let v: RbcProductionResources = serde_json::from_str(input)?;
            vec![arg(v.protein), arg(v.iron), arg(v.folate), arg(v.b12)]
        }
        "blood.platelet.binding" => {
            let v: PlateletBinding = serde_json::from_str(input)?;
            vec![v.event.map(PlateletEvent::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.coagulation.vitamin_k" => {
            let v: CoagulationVitaminK = serde_json::from_str(input)?;
            vec![arg(v.factor)]
        }
        "blood.coagulation.complex" => {
            let v: CoagulationComplex = serde_json::from_str(input)?;
            vec![v.complex.map(Complex::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.fibrinolysis.role" => {
            let v: FibrinolysisRole = serde_json::from_str(input)?;
            vec![v.agent.map(FibrinolyticAgent::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.abo.antigens" => {
            let v: AboAntigens = serde_json::from_str(input)?;
            vec![arg(v.ordinary_adult_abo_model), v.group.map(Abo::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.abo.genotype" => {
            let v: AboGenotype = serde_json::from_str(input)?;
            vec![arg(v.ordinary_h_present_model), v.first_allele.map(Allele::argument).unwrap_or_else(|| "missing".into()), v.second_allele.map(Allele::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.abo.typing" => {
            let v: AboTyping = serde_json::from_str(input)?;
            vec![arg(v.ordinary_adult_abo_model), arg(v.forward_a), arg(v.forward_b), arg(v.reverse_a), arg(v.reverse_b), arg(v.o_cell_control)]
        }
        "blood.abo.rbc_antigen_conflict" => {
            let v: AboRbcAntigenConflict = serde_json::from_str(input)?;
            vec![arg(v.ordinary_adult_abo_model), v.donor.map(Abo::argument).unwrap_or_else(|| "missing".into()), v.recipient.map(Abo::argument).unwrap_or_else(|| "missing".into())]
        }
        "blood.rh.d_antigen" => {
            let v: RhDAntigen = serde_json::from_str(input)?;
            vec![arg(v.d_present)]
        }
        "blood.volume.estimate" => {
            let v: VolumeEstimate = serde_json::from_str(input)?;
            vec![arg(v.mass_g)]
        }
        _ => return Err("unknown blood rule".into()),
    };
    Ok(args)
}
