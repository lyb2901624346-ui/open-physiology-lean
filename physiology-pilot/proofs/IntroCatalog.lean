import Std

namespace IntroCatalog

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
  ⟨"physiology.scope", "生理学的研究范围", "研究生物体如何工作；人体生理学关注生命活动的机制、功能规律及各层级的协调。", 1, 5, 11, [1, 2], [], none⟩,
  ⟨"physiology.medicine", "生理学与临床医学", "正常功能规律和参考状态有助于理解病理变化，生理研究和临床观察可以互相提供问题与证据。", 1, 9, 11, [1, 2], ["physiology.scope"], none⟩,
  ⟨"physiology.organ_exchange", "器官系统的物质交换与协同", "消化道提供物质交换途径，肺交换气体，循环运输物质，肾调节排出和再吸收。组织细胞通过膜与周围液体交换；多系统的协调支撑整体功能。", 1, 12, 16, [2], ["physiology.levels"], none⟩,
  ⟨"intro.research.study_level", "研究对象的三个层级", "按明确研究焦点归类：分子和细胞属于细胞-分子层面，器官和系统属于器官-系统层面，完整机体及整体协调属于整体层面。", 1, 12, 22, [2, 3], ["physiology.levels"], some "intro.research.study_level"⟩,
  ⟨"physiology.levels", "生理学的研究层级", "理解一个功能需要联系细胞与分子、器官与系统及整体三个观察尺度。", 1, 12, 22, [2, 3], ["physiology.scope"], none⟩,
  ⟨"experiment.human", "人体生理研究", "人体功能研究可利用观察、测量与现代检查技术；动物实验得到的结果需要人体证据支持其外推。", 2, 23, 30, [3, 4], [], none⟩,
  ⟨"experiment.ethics_3r", "动物实验伦理 3R", "设计动物实验时关注替代、减少使用和优化过程以降低不必要的伤害，并考虑种属、年龄、生理状态等对研究结果的影响。", 2, 24, 24, [3, 4], ["experiment.design"], none⟩,
  ⟨"experiment.design", "急性与慢性实验", "急性实验常在短期内操纵条件；慢性实验能追踪相对自然状态下的动物功能。离体结果推广到完整个体时应核对实验条件。", 2, 25, 28, [4], [], none⟩,
  ⟨"intro.research.experiment_type", "急性/慢性实验分类", "在教材典型分类中，短期操控完整活体可归急性在体，短期研究分离的组织或细胞可归急性离体；清醒完整动物的较长期反复观察属于典型慢性实验。", 2, 25, 28, [4], ["experiment.design"], some "intro.research.experiment_type"⟩,
  ⟨"experiment.reasoning", "生理学实验推理", "以问题提出假设，通过控制条件和记录结果获取证据，再据此评价假设与因果解释。", 2, 31, 34, [4, 5], ["experiment.design"], none⟩,
  ⟨"life.metabolism", "新陈代谢", "机体与环境交换物质和能量，持续进行合成、分解和能量转换。", 3, 37, 38, [5, 6], [], none⟩,
  ⟨"life.excitability", "兴奋性", "细胞遇到刺激时出现功能反应的能力，可兴奋细胞可通过动作电位表现兴奋。", 3, 39, 41, [6], [], none⟩,
  ⟨"life.excitation_inhibition", "兴奋、抑制及反应形式", "反应可表现为原有活动增强或减弱。神经细胞可产生电活动，肌肉可改变收缩，腺体可改变分泌；现代生理学常用动作电位描述可兴奋细胞的兴奋过程。", 3, 39, 41, [6], ["life.excitability"], none⟩,
  ⟨"intro.life.stimulus_class", "阈下、阈值及阈上刺激", "固定作用时间、变化率及测量尺度后，刺激强度小于、等于或大于阈值分别归相应三类；最大反应的最小刺激是另一个指标（最适刺激）。", 3, 42, 42, [6], ["life.threshold"], some "intro.life.stimulus_class"⟩,
  ⟨"intro.life.stimulus_conditions", "引发反应的三项刺激条件", "在教材的简化模型中，足够强度、足够作用时间及适当强度-时间变化率共同构成应考虑的必要条件。条件均已知仍应结合组织状态解释反应。", 3, 42, 42, [6], ["life.threshold"], some "intro.life.stimulus_conditions"⟩,
  ⟨"life.threshold", "阈强度测量条件", "比较刺激阈值前需要控制作用时间和强度变化率，并采用同一测量尺度；阈值对应能够引起反应的最低刺激强度。", 3, 42, 42, [6], ["life.excitability"], none⟩,
  ⟨"excitability.compare_thresholds", "阈强度与相对兴奋性", "在相同测量协议下，以正的阈强度比较相对兴奋性，较低阈值对应较高的兴奋性。", 3, 42, 44, [6], ["life.threshold"], some "excitability.compare_thresholds"⟩,
  ⟨"life.adaptation", "适应性", "环境发生变化时，机体可以调整功能活动或行为，适应结果受变化程度及持续时间影响。", 3, 45, 47, [6], [], none⟩,
  ⟨"life.adaptation_types", "生理性与行为性适应", "生理性适应来自机体内的功能改变，行为性适应来自行为改变；两种形式都可帮助应对环境变化。", 3, 45, 47, [6], ["life.adaptation"], none⟩,
  ⟨"life.reproduction", "生殖", "产生新个体并延续遗传信息是生殖的生物学意义。", 3, 48, 51, [6, 7], [], none⟩,
  ⟨"life.reproduction_modes", "有性生殖与无性生殖", "有性生殖涉及生殖细胞结合形成受精卵，无性生殖无需该结合过程；二者都是产生后代的方式。", 3, 48, 51, [6, 7], ["life.reproduction"], none⟩,
  ⟨"life.aging", "衰老", "随年龄增长，机体可出现结构改变、功能下降和适应能力减弱。", 3, 52, 53, [7], [], none⟩,
  ⟨"fluid.internal_environment", "内环境", "与组织细胞直接接触的生存环境是细胞外液。与外界相通的腔道内液体不归入这一生理学概念。", 4, 54, 56, [7], [], none⟩,
  ⟨"intro.fluid.compartment", "内环境与外界相通腔道", "按教材绪论的生理学分类，细胞质内液体是细胞内液；血浆、组织液、淋巴液、脑脊液是细胞外液。胃肠腔、汗腺管腔和排尿通路内的液体归为与外环境连通的液体。", 4, 54, 56, [7], ["fluid.internal_environment"], some "intro.fluid.compartment"⟩,
  ⟨"fluid.model_partition", "体液分区比例模型", "教材给出细胞内外液约为总量的三分之二和三分之一。此处用精确的2∶1数学近似演示分区，个体真实体液分布可不同。", 4, 56, 56, [7], ["fluid.internal_environment"], some "fluid.model_partition"⟩,
  ⟨"intro.fluid.mass_partition", "体重、总体液及分区的近似比例", "将总体液约占体重60%、其中细胞内液约占2/3的教材系数合并，可构成总体液、细胞内液及细胞外液质量估计分别为体质量3/5、2/5和1/5的教材算术模型。实际个体比例可不同。", 4, 56, 56, [7], ["fluid.model_partition"], some "intro.fluid.mass_partition"⟩,
  ⟨"homeostasis.definition", "稳态", "在扰动持续存在时，多个调节过程将内环境相关指标维持在适宜范围内，允许一定幅度的动态变化。", 4, 57, 60, [7, 8], ["fluid.internal_environment"], none⟩,
  ⟨"intro.homeostasis.range", "有界波动与稳态的教学模型", "内环境的稳态允许变量在一定范围内随时间波动。教学规则检查给定样本是否都位于指定区间，保留缺失值；样本范围本身不能证实整体生理稳态。", 4, 57, 60, [7, 8], ["homeostasis.definition"], some "intro.homeostasis.range"⟩,
  ⟨"homeostasis.rhythm", "生物节律", "生物功能可按时间周期发生变化；周期性变化是理解生理指标随时间波动的一部分。", 4, 61, 66, [8], [], none⟩,
  ⟨"homeostasis.rhythm_examples", "生物节律的典型周期与调节因素", "教材将节律区分为日、月、年等周期，举例说明体温随日周期波动；内在节律与光照等外部信息共同影响生理时间组织。", 4, 61, 66, [8], ["homeostasis.rhythm"], none⟩,
  ⟨"intro.regulation.modes", "神经、体液与自身调节的组合", "三种调节机制可以单独存在也可协同。只有明确证据支持时才将相应机制记录为已识别，未判断的机制保留为未知。", 5, 67, 80, [8, 9, 10], ["regulation.neural", "regulation.humoral", "regulation.autoregulation"], some "intro.regulation.modes"⟩,
  ⟨"regulation.neural", "神经调节", "中枢神经系统通过感受刺激、处理信息和传出指令来调节功能，反射是其中的基本过程。", 5, 69, 72, [9], [], none⟩,
  ⟨"reflex.check_structure", "反射弧结构", "典型反射弧包括感受器、传入通路、中枢、传出通路和效应器；五项结构均完整只是反射成立的必要条件之一。", 5, 70, 72, [9], ["regulation.neural"], some "reflex.check_structure"⟩,
  ⟨"regulation.humoral", "体液调节", "化学物质可经血液或局部体液作用于靶细胞，通常较神经调节慢、作用较持久；神经分泌和神经-体液调节可将神经信号与激素作用连接。", 5, 73, 78, [9], [], none⟩,
  ⟨"intro.regulation.humoral_route", "体液调节信号路径分类", "血液运输至靶点是远距分泌路径，局部扩散至邻近或自身细胞分别为旁分泌、自分泌；神经细胞由末梢释放激素入血为神经分泌。此教学分类优先给出更具体的神经分泌标签。", 5, 74, 78, [9], ["regulation.humoral"], some "intro.regulation.humoral_route"⟩,
  ⟨"regulation.neurohumoral", "神经-体液调节", "反射的传出环节可由激素释放和激素作用承担。教材用吮吸引发缩宫素释放并使肌上皮细胞收缩来说明两种调节方式的衔接。", 5, 78, 78, [9], ["regulation.neural", "regulation.humoral"], none⟩,
  ⟨"regulation.autoregulation", "自身调节", "部分器官或组织依靠局部固有机制适应环境变化，可在特定条件下不依赖神经及体液调节。", 5, 79, 80, [9, 10], [], none⟩,
  ⟨"feedback.closed_loop", "反馈闭环", "闭环由比较器、控制部分、受控部分和检测装置组成。检测装置将输出信息回送比较器，控制部分依据与设定点的偏差调节受控部分。", 6, 83, 85, [10], [], none⟩,
  ⟨"feedback.components", "反馈闭环的信号关系", "设定值和检测到的输出在比较环节形成偏差信息，控制部分据此影响受控部分，输出经检测环节回送控制回路。", 6, 83, 85, [10], ["feedback.closed_loop"], none⟩,
  ⟨"intro.feedback.control_mode", "反馈与前馈的机制判断", "输出被回送并参与控制属于反馈特点，检测输入或扰动并在输出偏移前发动应对属于前馈特点。两种机制能够共同参与同一调节活动，未知的因果信息需保留。", 6, 83, 93, [10, 11], ["feedback.closed_loop", "feedback.feedforward"], some "intro.feedback.control_mode"⟩,
  ⟨"intro.feedback.correction_step", "单步反馈校正的误差变化", "教学用离散加法模型：实际值与设定值之差是误差，给定校正量后可计算新误差。在方向相反且校正量不超出误差时，误差幅度不增加；幅度过大可越过设定值。", 6, 86, 87, [10, 11], ["feedback.classify_direction"], some "intro.feedback.correction_step"⟩,
  ⟨"feedback.classify_direction", "正反馈与负反馈", "在已确认的闭环中，若反馈造成的效应抵消原先的变化，可归为负反馈；若增强同方向变化，可归为正反馈。仅凭方向无法推断闭环整体的长期稳定性。", 6, 86, 89, [10, 11], ["feedback.closed_loop"], some "feedback.classify_direction"⟩,
  ⟨"feedback.examples", "正反馈与负反馈的生理例子", "体温等变量常受负反馈稳定。排尿或局部凝血过程可包含放大原有变化的正反馈；作用的终止机制与整体结果需要同时考虑。", 6, 86, 89, [10, 11], ["feedback.classify_direction"], none⟩,
  ⟨"feedback.feedforward", "前馈调节", "在扰动影响最终输出前，根据输入或扰动信息提前采取调节动作；预测和实际情况可能出现偏差。", 6, 90, 93, [11], [], none⟩,
  ⟨"physiology.history", "生理学发展与研究方法演进", "血液循环的实验研究推动生理学成为独立学科，后续实验技术、分子研究及计算方法扩大了可解释的层级；现代生理学强调跨尺度整合。", 7, 94, 100, [12], ["experiment.reasoning"], none⟩,
  ⟨"intro.research.levels_evidence", "跨层级研究证据检查", "若研究意图是跨三个层级建立整体解释，可记录细胞分子、器官系统、完整机体层面的证据是否存在。此模型检查证据类型覆盖情况，不能仅凭覆盖判断研究结论成立。", 7, 97, 100, [12], ["physiology.integration", "intro.research.study_level"], some "intro.research.levels_evidence"⟩,
  ⟨"physiology.integration", "生理学的整合研究", "机制研究可从分子和细胞着手，但解释完整机体的功能仍需整合各层级证据。", 7, 97, 100, [12], ["physiology.levels"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 10000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 10000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6,7] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 10000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 7 ∧ 1 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 106) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (1 ≤ p ∧ p ≤ 12))) = true := by
  decide

set_option maxRecDepth 10000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 47 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 16 := by decide

end IntroCatalog
