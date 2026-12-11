import Std

namespace EndocrineCatalog

set_option maxHeartbeats 10000000
set_option maxRecDepth 90000

-- Generated from the reviewed knowledge catalog. These are source-linked
-- educational statements; the theorems check structural catalog properties.
structure Concept where
  id : String
  title : String
  statement : String
  sectionNumber : Nat
  txtStart : Nat
  txtEnd : Nat
  printedPages : List Nat
  prerequisites : List String
  executableRule : Option String
  deriving Repr

def concepts : List Concept := [
  ⟨"endocrine.general.communication", "内分泌信号的空间传递", "激素可经血液作用于远处靶细胞，也可在局部作用于邻近、原分泌细胞自身或在细胞内部产生效应；神经内分泌由特化神经元释放。", 1, 4684, 4692, [337, 338], [], some "endocrine.general.communication"⟩,
  ⟨"endocrine.general.hormone_origin", "激素主要来源及化学类别", "不同组织可产生相同或相关信号。按教材主要来源区分下丘脑、腺垂体、松果体、甲状腺、甲状旁腺、胰岛、肾上腺及功能器官等。", 1, 4693, 4746, [338, 339], [], some "endocrine.general.hormone_origin"⟩,
  ⟨"endocrine.general.chemical_class", "按化学结构划分激素", "胺类多为氨基酸衍生物；多肽蛋白激素由前体加工；类固醇以胆固醇为前体；类花生酸为脂肪酸衍生物。", 1, 4748, 4759, [340, 341], [], some "endocrine.general.chemical_class"⟩,
  ⟨"endocrine.general.receptor_location", "激素经典受体定位", "典型肽类、儿茶酚胺通过膜受体启动胞内信号；类固醇、甲状腺激素和钙三醇主要利用胞内核受体调节基因表达；存在非基因组效应。", 1, 4762, 4785, [341, 342, 343], [], some "endocrine.general.receptor_location"⟩,
  ⟨"endocrine.general.receptor_signal", "代表性激素受体与信号", "激素的受体亚型决定信号机制；按明确代表性受体区分Gs、Gi、Gq、受体酪氨酸激酶、激酶相关受体、鸟苷酸环化酶和核受体。", 1, 4764, 4793, [342, 343, 350, 354, 355, 373, 374], ["endocrine.general.receptor_location"], some "endocrine.general.receptor_signal"⟩,
  ⟨"endocrine.general.gprotein", "三类G蛋白的典型方向", "Gs典型促进腺苷酸环化酶，Gi抑制该酶，Gq激活磷脂酶C；下游信号和细胞效应还取决于其他条件。", 1, 4785, 4791, [342], ["endocrine.general.receptor_signal"], some "endocrine.general.gprotein"⟩,
  ⟨"endocrine.general.nuclear_path", "经典基因组作用的环节", "经典脂溶性激素核受体模型中，激素经适宜转运/膜通透进入细胞，配体结合改变核受体调节功能，继而影响靶基因转录和蛋白表达。", 1, 4792, 4793, [342, 343, 358, 359], ["endocrine.general.receptor_location"], some "endocrine.general.nuclear_path"⟩,
  ⟨"endocrine.general.interaction", "激素相互作用的分类", "协同体现联合效应超过简单相加，拮抗为相反方向，允许作用指某激素使另一激素发挥充分效应，竞争指有限结合位点的争夺。", 1, 4809, 4813, [344], [], some "endocrine.general.interaction"⟩,
  ⟨"endocrine.general.feedback_scope", "内分泌轴的反馈层级", "靶腺激素可反馈至下丘脑与垂体（长反馈），垂体激素反馈下丘脑（短反馈），下丘脑信号也可自我调节（超短反馈）；生殖过程中存在特定正反馈。", 1, 4820, 4826, [345, 346], [], some "endocrine.general.feedback_scope"⟩,
  ⟨"endocrine.general.binding_partition", "结合型与游离型的守恒示意", "给定一个假想池的总量与已知结合比例，用精确整数分数计算结合部分和游离部分，其和等于总量。不是对实验室游离激素浓度的估算。", 1, 4792, 4795, [342, 343, 358, 368], ["endocrine.general.receptor_location"], some "endocrine.general.binding_partition"⟩,
  ⟨"endocrine.general.signal_gain", "分子信号放大的理想比率", "在假想计数模型中，已知输入和输出分子数时，放大比为输出/输入；保留精确分数，输入须非零。", 1, 4804, 4808, [343, 344], [], some "endocrine.general.signal_gain"⟩,
  ⟨"endocrine.pituitary.route", "下丘脑到垂体的两条联系", "下丘脑小细胞分泌调节肽，经正中隆起初级毛细血管丛及门脉到腺垂体；视上核和室旁核等大细胞轴突直接到神经垂体释放。", 2, 4827, 4843, [346, 347, 348, 353], [], some "endocrine.pituitary.route"⟩,
  ⟨"endocrine.pituitary.hypothalamic_control", "下丘脑调节激素和垂体反应", "促垂体激素与抑制信号调节腺垂体各细胞；TRH→TSH，CRH→ACTH，脉冲GnRH→FSH/LH，GHRH促进GH而SST抑制GH，多巴胺抑制PRL。", 2, 4844, 4857, [348, 349], ["endocrine.pituitary.route"], some "endocrine.pituitary.hypothalamic_control"⟩,
  ⟨"endocrine.pituitary.anterior_cell", "腺垂体细胞的代表激素", "腺垂体有多类激素产生细胞，代表性输出为GH、PRL、TSH、ACTH和FSH/LH。", 2, 4858, 4859, [338, 349, 353], ["endocrine.pituitary.route"], some "endocrine.pituitary.anterior_cell"⟩,
  ⟨"endocrine.pituitary.axis", "主要三段内分泌轴", "经典下丘脑释放激素驱动垂体促激素，再驱动相应靶腺或器官输出；GH-IGF轴以多组织尤其肝为重要中继。", 2, 4845, 4854, [348, 350, 351], ["endocrine.pituitary.hypothalamic_control"], some "endocrine.pituitary.axis"⟩,
  ⟨"endocrine.pituitary.gh_action", "生长激素的直接和间接作用", "GH通过GHR调节代谢并诱导IGF-1生成，IGF-1介导相当一部分骨和其他组织生长效应；作用依年龄、组织和生理条件不同。", 2, 4859, 4866, [349, 350], ["endocrine.general.receptor_signal"], some "endocrine.pituitary.gh_action"⟩,
  ⟨"endocrine.pituitary.gh_regulation", "GH分泌的代表性调节", "GHRH促进、SST抑制GH释放；GH-IGF反馈及睡眠相关信号共同改变分泌节律。", 2, 4867, 4869, [350, 351], ["endocrine.pituitary.gh_action"], some "endocrine.pituitary.gh_regulation"⟩,
  ⟨"endocrine.pituitary.prl_regulation", "催乳素的基础抑制与反射", "多巴胺提供对PRL的持续抑制，哺乳期吸吮相关神经内分泌反射可减弱这一抑制并促进PRL输出。", 2, 4877, 4878, [352], ["endocrine.pituitary.hypothalamic_control"], some "endocrine.pituitary.prl_regulation"⟩,
  ⟨"endocrine.pituitary.lactation", "催乳素和缩宫素的分工", "PRL促进乳汁生成和维持泌乳；OT促乳腺腺泡周围肌上皮收缩，参与射乳。两者由不同的内分泌通路输出。", 2, 4870, 4872, [352, 354, 355], ["endocrine.pituitary.route"], some "endocrine.pituitary.lactation"⟩,
  ⟨"endocrine.pituitary.posterior_hormone", "神经垂体释放的两种激素", "VP和OT主要在下丘脑大细胞神经元合成，经轴突运输并从神经垂体末梢释放；神经垂体不是它们的主要合成部位。", 2, 4880, 4885, [348, 353, 354, 355], ["endocrine.pituitary.route"], some "endocrine.pituitary.posterior_hormone"⟩,
  ⟨"endocrine.pituitary.vp_receptor", "升压素V1a和V2作用", "代表性V2经cAMP信号增加集合管水通透性；血管平滑肌V1a经Gq相关途径介导收缩倾向。", 2, 4884, 4886, [353, 354], ["endocrine.pituitary.posterior_hormone"], some "endocrine.pituitary.vp_receptor"⟩,
  ⟨"endocrine.pituitary.vp_regulation", "升压素的渗透与容量调节", "有效血浆渗透压升高及有效循环容量降低均可促进VP释放，生理上还受其他神经体液调节。", 2, 4884, 4886, [353, 354], ["endocrine.pituitary.vp_receptor"], some "endocrine.pituitary.vp_regulation"⟩,
  ⟨"endocrine.pituitary.ot_reflex", "缩宫素的神经内分泌反射", "分娩特定阶段宫颈扩张的反馈可促进OT释放；哺乳期乳头感觉传入可促进OT释放和射乳。", 2, 4889, 4895, [354, 355], ["endocrine.pituitary.posterior_hormone"], some "endocrine.pituitary.ot_reflex"⟩,
  ⟨"endocrine.pineal.melatonin", "褪黑素昼夜节律", "松果体褪黑素信号受视交叉上核相关网络及光暗周期调节，通常夜间较高、日间较低，有助于协调内在节律。", 2, 4896, 4899, [355, 356], [], some "endocrine.pineal.melatonin"⟩,
  ⟨"endocrine.thyroid.follicular_cell", "甲状腺细胞类型分工", "滤泡上皮细胞合成和释放TH并与滤泡胶质共同储存前体；滤泡旁C细胞生成降钙素。", 3, 4900, 4905, [356, 367], [], some "endocrine.thyroid.follicular_cell"⟩,
  ⟨"endocrine.thyroid.synthesis", "甲状腺激素合成与释放步骤", "Tg合成与碘摄取经顶端侧碘化、偶联形成含TH的胞外胶质，TSH促进胶质内吞和蛋白水解，释放T3、T4并回收MIT/DIT中的碘。", 3, 4905, 4933, [356, 357, 358], ["endocrine.thyroid.follicular_cell"], some "endocrine.thyroid.synthesis"⟩,
  ⟨"endocrine.thyroid.nis_stoichiometry", "钠碘同向转运化学计量", "教材NIS每次代表性同向转运事件携带2个Na⁺及1个I⁻。给定假想事件数，输出两类离子数与净正电荷数。", 3, 4923, 4928, [357], ["endocrine.thyroid.synthesis"], some "endocrine.thyroid.nis_stoichiometry"⟩,
  ⟨"endocrine.thyroid.coupling", "MIT和DIT生成TH的代表组合", "Tg内特定方向的MIT与DIT偶联可生成T3；DIT与DIT偶联生成T4，碘取代位置与偶联方向决定产物。", 3, 4919, 4922, [357, 358], ["endocrine.thyroid.synthesis"], some "endocrine.thyroid.coupling"⟩,
  ⟨"endocrine.thyroid.iodine_bookkeeping", "甲状腺激素分子的碘原子计数", "在纯分子计数模型中，T3含3个碘原子、T4含4个碘原子；总碘原子数=3nT3+4nT4。", 3, 4903, 4905, [356, 357], ["endocrine.thyroid.coupling"], some "endocrine.thyroid.iodine_bookkeeping"⟩,
  ⟨"endocrine.thyroid.deiodination", "T4的外周转化", "T4经适宜外环脱碘可生成T3，经内环脱碘可生成生物活性较低的rT3；不同脱碘酶与组织决定局部作用。", 3, 4934, 4938, [358], ["endocrine.thyroid.synthesis"], some "endocrine.thyroid.deiodination"⟩,
  ⟨"endocrine.thyroid.transport", "TH血浆运输的代表形式", "TH大部分与血浆转运蛋白结合，游离成分能够参与靶细胞作用与反馈；结合储备缓冲短时分泌变化。", 3, 4934, 4936, [358], ["endocrine.thyroid.synthesis"], some "endocrine.thyroid.transport"⟩,
  ⟨"endocrine.thyroid.effects", "TH生理作用按系统区分", "生理量TH支持脑骨发育和成熟器官代谢，调节能量周转并支持心肌功能与神经兴奋性；具体效应依剂量、时程及组织。", 3, 4948, 4984, [359, 360, 361], ["endocrine.general.nuclear_path"], some "endocrine.thyroid.effects"⟩,
  ⟨"endocrine.thyroid.axis_feedback", "HPT轴的负反馈方向", "在完整反馈且其他因素固定的模型中，外周TH信号增强可抑制TRH和TSH；信号减弱解除部分抑制。", 3, 4985, 5005, [361, 362], ["endocrine.pituitary.axis"], some "endocrine.thyroid.axis_feedback"⟩,
  ⟨"endocrine.thyroid.tsh_action", "TSH的直接作用", "TSH通过滤泡细胞的受体促进TH合成、释放并支持滤泡结构与生长。", 3, 4988, 5002, [361, 362], ["endocrine.thyroid.synthesis"], some "endocrine.thyroid.tsh_action"⟩,
  ⟨"endocrine.thyroid.iodine_autoregulation", "碘过量与甲状腺自身调节", "甲状腺可因碘可用性变化调节合成，突发高碘可暂时抑制碘有机化，随后可能出现脱逸；实际效应依状态。", 3, 5006, 5009, [363], [], some "endocrine.thyroid.iodine_autoregulation"⟩,
  ⟨"endocrine.calcium.pth_feedback", "离子钙与PTH负反馈", "离子钙信号降低时，完整CaSR相关调控减弱对PTH的抑制，PTH倾向增加；钙信号升高时相反。", 4, 5030, 5033, [346, 364], [], some "endocrine.calcium.pth_feedback"⟩,
  ⟨"endocrine.calcium.pth_targets", "PTH对肾骨的代表效应", "PTH作用于肾增加钙重吸收、减少近端磷重吸收、促进活性维生素D形成；在骨可通过成骨谱系调节破骨细胞。", 4, 5017, 5029, [364, 365], ["endocrine.calcium.pth_feedback"], some "endocrine.calcium.pth_targets"⟩,
  ⟨"endocrine.calcium.pth_bone_pattern", "PTH与骨重塑的时程差异", "教材图11-17对持续与间歇的PTH信号作机制比较：持续较强信号可偏向骨吸收，间歇性信号可偏向骨形成；净效应依多因素。", 4, 5027, 5038, [364, 365], ["endocrine.calcium.pth_targets"], some "endocrine.calcium.pth_bone_pattern"⟩,
  ⟨"endocrine.calcium.vitd_activation", "维生素D的活化路线", "维D3可以由皮肤前体经光化学过程产生或来自膳食；经肝25羟化，再经肾1α羟化生成钙三醇。", 4, 5040, 5044, [365, 366], [], some "endocrine.calcium.vitd_activation"⟩,
  ⟨"endocrine.calcium.calcitriol_targets", "钙三醇的代表靶效应", "钙三醇经VDR调节基因转录，促进小肠钙磷吸收并参与肾和骨的钙磷稳态；骨的净效应依生理条件。", 4, 5042, 5053, [365, 366], ["endocrine.calcium.vitd_activation"], some "endocrine.calcium.calcitriol_targets"⟩,
  ⟨"endocrine.calcium.calcitriol_feedback", "钙三醇生成的调控方向", "PTH促进肾1α羟化相关活化，钙三醇自身反馈限制其合成；低钙信号可经PTH提高活化。", 4, 5054, 5055, [367], ["endocrine.calcium.vitd_activation"], some "endocrine.calcium.calcitriol_feedback"⟩,
  ⟨"endocrine.calcium.calcitonin", "降钙素的分泌及作用", "离子钙升高可促进降钙素分泌；降钙素可抑制破骨细胞活动，参与钙稳态，成人中并非唯一主要调节因子。", 4, 5056, 5061, [367], [], some "endocrine.calcium.calcitonin"⟩,
  ⟨"endocrine.adrenal.zone", "肾上腺不同区域的激素", "从外到内球状带主要产生盐皮质激素，束状带主要产生糖皮质激素，网状带主要产生弱雄激素；髓质嗜铬细胞产生儿茶酚胺。", 5, 5063, 5067, [368, 371], [], some "endocrine.adrenal.zone"⟩,
  ⟨"endocrine.adrenal.steroid_synthesis", "皮质激素合成的代表分支", "各皮质带以胆固醇为共同来源，经孕烯醇酮等中间体和不同酶系形成盐皮质、糖皮质或雄激素类。", 5, 5068, 5074, [368, 369], ["endocrine.adrenal.zone"], some "endocrine.adrenal.steroid_synthesis"⟩,
  ⟨"endocrine.adrenal.cortisol_effect", "糖皮质激素的主要生理效应", "糖皮质激素调节葡萄糖生产及蛋白周转，对血管反应具有允许作用，并参与免疫炎症调节和应激适应。", 5, 5075, 5087, [369, 370, 371], ["endocrine.adrenal.zone"], some "endocrine.adrenal.cortisol_effect"⟩,
  ⟨"endocrine.adrenal.hpa_feedback", "下丘脑垂体肾上腺轴反馈", "完整HPA轴中，CRH促进ACTH，ACTH促进皮质醇；外周GC信号升高可反馈抑制上游，急性应激等输入可改变净效应。", 5, 5084, 5087, [370, 371], ["endocrine.pituitary.axis"], some "endocrine.adrenal.hpa_feedback"⟩,
  ⟨"endocrine.adrenal.aldosterone_action", "醛固酮在远端肾单位的作用", "醛固酮经MR支持远端肾单位钠通道及钠钾泵相关能力，促进钠重吸收及钾分泌倾向；实际水与电解质变化依流量等条件。", 5, 5088, 5094, [371], ["endocrine.adrenal.zone"], some "endocrine.adrenal.aldosterone_action"⟩,
  ⟨"endocrine.adrenal.aldosterone_control", "醛固酮的主要分泌调控", "AngII及细胞外钾增加是主要促醛固酮信号；ACTH有时短时影响，但不是长期主要决定因素。", 5, 5095, 5099, [371], ["endocrine.adrenal.aldosterone_action"], some "endocrine.adrenal.aldosterone_control"⟩,
  ⟨"endocrine.adrenal.medulla_activation", "肾上腺髓质的神经内分泌调节", "交感节前纤维释放ACh，激活嗜铬细胞烟碱型受体并促儿茶酚胺释放；皮质相关信号也影响合成。", 5, 5102, 5113, [371, 372], ["endocrine.adrenal.zone"], some "endocrine.adrenal.medulla_activation"⟩,
  ⟨"endocrine.adrenal.stress_comparison", "应急与应激反应的两类系统", "交感-肾上腺髓质通路通常快速动员，HPA轴糖皮质激素调节相对较缓并支持持续应激适应；两系统协同且时间重叠。", 5, 5084, 5087, [370, 371, 372], ["endocrine.adrenal.medulla_activation", "endocrine.adrenal.hpa_feedback"], some "endocrine.adrenal.stress_comparison"⟩,
  ⟨"endocrine.islet.cell_type", "胰岛主要内分泌细胞", "α细胞主要分泌胰高血糖素，β细胞主要分泌胰岛素，δ细胞主要分泌SST，PP类细胞分泌胰多肽。", 6, 5117, 5120, [373, 375], [], some "endocrine.islet.cell_type"⟩,
  ⟨"endocrine.islet.insulin_processing", "胰岛素合成与前体加工", "β细胞内胰岛素由前胰岛素原经加工为胰岛素原，再切割C肽并形成具有A、B链及二硫键的成熟胰岛素。", 6, 5121, 5123, [373], ["endocrine.islet.cell_type"], some "endocrine.islet.insulin_processing"⟩,
  ⟨"endocrine.islet.c_peptide_count", "胰岛素与C肽理论等摩尔生成", "在给定完全加工的假想胰岛素原分子数下，每个前体生成一个胰岛素和一个C肽。两种物质血浓度并非相等。", 6, 5123, 5123, [373], ["endocrine.islet.insulin_processing"], some "endocrine.islet.c_peptide_count"⟩,
  ⟨"endocrine.islet.insulin_signaling", "胰岛素受体两条经典信号支路", "胰岛素受体内在酪氨酸激酶活化并通过IRS等启动PI3K-Akt代谢支路及MAPK相关生长信号；肌脂组织GLUT4转位为代表效应。", 6, 5124, 5128, [373, 374], ["endocrine.general.receptor_signal"], some "endocrine.islet.insulin_signaling"⟩,
  ⟨"endocrine.islet.insulin_action", "胰岛素代表性靶效应", "胰岛素促进骨骼肌和脂肪细胞葡萄糖利用、促进肝肌糖原合成、抑制肝糖异生和脂解，支持蛋白合成；肝糖摄取机制不等于肌脂GLUT4。", 6, 5129, 5136, [374, 375], ["endocrine.islet.insulin_signaling"], some "endocrine.islet.insulin_action"⟩,
  ⟨"endocrine.islet.beta_glucose_path", "葡萄糖刺激β细胞分泌的经典链", "教材β细胞模型中，葡萄糖代谢提升ATP/ADP，使ATP敏感钾通道关闭，膜去极化后电压门控钙通道开放，Ca²⁺进入触发分泌颗粒胞吐。", 6, 5156, 5165, [376], ["endocrine.islet.insulin_processing"], some "endocrine.islet.beta_glucose_path"⟩,
  ⟨"endocrine.islet.biphasic", "β细胞双相分泌", "持续刺激的经典实验示意中，第一相为迅速释放已准备好的颗粒，随后第二相由后续颗粒动员和持续分泌支持。", 6, 5156, 5157, [376], ["endocrine.islet.beta_glucose_path"], some "endocrine.islet.biphasic"⟩,
  ⟨"endocrine.islet.insulin_regulation", "胰岛素分泌的代表性信号", "营养物质与胃肠、胰岛、神经信号共同调节β细胞；GLP-1/GIP具有葡萄糖依赖性促分泌效应，SST与α2肾上腺素能输入可抑制。", 6, 5137, 5166, [375, 376, 377], ["endocrine.islet.beta_glucose_path"], some "endocrine.islet.insulin_regulation"⟩,
  ⟨"endocrine.islet.glucagon_action", "胰高血糖素的主要效应", "胰高血糖素通过肝细胞受体等促进肝糖原分解和糖异生，帮助维持供糖；不把骨骼肌糖原分解作为其主要直接靶效应。", 6, 5167, 5170, [377, 378], ["endocrine.islet.cell_type"], some "endocrine.islet.glucagon_action"⟩,
  ⟨"endocrine.islet.glucagon_regulation", "胰高血糖素的分泌调节", "完整稳态模型中，葡萄糖降低以及某些氨基酸信号可促胰高血糖素分泌；局部胰岛素与SST直接抑制，交感β信号可促进。", 6, 5171, 5174, [375, 377, 378], ["endocrine.islet.glucagon_action"], some "endocrine.islet.glucagon_regulation"⟩,
  ⟨"endocrine.islet.glucose_hormone", "血糖稳态代表激素作用对照", "教材对照中胰岛素总体支持降糖方向；胰高血糖素、肾上腺素和糖皮质激素通过不同途径支持升糖方向；实际净血糖为多过程共同结果。", 6, 5176, 5186, [378], ["endocrine.islet.insulin_action", "endocrine.islet.glucagon_action"], some "endocrine.islet.glucose_hormone"⟩,
  ⟨"endocrine.islet.secretion_feedback", "胰岛激素对葡萄糖的反馈方向", "在其他条件稳定的简化内分泌反馈中，葡萄糖信号升高时β细胞分泌倾向增加而α细胞输出倾向减少，信号降低时方向相反。", 6, 5156, 5157, [375, 376, 377, 378], ["endocrine.islet.insulin_regulation", "endocrine.islet.glucagon_regulation"], some "endocrine.islet.secretion_feedback"⟩,
  ⟨"endocrine.tissue.eicosanoid_path", "前列腺素等脂质信号的合成路径", "膜磷脂经PLA2释放花生四烯酸，COX相关反应形成PGG2/PGH2，共同中间产物经不同酶系形成多种前列腺素及血栓烷。", 7, 5191, 5196, [378, 379, 380], [], some "endocrine.tissue.eicosanoid_path"⟩,
  ⟨"endocrine.tissue.adipokines", "脂肪组织的内分泌信号", "脂肪细胞以瘦素等向中枢及其他组织传递内环境信息，脂联素参与外周代谢调节；它们不是可直接用于控制体重的单一开关。", 7, 5197, 5204, [380], [], some "endocrine.tissue.adipokines"⟩,
  ⟨"endocrine.tissue.musculoskeletal", "肌骨组织的代表分泌信号", "肌肉与骨具有内分泌和局部信号功能。肌肉抑制素参与限制肌组织生长，骨源FGF23参与磷代谢；部分骨钙素跨器官作用仍需按证据范围理解。", 7, 5205, 5208, [381], [], some "endocrine.tissue.musculoskeletal"⟩,
  ⟨"endocrine.tissue.organ_origin", "非经典内分泌器官与信号", "心脏、肝、肾等维持稳态的器官也产生调节信号：心房利尿钠肽、肝IGF-1、肾EPO和肾素等。", 7, 5209, 5214, [381, 382], [], some "endocrine.tissue.organ_origin"⟩,
  ⟨"endocrine.general.endocrine_definition", "内分泌和外分泌的区别", "外分泌产物常经导管进入体表或腔道；内分泌信号释放至体液并作用于靶细胞，经典内分泌腺不依赖外分泌导管。", 1, 4682, 4686, [337], ["endocrine.general.communication"], none⟩,
  ⟨"endocrine.general.hormone_definition", "激素作为信息物质", "激素由有关细胞产生并传递调节信息，经相应受体改变靶细胞固有功能，不是能量本身或所有反应的直接物质来源。", 1, 4684, 4690, [337, 338, 343], ["endocrine.general.communication"], none⟩,
  ⟨"endocrine.general.sources", "经典内分泌腺与功能器官", "内分泌系统涵盖垂体、甲状腺等经典腺体以及众多器官的分泌细胞，共同参与生理整合。", 1, 4685, 4690, [337, 338, 339], ["endocrine.general.hormone_origin"], none⟩,
  ⟨"endocrine.general.homeostasis", "激素参与内环境稳态", "激素网络通过相互作用与细胞反应调节体液、电解质、代谢、发育及生殖等过程。", 1, 4747, 4747, [339], ["endocrine.general.hormone_definition"], none⟩,
  ⟨"endocrine.general.peptide_synthesis", "肽蛋白激素的前体加工", "肽和蛋白质激素通常经核糖体翻译、内质网/高尔基体加工及囊泡储存等过程形成，常经胞吐释放。", 1, 4753, 4754, [340], ["endocrine.general.chemical_class"], none⟩,
  ⟨"endocrine.general.amine_storage", "胺类激素的储存差异", "典型儿茶酚胺储于细胞内囊泡，甲状腺激素前体主要储于细胞外滤泡胶质；胺类并不共享同一释放方式。", 1, 4751, 4752, [340], ["endocrine.general.chemical_class"], none⟩,
  ⟨"endocrine.general.steroid_synthesis", "类固醇的共同生化前体", "肾上腺皮质和性腺等组织利用胆固醇及特定酶谱合成不同甾体信号；传统甾体激素多在合成后跨膜释放。", 1, 4755, 4758, [340, 341], ["endocrine.general.chemical_class"], none⟩,
  ⟨"endocrine.general.eicosanoid_local", "类花生酸的局部信号特征", "类花生酸多源自多不饱和脂肪酸的酶促转化，常在局部快速生成和作用；不等同于远距腺体激素。", 1, 4759, 4759, [341], ["endocrine.general.chemical_class"], none⟩,
  ⟨"endocrine.general.receptor_specificity", "靶细胞特异性", "是否有相应受体、受体数量及其信号耦联决定细胞是否响应，循环中存在激素不等于每个组织都产生相同效应。", 1, 4760, 4763, [341, 342, 343], ["endocrine.general.receptor_location"], none⟩,
  ⟨"endocrine.general.affinity", "受体亲和力与反应性", "配体和受体结合受到亲和力、有效配体浓度及受体状态影响；反应还取决于受体后转导系统。", 1, 4762, 4763, [341, 342], ["endocrine.general.receptor_specificity"], none⟩,
  ⟨"endocrine.general.membrane_receptors", "膜受体的代表结构", "膜受体包括七跨膜G蛋白耦联受体、内在酶活性型及招募胞内激酶等类型，胞内信号方式各异。", 1, 4764, 4785, [342], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.general.first_second_messenger", "第一信使和第二信使", "细胞外激素为第一信使，膜受体激活后形成或改变胞内信号分子如cAMP，将信息传给下游蛋白。", 1, 4786, 4791, [342], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.general.camp_pka", "AC-cAMP-PKA经典支路", "Gs相关腺苷酸环化酶催化ATP生成cAMP，后者调节PKA及其他效应蛋白，形成下游磷酸化信号。", 1, 4785, 4791, [342], ["endocrine.general.gprotein"], none⟩,
  ⟨"endocrine.general.plc", "PLC-IP3-DAG支路", "Gq相关PLC活性使膜磷脂信号转成IP3和DAG，分别涉及胞内钙动员和蛋白激酶C等效应。", 1, 4775, 4777, [342], ["endocrine.general.gprotein"], none⟩,
  ⟨"endocrine.general.receptor_kinases", "受体酪氨酸激酶和相关激酶", "胰岛素受体本身具有酪氨酸激酶相关活性；GH等细胞因子受体依赖募集的胞内激酶，二者不能混同。", 1, 4778, 4781, [342, 350, 373, 374], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.general.cgmp", "鸟苷酸环化酶的两类机制", "ANP可经膜受体型鸟苷酸环化酶提高cGMP，NO则可直接作用于可溶性鸟苷酸环化酶。", 1, 4782, 4783, [342], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.general.nongenomic", "激素非基因组效应", "一些传统核受体激素也存在较快速的膜或胞质相关信号作用，经典转录模型不能说明所有生物效应。", 1, 4792, 4793, [342, 343, 359], ["endocrine.general.nuclear_path"], none⟩,
  ⟨"endocrine.general.termination", "激素作用终止的层次", "信号终止可以发生于激素清除、受体脱敏、第二信使代谢和蛋白去磷酸化等层次，使细胞能感受新的调节信号。", 1, 4794, 4795, [343], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.general.amplification", "级联式信号放大", "少量激素结合可通过多个酶促和信号转导层次产生较大的输出；不同路径的增益并不是固定通用常数。", 1, 4804, 4808, [343, 344], ["endocrine.general.signal_gain"], none⟩,
  ⟨"endocrine.general.synergy", "激素协同作用", "多激素可在同一生理过程由不同机制相互增强，真正协同须与明确基准比较，而非任意效应相加。", 1, 4809, 4811, [344], ["endocrine.general.interaction"], none⟩,
  ⟨"endocrine.general.antagonism", "激素拮抗与稳态", "某些激素促进某一过程，另一些抑制它，方向不同有助于反馈稳态，但不保证在任意条件下恰好抵消。", 1, 4812, 4812, [344], ["endocrine.general.interaction"], none⟩,
  ⟨"endocrine.general.permissive", "允许作用", "允许作用指已有的激素信号维持靶组织对其他信号的充分反应，例如生理GC与血管反应性有关。", 1, 4812, 4812, [344], ["endocrine.general.interaction"], none⟩,
  ⟨"endocrine.general.rhythm", "激素分泌的时间组织", "内分泌输出存在脉冲式、昼夜及更长周期变化，单时点不能代表整段分泌活动。", 1, 4814, 4818, [345], ["endocrine.general.feedback_scope"], none⟩,
  ⟨"endocrine.general.direct_feedback", "成分直接反馈的逻辑", "某内环境变量变化可直接作用于内分泌细胞，引起激素变化，并经靶器官反向影响原变量。", 1, 4820, 4823, [345, 346], ["endocrine.general.feedback_scope"], none⟩,
  ⟨"endocrine.general.self_feedback", "激素自身反馈", "某些激素可限制自身生成相关酶系，使输出不会无约束地持续增强。", 1, 4824, 4824, [346], ["endocrine.general.feedback_scope"], none⟩,
  ⟨"endocrine.general.neural_control", "神经调控内分泌", "下丘脑整合神经和体液信号并经垂体等输出调节功能；外周部分分泌细胞也接受神经支配。", 1, 4826, 4826, [346], ["endocrine.general.communication"], none⟩,
  ⟨"endocrine.pituitary.structure", "垂体的胚胎和结构分区", "腺垂体来源于上皮结构并含多类分泌细胞，神经垂体来自下丘脑神经组织延伸，含神经纤维和末梢。", 2, 4827, 4835, [346, 347], ["endocrine.pituitary.route"], none⟩,
  ⟨"endocrine.pituitary.portal", "垂体门脉的功能优势", "下丘脑调节信号进入门脉网络，可在较少全身循环稀释的条件下到达腺垂体。", 2, 4836, 4843, [347, 348], ["endocrine.pituitary.route"], none⟩,
  ⟨"endocrine.pituitary.neurosecretory", "神经分泌细胞双重特征", "下丘脑特化神经元响应突触和体液信号，并以合成、运输和释放激素实现神经与体液整合。", 2, 4828, 4833, [346, 347], ["endocrine.pituitary.route"], none⟩,
  ⟨"endocrine.pituitary.pulse", "促垂体释放激素动态", "促垂体细胞对下丘脑信号的响应依赖刺激的幅度、频率和时程，不能用单一恒定浓度代替所有分泌模式。", 2, 4844, 4857, [348, 349], ["endocrine.pituitary.hypothalamic_control"], none⟩,
  ⟨"endocrine.pituitary.prf_uncertain", "催乳素释放因子的范围", "教材仍将PRF表述为未完全确定的释放因子；应区分具体已知调节信号和未确认的单一实体。", 2, 4853, 4853, [348, 352], ["endocrine.pituitary.prl_regulation"], none⟩,
  ⟨"endocrine.pituitary.gh_growth", "生长激素与生长发育", "GH与IGF共同参与软骨、骨及其他组织生长的调节，正常发育还依赖甲状腺激素等其他信号及生理阶段。", 2, 4859, 4866, [349, 350], ["endocrine.pituitary.gh_action"], none⟩,
  ⟨"endocrine.pituitary.gh_metabolism", "GH与物质代谢", "GH在不同组织具有代谢调节作用，支持蛋白质合成并影响葡萄糖利用，生理效应与供能状态等相互联系。", 2, 4861, 4863, [350], ["endocrine.pituitary.gh_action"], none⟩,
  ⟨"endocrine.pituitary.gh_receptor", "GH受体信号", "GHR为激酶相关受体，配体结合改变受体构象及相关JAK等信号，进而调节靶细胞基因表达。", 2, 4864, 4865, [350], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.pituitary.igf", "IGF作为组织生长信号", "IGF-1的循环来源以肝为重要组成，多个局部组织也可生成IGF并进行局部信号作用。IGF-2调控不完全相同。", 2, 4866, 4866, [350], ["endocrine.pituitary.gh_action"], none⟩,
  ⟨"endocrine.pituitary.gh_feedback", "GH-IGF-1轴反馈", "GH及IGF-1相关反馈会改变上游释放与抑制信号，限制轴的过度输出。", 2, 4867, 4869, [350, 351], ["endocrine.pituitary.gh_regulation"], none⟩,
  ⟨"endocrine.pituitary.gh_rhythm", "生长激素的脉冲节律", "GH输出常呈脉冲性并与睡眠阶段、年龄和生理状态相关；不以单次测量推断全天输出。", 2, 4869, 4869, [351], ["endocrine.pituitary.gh_regulation"], none⟩,
  ⟨"endocrine.pituitary.prl_lactogenesis", "催乳素与乳腺功能", "PRL支持乳腺发育和泌乳；妊娠和分娩后乳腺响应还受其他激素及组织状态改变影响。", 2, 4870, 4872, [352], ["endocrine.pituitary.lactation"], none⟩,
  ⟨"endocrine.pituitary.prl_tonic", "多巴胺维持PRL基础抑制", "下丘脑多巴胺对催乳素细胞具有持续抑制影响；抑制信号改变会使PRL分泌倾向改变。", 2, 4877, 4878, [352], ["endocrine.pituitary.prl_regulation"], none⟩,
  ⟨"endocrine.pituitary.prl_other", "PRL的其他生理联系", "PRL除乳腺作用外还参与生殖及免疫等过程，作用依物种、组织、浓度动态与其他激素条件变化。", 2, 4873, 4876, [352], ["endocrine.pituitary.lactation"], none⟩,
  ⟨"endocrine.pituitary.tropic", "促激素的靶腺效应", "腺垂体促激素作用于相应外周靶腺，调节该处激素输出及部分组织功能或生长。", 2, 4879, 4879, [353], ["endocrine.pituitary.axis"], none⟩,
  ⟨"endocrine.pituitary.neurohypophysis", "神经垂体的末梢释放", "VP和OT经轴突到神经垂体，由末梢去极化、钙内流和胞吐释放到循环，而非由该处独立腺细胞合成。", 2, 4880, 4883, [348, 353], ["endocrine.pituitary.posterior_hormone"], none⟩,
  ⟨"endocrine.pituitary.vp_water", "VP与集合管的水通透性", "VP经V2受体与第二信使改变集合管水通透性，与髓质渗透梯度共同影响水重吸收。", 2, 4884, 4885, [353], ["endocrine.pituitary.vp_receptor"], none⟩,
  ⟨"endocrine.pituitary.vp_vascular", "VP血管效应", "V1a受体相关信号可调节血管平滑肌收缩；不同血管床和内环境中净反应会变化。", 2, 4885, 4885, [353], ["endocrine.pituitary.vp_receptor"], none⟩,
  ⟨"endocrine.pituitary.vp_feedback", "渗透和容量信息的整合", "下丘脑大细胞神经元整合渗透感受和容量相关传入；多种非渗透信号可共同改变VP释放。", 2, 4885, 4886, [353, 354], ["endocrine.pituitary.vp_regulation"], none⟩,
  ⟨"endocrine.pituitary.ot_uterus", "缩宫素与子宫功能", "子宫平滑肌对OT的反应依赖妊娠阶段、OT受体及组织状态，并与分娩相关反馈相联系。", 2, 4888, 4890, [354], ["endocrine.pituitary.ot_reflex"], none⟩,
  ⟨"endocrine.pituitary.ot_myoepithelial", "缩宫素与乳腺肌上皮", "OT促进乳腺腺泡周边肌上皮收缩使已经产生的乳汁向导管移动，区别于合成乳汁的功能。", 2, 4891, 4895, [354, 355], ["endocrine.pituitary.lactation"], none⟩,
  ⟨"endocrine.pineal.circadian", "松果体与光暗节律", "内在昼夜节律系统和环境光信息共同改变褪黑素分泌，使体内时间组织与环境周期协调。", 2, 4896, 4899, [355, 356], ["endocrine.pineal.melatonin"], none⟩,
  ⟨"endocrine.thyroid.colloid", "滤泡结构及胞外储存", "甲状腺滤泡上皮围绕胶质腔，分泌Tg并与腔内反应协作，使含TH前体储存在胞外胶质中。", 3, 4900, 4905, [356, 357], ["endocrine.thyroid.follicular_cell"], none⟩,
  ⟨"endocrine.thyroid.t3_t4", "T3、T4的结构差异", "甲状腺激素主要有T3和T4，结构为碘化酪氨酸衍生物，区别在于碘原子数量及位置。", 3, 4903, 4905, [356], ["endocrine.thyroid.iodine_bookkeeping"], none⟩,
  ⟨"endocrine.thyroid.tg", "甲状腺球蛋白的支架功能", "Tg是滤泡细胞合成的大分子蛋白，其酪氨酸残基用于碘化与偶联，并支持激素储存。", 3, 4905, 4914, [356, 357], ["endocrine.thyroid.synthesis"], none⟩,
  ⟨"endocrine.thyroid.iodide_trap", "NIS介导聚碘", "NIS依赖钠电化学梯度把碘离子从血侧带入滤泡上皮细胞；钠泵维持该梯度。", 3, 4923, 4928, [357], ["endocrine.thyroid.nis_stoichiometry"], none⟩,
  ⟨"endocrine.thyroid.apical_transport", "碘到达滤泡腔", "进入滤泡细胞的碘经顶端膜转运蛋白等进入胶质侧，供后续有机化使用。", 3, 4928, 4930, [357], ["endocrine.thyroid.synthesis"], none⟩,
  ⟨"endocrine.thyroid.tpo", "甲状腺过氧化物酶", "TPO参与碘氧化、酪氨酸残基有机化及碘化残基偶联，是TH合成关键酶。", 3, 4915, 4922, [357, 358], ["endocrine.thyroid.synthesis"], none⟩,
  ⟨"endocrine.thyroid.mit_dit", "碘化酪氨酸中间体", "Tg酪氨酸残基可分别形成一碘、二碘结构，为后续偶联提供中间体。", 3, 4919, 4922, [357, 358], ["endocrine.thyroid.coupling"], none⟩,
  ⟨"endocrine.thyroid.endocytosis", "胶质摄取与溶酶体水解", "滤泡细胞在TSH调节下内吞胶质，溶酶体加工Tg并释放激素；剩余MIT、DIT参与回收。", 3, 4932, 4933, [358], ["endocrine.thyroid.synthesis"], none⟩,
  ⟨"endocrine.thyroid.recycling", "碘化中间体回收", "未用于最终激素释放的MIT和DIT可在滤泡细胞内脱碘，回收碘及相关组分。", 3, 4920, 4922, [357, 358], ["endocrine.thyroid.synthesis"], none⟩,
  ⟨"endocrine.thyroid.transport_proteins", "甲状腺激素结合蛋白", "TH在血液中主要与TBG、转甲状腺素蛋白及白蛋白结合，游离和结合成分动态交换。", 3, 4934, 4936, [358], ["endocrine.thyroid.transport"], none⟩,
  ⟨"endocrine.thyroid.half_life", "教材T3和T4清除时间尺度", "教材给出T4半衰期约6–7天、T3约1–2天的参考，说明周转时间尺度有差异；不用于个体用药或浓度预测。", 3, 4937, 4938, [358], ["endocrine.thyroid.transport"], none⟩,
  ⟨"endocrine.thyroid.peripheral_t3", "外周脱碘对T3来源的作用", "循环T3很大一部分由外周T4去碘形成，其他部分由甲状腺分泌；具体比例会随机体条件改变。", 3, 4932, 4932, [358], ["endocrine.thyroid.deiodination"], none⟩,
  ⟨"endocrine.thyroid.inactive_metabolite", "rT3与T3转化方向", "T4不同位点的脱碘生成不同产物，其中rT3的经典核受体作用较低，不能视作T3等效。", 3, 4938, 4938, [358], ["endocrine.thyroid.deiodination"], none⟩,
  ⟨"endocrine.thyroid.tr_rxr", "TH核受体与反应元件", "THR可与核受体伙伴及反应元件形成调控复合物，改变转录及蛋白表达，实现基因组效应。", 3, 4941, 4946, [358, 359], ["endocrine.general.nuclear_path"], none⟩,
  ⟨"endocrine.thyroid.non_genomic", "TH非基因组调控", "TH除主要核受体机制外也可经其他细胞结构和信号途径调节功能，具体作用依组织和条件。", 3, 4947, 4947, [359], ["endocrine.thyroid.tr_rxr"], none⟩,
  ⟨"endocrine.thyroid.brain_development", "甲状腺激素支持脑发育", "正常TH信号对发育阶段神经元分化、突触与胶质相关成熟具有重要作用，效应具有阶段依赖性。", 3, 4948, 4949, [359], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.bone_growth", "甲状腺激素与骨发育", "TH与生长相关激素共同参与骨骼发育与成熟；生长和矿化是多个系统调控的结果。", 3, 4949, 4951, [359, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.thermogenesis", "TH支持代谢和产热", "TH参与维持正常组织能量周转及产热，不能将单一激素变化换算为个人热量、体重或饮食建议。", 3, 4951, 4953, [359, 360, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.carbohydrate", "TH与糖代谢双向过程", "TH可同时影响糖的产生、吸收及外周利用，血糖净变化不能只凭一个环节方向推出。", 3, 4954, 4954, [360, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.cholesterol", "TH与胆固醇周转", "TH可调节胆固醇合成和清除相关过程，血脂由生成、转运、摄取和清除共同决定。", 3, 4955, 4956, [360, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.protein_turnover", "TH与蛋白质代谢", "生理TH信号参与蛋白质合成和更新，过高或过低的信号可使周转失衡；不提供体重相关推算。", 3, 4957, 4960, [360, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.cardiac", "TH与循环系统", "正常TH信号影响心脏电活动、收缩及儿茶酚胺相关反应，整合效应受自主神经和循环条件制约。", 3, 4962, 4965, [360, 361], ["endocrine.thyroid.effects"], none⟩,
  ⟨"endocrine.thyroid.trh", "TRH对促甲状腺细胞调节", "下丘脑TRH经门脉到腺垂体，调节TSH的合成和释放，受上游神经网络及TH反馈影响。", 3, 4988, 4995, [361, 362], ["endocrine.thyroid.axis_feedback"], none⟩,
  ⟨"endocrine.thyroid.negative_feedback", "TH的两个反馈层级", "TH信号可限制腺垂体TSH输出及下丘脑TRH信号，共同构成HPT轴的反馈环路。", 3, 5003, 5005, [362], ["endocrine.thyroid.axis_feedback"], none⟩,
  ⟨"endocrine.thyroid.immune", "免疫信号与甲状腺", "甲状腺滤泡细胞能响应若干免疫相关信号，免疫机制可影响其功能；不能据此诊断具体疾病。", 3, 5010, 5011, [363], ["endocrine.thyroid.tsh_action"], none⟩,
  ⟨"endocrine.calcium.functional_role", "钙磷稳态的生理意义", "钙和磷既参与骨盐结构，也参与神经、肌肉、能量和细胞信号等多种功能，稳态由肠、肾、骨等器官协调。", 4, 5014, 5016, [363, 364], [], none⟩,
  ⟨"endocrine.calcium.parathyroid_cell", "PTH来源", "PTH主要来自甲状旁腺主细胞，随离子钙相关信号调节分泌。", 4, 5017, 5018, [364], ["endocrine.calcium.pth_feedback"], none⟩,
  ⟨"endocrine.calcium.ca_pool", "骨钙和体液钙库", "大部分体钙在骨和牙齿中；体液钙的不同结合形式承担不同功能，内分泌反馈关注可感知的离子钙信号。", 4, 5015, 5016, [364], ["endocrine.calcium.functional_role"], none⟩,
  ⟨"endocrine.calcium.pth_phosphate", "PTH的磷排泄效应", "PTH降低近端小管对磷的重吸收倾向，从而参与肾磷排泄调节。", 4, 5021, 5026, [364], ["endocrine.calcium.pth_targets"], none⟩,
  ⟨"endocrine.calcium.pth_renal", "PTH与肾钙转运", "PTH可促进肾远端部分的钙重吸收；最终排泄量仍受滤过与其他调节因素影响。", 4, 5020, 5026, [364], ["endocrine.calcium.pth_targets"], none⟩,
  ⟨"endocrine.calcium.rankl", "PTH与破骨细胞间接联系", "PTH通过作用于成骨谱系等细胞，改变RANKL等信号以调控破骨细胞生成和活性。", 4, 5027, 5038, [364, 365], ["endocrine.calcium.pth_bone_pattern"], none⟩,
  ⟨"endocrine.calcium.ionized_sensor", "甲状旁腺的钙感受反馈", "钙感受受体相关信号可把细胞外离子钙变化转为PTH分泌方向，低钙解除部分抑制。", 4, 5030, 5033, [364], ["endocrine.calcium.pth_feedback"], none⟩,
  ⟨"endocrine.calcium.phosphate_feedback", "磷与PTH的调节联系", "磷的改变可影响钙和其他调节信号，从而改变PTH输出，不能从单个磷读数直接推论病因。", 4, 5039, 5039, [365], ["endocrine.calcium.pth_feedback"], none⟩,
  ⟨"endocrine.calcium.vitd_forms", "维D代谢物的分辨", "维D3、25羟维D及1,25二羟维D属于同一主要代谢路线的不同状态，后者为经典活性钙三醇。", 4, 5040, 5044, [365, 366], ["endocrine.calcium.vitd_activation"], none⟩,
  ⟨"endocrine.calcium.vdr", "钙三醇核受体", "活性维D与VDR相关转录复合物作用，改变钙磷转运蛋白与多种细胞功能。", 4, 5043, 5045, [365, 366], ["endocrine.calcium.calcitriol_targets"], none⟩,
  ⟨"endocrine.calcium.intestinal_transport", "钙三醇与肠钙磷转运", "钙三醇调节肠上皮转运相关蛋白，增加钙和磷吸收能力，为骨矿化及体液稳态提供条件。", 4, 5045, 5047, [366], ["endocrine.calcium.calcitriol_targets"], none⟩,
  ⟨"endocrine.calcium.bone_mineral", "钙三醇与骨重塑", "钙三醇通过提供适宜钙磷供应并影响骨细胞信号参与矿化及重塑；净效应依内环境。", 4, 5048, 5049, [366], ["endocrine.calcium.calcitriol_targets"], none⟩,
  ⟨"endocrine.calcium.vitd_renal_feedback", "肾1α羟化调节", "肾活化酶系受PTH及钙三醇自身等因素调节；钙三醇形成增加可反馈限制后续活化。", 4, 5054, 5055, [367], ["endocrine.calcium.calcitriol_feedback"], none⟩,
  ⟨"endocrine.calcium.ct_action", "降钙素对骨的作用", "降钙素可直接调节破骨细胞相关活动，影响骨吸收，属于与PTH不同的钙稳态调节信号。", 4, 5058, 5059, [367], ["endocrine.calcium.calcitonin"], none⟩,
  ⟨"endocrine.adrenal.structure", "皮质与髓质的区别", "皮质由具有甾体激素合成酶谱的区域组成，髓质内嗜铬细胞产生神经内分泌儿茶酚胺信号。", 5, 5063, 5067, [368, 371, 372], ["endocrine.adrenal.zone"], none⟩,
  ⟨"endocrine.adrenal.cholesterol", "肾上腺皮质的共同原料", "皮质细胞利用胆固醇等来源，通过细胞特异的酶催化网络生成不同类型皮质激素。", 5, 5068, 5069, [368], ["endocrine.adrenal.steroid_synthesis"], none⟩,
  ⟨"endocrine.adrenal.cbg", "皮质醇结合蛋白", "循环中皮质醇大量与CBG及其他蛋白结合并动态交换，游离成分与受体作用及反馈相关。", 5, 5070, 5070, [368], ["endocrine.general.binding_partition"], none⟩,
  ⟨"endocrine.adrenal.mr_gr", "皮质激素的核受体机制", "GC和MC的经典效应通过相应核受体调节基因表达；不同组织的酶与受体环境塑造作用特异性。", 5, 5074, 5074, [369], ["endocrine.general.receptor_signal"], none⟩,
  ⟨"endocrine.adrenal.gc_glucose", "GC与肝糖异生", "GC支持肝糖异生相关酶及底物供给，并影响外周利用；实际血糖取决于胰岛激素等多过程。", 5, 5076, 5077, [369, 370], ["endocrine.adrenal.cortisol_effect"], none⟩,
  ⟨"endocrine.adrenal.gc_protein", "GC对蛋白质周转的调节", "糖皮质激素对不同组织蛋白质代谢作用有差别，其功能需结合组织及内环境理解。", 5, 5078, 5079, [370], ["endocrine.adrenal.cortisol_effect"], none⟩,
  ⟨"endocrine.adrenal.gc_permissive", "GC与血管反应性", "生理GC有助维持血管对儿茶酚胺等信号的反应性，与循环稳态相关。", 5, 5080, 5082, [370], ["endocrine.adrenal.cortisol_effect", "endocrine.general.permissive"], none⟩,
  ⟨"endocrine.adrenal.gc_inflammation", "糖皮质激素和炎症调节", "GC经基因表达及其他机制调节炎症和免疫相关细胞活动，作用不同于对病因的特异处理。", 5, 5079, 5082, [370], ["endocrine.adrenal.cortisol_effect"], none⟩,
  ⟨"endocrine.adrenal.gc_rhythm", "皮质醇昼夜节律", "正常皮质醇输出具有昼夜及脉冲动态，既受内在节律又受反馈和应激输入。", 5, 5084, 5087, [345, 370, 371], ["endocrine.adrenal.hpa_feedback"], none⟩,
  ⟨"endocrine.adrenal.gc_feedback", "HPA抑制反馈", "外周GC改变可作用于垂体和下丘脑反馈环节，实际输出仍受到节律与其他中枢输入影响。", 5, 5084, 5087, [370, 371], ["endocrine.adrenal.hpa_feedback"], none⟩,
  ⟨"endocrine.adrenal.gc_stress", "GC支持应激适应", "应激相关中枢输入通过CRH-ACTH-GC等轴协调能量分配、循环和免疫反应以维持功能。", 5, 5087, 5087, [371], ["endocrine.adrenal.stress_comparison"], none⟩,
  ⟨"endocrine.adrenal.aldosterone_renal", "盐皮质激素的肾靶效应", "ALD支持肾远端钠转运及钾分泌系统，调节电解质稳态；水分变化还依赖其他肾内外条件。", 5, 5088, 5094, [371], ["endocrine.adrenal.aldosterone_action"], none⟩,
  ⟨"endocrine.adrenal.raas", "肾素-血管紧张素与ALD", "RAAS相关AngII作用于球状带细胞受体和合成酶调节路径，促进醛固酮输出。", 5, 5095, 5098, [371], ["endocrine.adrenal.aldosterone_control"], none⟩,
  ⟨"endocrine.adrenal.extracellular_k", "细胞外钾与ALD反馈", "细胞外钾信号可直接改变球状带分泌，使钾排泄相关调节与内环境反馈联系。", 5, 5099, 5099, [371], ["endocrine.adrenal.aldosterone_control"], none⟩,
  ⟨"endocrine.adrenal.androgens", "肾上腺弱雄激素", "皮质弱雄激素及其前体可在外周组织转化，参与生理发育及性激素网络；并非唯一来源。", 5, 5100, 5101, [371], ["endocrine.adrenal.zone"], none⟩,
  ⟨"endocrine.adrenal.medullary_cells", "肾上腺髓质的嗜铬细胞", "髓质细胞类似特化节后神经内分泌细胞，接受交感节前胆碱能输入并向循环释放儿茶酚胺。", 5, 5102, 5110, [371, 372], ["endocrine.adrenal.medulla_activation"], none⟩,
  ⟨"endocrine.adrenal.pnmt", "皮质与髓质的功能联系", "皮质相关GC信号可支持髓质儿茶酚胺合成酶的表达和活性，包括NE到E的甲基化环节。", 5, 5111, 5111, [372], ["endocrine.adrenal.medulla_activation"], none⟩,
  ⟨"endocrine.adrenal.catecholamine_effect", "儿茶酚胺参与应急调节", "髓质儿茶酚胺可经不同肾上腺素能受体调节循环、代谢等功能；作用依细胞受体和组织状态。", 5, 5104, 5109, [372], ["endocrine.adrenal.stress_comparison"], none⟩,
  ⟨"endocrine.adrenal.adm", "肾上腺髓质素", "ADM是多组织可产生的肽信号，参与血管及内环境调节，与传统髓质儿茶酚胺的化学性质不同。", 5, 5114, 5115, [373], [], none⟩,
  ⟨"endocrine.islet.architecture", "胰岛与外分泌胰腺区别", "胰岛为富血管的胰内分泌细胞群，经循环和局部旁分泌传递信号，区别于腺泡消化液分泌。", 6, 5117, 5120, [373], ["endocrine.islet.cell_type"], none⟩,
  ⟨"endocrine.islet.paracrine", "胰岛细胞间的旁分泌", "胰岛不同细胞的分泌物可在局部影响相邻细胞，例如SST对多种胰岛激素输出有抑制作用。", 6, 5150, 5150, [375, 377, 378], ["endocrine.islet.insulin_regulation", "endocrine.islet.glucagon_regulation"], none⟩,
  ⟨"endocrine.islet.insulin_structure", "成熟胰岛素的肽链", "人胰岛素成熟分子由A、B两条肽链组成，以二硫键维持特定结构；前体需经加工形成。", 6, 5123, 5123, [373], ["endocrine.islet.insulin_processing"], none⟩,
  ⟨"endocrine.islet.c_peptide", "C肽与分泌来源", "C肽在胰岛素原切割时一同形成，但两者清除和分布不同，循环浓度不由等摩尔加工直接确定。", 6, 5123, 5123, [373], ["endocrine.islet.c_peptide_count"], none⟩,
  ⟨"endocrine.islet.insulin_receptor", "胰岛素受体的结构和激酶", "胰岛素受体为相连的亚基复合体，胞内部分具有酪氨酸激酶相关功能，并招募下游信号。", 6, 5124, 5128, [373, 374], ["endocrine.islet.insulin_signaling"], none⟩,
  ⟨"endocrine.islet.irs", "胰岛素受体底物", "受体被激活后可促进IRS等信号蛋白磷酸化并分流到不同下游支路，体现受体后信号调控。", 6, 5125, 5128, [373, 374], ["endocrine.islet.insulin_signaling"], none⟩,
  ⟨"endocrine.islet.glut4", "GLUT4的膜转位", "在肌肉与脂肪细胞等典型靶细胞，胰岛素相关信号增加可促GLUT4转位到膜，增加转运能力。", 6, 5128, 5128, [374, 375], ["endocrine.islet.insulin_signaling"], none⟩,
  ⟨"endocrine.islet.action_timing", "胰岛素作用的时间层次", "胰岛素效应可经转运蛋白、代谢酶活性及较慢的基因表达调节等不同时间层次实现。", 6, 5131, 5133, [374], ["endocrine.islet.insulin_action"], none⟩,
  ⟨"endocrine.islet.glycogen", "胰岛素与糖原储存", "胰岛素促进肝和肌肉糖原合成相关信号并抑制糖原分解倾向，组织利用和血糖仍受其他因素影响。", 6, 5134, 5135, [374, 375, 378], ["endocrine.islet.insulin_action"], none⟩,
  ⟨"endocrine.islet.gng", "胰岛素抑制糖异生", "胰岛素可限制肝糖异生相关过程，减少肝向循环输出葡萄糖的倾向。", 6, 5136, 5136, [375], ["endocrine.islet.insulin_action"], none⟩,
  ⟨"endocrine.islet.lipid_metabolism", "胰岛素与脂质周转", "胰岛素参与脂质储存及动员相关通路的调控，与组织代谢状态和其他激素信号相联系。", 6, 5136, 5136, [375], ["endocrine.islet.insulin_action"], none⟩,
  ⟨"endocrine.islet.protein_metabolism", "胰岛素与蛋白质周转", "胰岛素支持氨基酸摄取与蛋白合成相关机制，实际组织变化由营养及其他生理信号共同决定。", 6, 5136, 5136, [375], ["endocrine.islet.insulin_action"], none⟩,
  ⟨"endocrine.islet.resistance", "胰岛素反应性的概念", "靶细胞对同一信号的反应可因受体、受体后转导及组织状态等改变而降低；不以模型推断个人疾病。", 6, 5128, 5128, [374], ["endocrine.islet.insulin_signaling"], none⟩,
  ⟨"endocrine.islet.gk_sensor", "葡糖激酶和β细胞代谢", "β细胞代谢将葡萄糖相关输入转换为ATP/ADP等细胞内信号，是教材经典分泌触发链的起点。", 6, 5158, 5165, [376], ["endocrine.islet.beta_glucose_path"], none⟩,
  ⟨"endocrine.islet.katp", "KATP关闭引起的电变化", "在教材模型中代谢信号提高使KATP通道关闭、钾外流减少，从而提高膜去极化倾向。", 6, 5159, 5165, [376], ["endocrine.islet.beta_glucose_path"], none⟩,
  ⟨"endocrine.islet.calcium_exocytosis", "β细胞钙触发胞吐", "去极化打开相应电压门控钙通道，局部钙信号耦联分泌颗粒融合和胰岛素释放。", 6, 5161, 5165, [376], ["endocrine.islet.beta_glucose_path"], none⟩,
  ⟨"endocrine.islet.amino_acid_signal", "营养信号和双激素反应", "部分氨基酸可同时影响胰岛素和胰高血糖素输出，体现多变量调节而非仅由葡萄糖单一路径决定。", 6, 5166, 5166, [375, 377, 378], ["endocrine.islet.insulin_regulation", "endocrine.islet.glucagon_regulation"], none⟩,
  ⟨"endocrine.islet.incretin", "肠促胰素的典型效应", "餐后肠道信号如GIP和GLP-1可在适宜葡萄糖背景下增强β细胞分泌，参与肠岛联系。", 6, 5166, 5166, [377], ["endocrine.islet.insulin_regulation"], none⟩,
  ⟨"endocrine.islet.autonomic", "胰岛的神经调节", "胰岛受自主神经信号调节，效应取决于细胞和受体亚型；教材列举β细胞α相关抑制和胆碱能促进。", 6, 5153, 5155, [375, 378], ["endocrine.islet.insulin_regulation"], none⟩,
  ⟨"endocrine.islet.glucagon_structure", "胰高血糖素与受体", "胰高血糖素为α细胞产生的多肽，其经典肝脏靶信号通过G蛋白耦联受体。", 6, 5167, 5170, [377], ["endocrine.islet.glucagon_action"], none⟩,
  ⟨"endocrine.islet.glucagon_liver", "肝是胰高血糖素主要靶器官", "胰高血糖素协调肝葡萄糖生成及释放相关反应，有利于供糖稳态；不是对所有组织相同的直接作用。", 6, 5169, 5170, [377, 378], ["endocrine.islet.glucagon_action"], none⟩,
  ⟨"endocrine.islet.glucagon_paracrine", "局部胰岛素与α细胞", "局部胰岛素或SST可对胰高血糖素输出具有抑制作用；通过改变血糖形成的间接效应可不同。", 6, 5173, 5173, [375, 378], ["endocrine.islet.glucagon_regulation"], none⟩,
  ⟨"endocrine.islet.regulatory_balance", "血糖稳态的动态平衡", "血糖稳态由消化吸收、内源产生、组织摄取与多激素反馈等共同形成，不能从单一激素效应推出实际浓度。", 6, 5175, 5186, [378], ["endocrine.islet.glucose_hormone"], none⟩,
  ⟨"endocrine.tissue.prostaglandins", "前列腺素信号的组织来源", "前列腺素可由许多组织生成，多参与近距离调节，不是前列腺特异或经典单腺体输出。", 7, 5191, 5193, [378], ["endocrine.tissue.eicosanoid_path"], none⟩,
  ⟨"endocrine.tissue.pg_diversity", "PG的受体与多样效应", "同一PG可经不同受体引起不同效应；血管、消化及其他组织的作用应按明确受体和背景区分。", 7, 5195, 5196, [379, 380], ["endocrine.tissue.eicosanoid_path"], none⟩,
  ⟨"endocrine.tissue.leptin_network", "瘦素与中枢信息整合", "瘦素是脂肪组织与脑等网络间的信号，受体及JAK-STAT等路径参与能量稳态信息整合；不提供减重方案。", 7, 5198, 5201, [380], ["endocrine.tissue.adipokines"], none⟩,
  ⟨"endocrine.tissue.adiponectin_receptor", "脂联素的代谢信号", "脂联素可通过AdipoR及AMPK等相关机制影响组织代谢和细胞信号；不能直接转化为个人干预。", 7, 5202, 5204, [380], ["endocrine.tissue.adipokines"], none⟩,
  ⟨"endocrine.tissue.myokines", "骨骼肌分泌因子", "骨骼肌可产生多种局部及跨组织信号，参与肌肉功能、生长与其他组织交流。", 7, 5205, 5206, [381], ["endocrine.tissue.musculoskeletal"], none⟩,
  ⟨"endocrine.tissue.bone_signals", "骨作为分泌组织", "骨细胞及基质相关分子参与骨重塑及磷稳态，部分骨源信号跨器官机制的证据仍具有条件性。", 7, 5207, 5208, [381], ["endocrine.tissue.musculoskeletal"], none⟩,
  ⟨"endocrine.tissue.anp", "心房利尿钠肽的反馈作用", "心肌对容量相关扩张信号响应并释放利尿钠肽，参与肾排钠与体液稳态，形成反馈调节。", 7, 5211, 5212, [381], ["endocrine.tissue.organ_origin"], none⟩,
  ⟨"endocrine.tissue.endothelium", "血管内皮的信号", "内皮产生多类局部信号调节血管张力和血流，包括NO及肽类相关信号。", 7, 5212, 5212, [381], ["endocrine.general.communication"], none⟩,
  ⟨"endocrine.tissue.liver_igf", "肝作为内分泌器官", "肝不仅执行代谢功能，也生成IGF等信号，与内分泌生长及代谢网络互相联系。", 7, 5213, 5213, [382], ["endocrine.tissue.organ_origin"], none⟩,
  ⟨"endocrine.tissue.renal_endocrine", "肾的多种内分泌功能", "肾通过EPO、肾素及维D活化等机制联系红细胞生成、循环稳态和矿物质代谢。", 7, 5213, 5213, [382], ["endocrine.tissue.organ_origin"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 90000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 90000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6,7] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 90000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 7 ∧ 4678 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 5225) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (337 ≤ p ∧ p ≤ 382))) = true := by
  decide

set_option maxRecDepth 90000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 205 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 66 := by decide

end EndocrineCatalog
