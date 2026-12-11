import Std

namespace LifespanCatalog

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
  ⟨"lifespan.growth.definition", "生长与发育", "生长强调形态和数量的增加，发育强调结构与功能逐步成熟；二者相互联系。", 1, 5411, 5413, [400], [], some "lifespan.growth.definition"⟩,
  ⟨"lifespan.growth.trajectory", "体格生长的两次加速", "婴幼儿期及青春期典型生长速度较快，中间相对平缓，融合后纵向增长停止。", 1, 5415, 5418, [400], ["lifespan.growth.definition"], some "lifespan.growth.trajectory"⟩,
  ⟨"lifespan.growth.epiphyseal_state", "生长板与长骨纵向生长", "生长板开放支持长骨延伸，融合后普通生长板延伸不再进行。", 1, 5417, 5418, [400, 402], ["lifespan.growth.trajectory"], some "lifespan.growth.epiphyseal_state"⟩,
  ⟨"lifespan.growth.system_pattern", "各系统相对生长曲线", "神经系统较早增长，淋巴系统相对成熟参照先高后回落，生殖系统较迟增长。", 1, 5419, 5419, [400, 401], ["lifespan.growth.trajectory"], some "lifespan.growth.system_pattern"⟩,
  ⟨"lifespan.growth.catchup", "追赶生长", "既往限制因素解除后可发生阶段性生长加速，恢复程度仍因人而异。", 1, 5421, 5421, [401], ["lifespan.growth.trajectory"], some "lifespan.growth.catchup"⟩,
  ⟨"lifespan.growth.motor_kind", "运动发育的类别", "整体姿势和移动属于粗大运动，手部小范围协调操作属于精细运动。", 1, 5425, 5425, [401], ["lifespan.growth.definition"], some "lifespan.growth.motor_kind"⟩,
  ⟨"lifespan.growth.motor_sequence", "运动发育典型方向", "运动发育常呈从头到尾、从近端到远端、从粗大到精细的趋势，反向动作也可能较晚掌握。", 1, 5425, 5425, [401], ["lifespan.growth.motor_kind"], some "lifespan.growth.motor_sequence"⟩,
  ⟨"lifespan.growth.language_stage", "语言发育阶段", "准备期包括早期发声；出现有意义词语后，表达及词汇进一步拓展。", 1, 5427, 5427, [401], ["lifespan.growth.definition"], some "lifespan.growth.language_stage"⟩,
  ⟨"lifespan.growth.endocrine_phase", "不同阶段的生长调节", "胎儿期胎盘相关因素与局部IGF重要，出生后GH–IGF轴渐居主要地位，青春期性激素参与协调。", 1, 5432, 5434, [402], ["lifespan.growth.trajectory"], some "lifespan.growth.endocrine_phase"⟩,
  ⟨"lifespan.growth.hormone_role", "主要生长相关激素", "GH及IGF参与组织生长，TH支持神经和体格发育，性激素参与青春期成熟，胰岛素支持合成，持续过量GC可抑制生长。", 1, 5432, 5438, [402, 403], ["lifespan.growth.endocrine_phase"], some "lifespan.growth.hormone_role"⟩,
  ⟨"lifespan.growth.th_gh_cooperation", "TH对GH–IGF轴的支持", "TH支持垂体GH合成、GH促生长作用、IGF反应性，也参与早期脑发育。", 1, 5433, 5433, [402], ["lifespan.growth.hormone_role"], some "lifespan.growth.th_gh_cooperation"⟩,
  ⟨"lifespan.growth.sex_steroid_effect", "性激素与生长板成熟", "性激素参与青春期生长加速；雌激素信号参与两性骺板成熟，芳香化酶可将雄激素转化为雌激素。", 1, 5434, 5434, [402], ["lifespan.growth.epiphyseal_state", "lifespan.growth.hormone_role"], some "lifespan.growth.sex_steroid_effect"⟩,
  ⟨"lifespan.growth.gc_target", "持续过量GC抑制生长的三层次", "过量GC可减少GH分泌、肝IGF-1生成并降低生长板反应性。", 1, 5438, 5438, [403], ["lifespan.growth.hormone_role"], some "lifespan.growth.gc_target"⟩,
  ⟨"lifespan.growth.factor_type", "发育影响因素分类", "生长发育是遗传、内分泌、营养及环境、心理社会等因素共同作用的结果。", 1, 5429, 5429, [401, 403, 404], ["lifespan.growth.definition"], some "lifespan.growth.factor_type"⟩,
  ⟨"lifespan.aging.level", "细胞、器官和整体衰老", "衰老可从细胞、器官系统及整体层次理解；不同层次有关联但不等同。", 2, 5454, 5461, [404, 405, 406], [], some "lifespan.aging.level"⟩,
  ⟨"lifespan.aging.hallmark", "十二项衰老特征", "十二项相互联系的特征是衰老研究的机制分类框架。", 2, 5456, 5457, [405], ["lifespan.aging.level"], some "lifespan.aging.hallmark"⟩,
  ⟨"lifespan.aging.hallmark_evidence", "衰老特征证据层次", "区分自然增龄关联、实验诱导和改变特征后的结果；关联本身不能证明因果。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], some "lifespan.aging.hallmark_evidence"⟩,
  ⟨"lifespan.aging.senescence_feature", "细胞衰老的代表性表型", "细胞衰老可伴持续增殖停滞、形态和分泌改变，单项辅助标志不能确证。", 2, 5459, 5459, [405, 406], ["lifespan.aging.level"], some "lifespan.aging.senescence_feature"⟩,
  ⟨"lifespan.aging.sasp", "衰老相关分泌表型", "SASP具有多类分泌因子，在不同情境可能参与清除修复或慢性炎症。", 2, 5459, 5459, [405, 406], ["lifespan.aging.senescence_feature"], some "lifespan.aging.sasp"⟩,
  ⟨"lifespan.aging.reserve", "功能储备与日常功能", "日常条件下功能尚可不代表应对额外负荷的储备仍然正常。", 2, 5461, 5461, [406, 407], ["lifespan.aging.level"], some "lifespan.aging.reserve"⟩,
  ⟨"lifespan.aging.skin_substrate", "皮肤和毛发结构变化", "皮肤胶原和弹性纤维影响力学支撑，毛囊色素细胞影响毛发颜色。", 2, 5464, 5466, [406], ["lifespan.aging.level"], some "lifespan.aging.skin_substrate"⟩,
  ⟨"lifespan.aging.sensory_structure", "视觉和听觉增龄变化的结构", "晶状体弹性关系到眼调节，听骨链关系到传声，耳蜗毛细胞参与感受。", 2, 5468, 5468, [406, 407], ["lifespan.aging.level"], some "lifespan.aging.sensory_structure"⟩,
  ⟨"lifespan.aging.reproductive_pattern", "生殖功能增龄趋势", "卵巢功能在绝经过渡中改变，男性生殖功能也可渐进变化且存在个体差异。", 2, 5470, 5470, [407], ["lifespan.aging.level"], some "lifespan.aging.reproductive_pattern"⟩,
  ⟨"lifespan.aging.organ_trend", "器官系统代表性增龄变化", "各系统的结构、功能或储备可随增龄变化，但变化并非统一疾病结局。", 2, 5464, 5476, [406, 407], ["lifespan.aging.reserve"], some "lifespan.aging.organ_trend"⟩,
  ⟨"lifespan.aging.telomere", "端粒与复制性衰老", "端粒重复序列参与染色体末端保护；端粒酶参与长度维持；复制性衰老与有限增殖能力有关。", 2, 5480, 5480, [408], ["lifespan.aging.hallmark"], some "lifespan.aging.telomere"⟩,
  ⟨"lifespan.aging.oxidative", "氧化应激与细胞损伤", "过量氧化负荷可损伤大分子，部分应激性衰老不依赖端粒缩短。", 2, 5482, 5482, [408], ["lifespan.aging.hallmark"], some "lifespan.aging.oxidative"⟩,
  ⟨"lifespan.aging.mechanism_evidence", "两类细胞衰老机制", "复制性衰老与端粒变化相关，应激性衰老可不依赖端粒缩短；整体衰老尚无单一完整解释。", 2, 5478, 5482, [407, 408], ["lifespan.aging.telomere", "lifespan.aging.oxidative"], some "lifespan.aging.mechanism_evidence"⟩,
  ⟨"lifespan.aging.research", "衰老研究的证据边界", "细胞、动物和人体研究需要分别解读，模型结果不能自动证明人体干预有效。", 2, 5483, 5488, [408, 409], ["lifespan.aging.hallmark_evidence"], some "lifespan.aging.research"⟩,
  ⟨"lifespan.growth.percentile_span", "理想连续百分位尺度的跨度", "理想连续尺度上P3至P97相差94个百分点，实际样本比例与此并不等同。", 1, 5420, 5420, [400], ["lifespan.growth.definition"], some "lifespan.growth.percentile_span"⟩,
  ⟨"lifespan.aging.telomere.repeat_count", "理想TTAGGG完整重复片段长度", "每个完整TTAGGG双链对应六个碱基对，理想重复片段长度为重复单元数的六倍。", 2, 5480, 5480, [408], ["lifespan.aging.telomere"], some "lifespan.aging.telomere.repeat_count"⟩,
  ⟨"lifespan.growth.maturation", "成熟与生命历程", "形态和功能逐步发展至相对成熟，但不同系统并不同步。", 1, 5411, 5413, [400], ["lifespan.growth.definition"], none⟩,
  ⟨"lifespan.growth.growth_velocity", "生长速率的阶段性", "生长连续但速率不恒定，不能将一个阶段的速率外推到以后。", 1, 5416, 5418, [400], ["lifespan.growth.trajectory"], none⟩,
  ⟨"lifespan.growth.infancy_spurt", "早期生长高峰", "出生后早期是典型的相对快速增长阶段。", 1, 5416, 5416, [400], ["lifespan.growth.trajectory"], none⟩,
  ⟨"lifespan.growth.puberty_spurt", "青春期生长高峰", "青春期内分泌协调使体格再次加速增长而后趋缓。", 1, 5417, 5418, [400, 402], ["lifespan.growth.trajectory", "lifespan.growth.sex_steroid_effect"], none⟩,
  ⟨"lifespan.growth.plate_cartilage", "生长板结构", "生长板软骨细胞增殖分化参与纵向生长，融合时逐渐被骨组织取代。", 1, 5417, 5418, [400], ["lifespan.growth.epiphyseal_state"], none⟩,
  ⟨"lifespan.growth.relative_reference", "系统发育图参照", "曲线比较相对成熟参照的比例，不直接比较器官绝对大小。", 1, 5419, 5419, [400, 401], ["lifespan.growth.system_pattern"], none⟩,
  ⟨"lifespan.growth.lymphoid_curve", "淋巴组织曲线", "相对成熟参照先超出再回落，是非单调曲线，回落不等于疾病。", 1, 5419, 5419, [400, 401], ["lifespan.growth.system_pattern"], none⟩,
  ⟨"lifespan.growth.individual_variation", "发育个体差异", "参考群体的分布不能作为每个人的绝对界限。", 1, 5420, 5420, [400], ["lifespan.growth.definition"], none⟩,
  ⟨"lifespan.growth.percentile_rank", "百分位数与测量值", "百分位描述在参考分布的相对位置，并非测量值或变化量。", 1, 5420, 5420, [400], ["lifespan.growth.percentile_span"], none⟩,
  ⟨"lifespan.growth.percentile_caveat", "百分位区间与有限样本", "连续尺度跨度和有限样本中纳入比例是不同量。", 1, 5420, 5420, [400], ["lifespan.growth.percentile_span"], none⟩,
  ⟨"lifespan.growth.catchup_variability", "代偿程度的差异", "限制解除后的加速恢复并不保证完全达到某一最终水平。", 1, 5421, 5421, [401], ["lifespan.growth.catchup"], none⟩,
  ⟨"lifespan.growth.neural_maturation", "神经系统成熟", "髓鞘化、神经分支及突触变化参与网络成熟。", 1, 5423, 5423, [401], ["lifespan.growth.definition"], none⟩,
  ⟨"lifespan.growth.neural_learning", "神经活动与经验", "发育中神经网络可随经验形成和加强条件性联系。", 1, 5423, 5423, [401], ["lifespan.growth.neural_maturation"], none⟩,
  ⟨"lifespan.growth.motor_posture", "姿势协调", "整体姿势控制需要多个肌群及神经控制协调。", 1, 5425, 5425, [401], ["lifespan.growth.motor_kind"], none⟩,
  ⟨"lifespan.growth.motor_grasp", "精细动作", "手部小范围协调操作随运动发育逐步完善。", 1, 5425, 5425, [401], ["lifespan.growth.motor_kind"], none⟩,
  ⟨"lifespan.growth.language_environment", "语言环境", "社会交流和语言输入参与发声到有意义表达的发育。", 1, 5427, 5427, [401], ["lifespan.growth.language_stage"], none⟩,
  ⟨"lifespan.growth.babbling", "咿呀学语", "重复音节不一定具有稳定语义。", 1, 5427, 5427, [401], ["lifespan.growth.language_stage"], none⟩,
  ⟨"lifespan.growth.gh_igf_link", "GH促进IGF-1生成", "GH促进IGF-1生成，二者共同参与软骨和其他组织生长。", 1, 5432, 5432, [402], ["lifespan.growth.endocrine_phase"], none⟩,
  ⟨"lifespan.growth.placenta_igf", "胎儿期生长因素", "胎儿期胎盘及局部生长因子的作用较为重要。", 1, 5432, 5432, [402], ["lifespan.growth.endocrine_phase"], none⟩,
  ⟨"lifespan.growth.th_brain", "TH与脑发育", "早期神经系统成熟需要适当TH作用，不能用身长代替神经成熟指标。", 1, 5433, 5433, [402], ["lifespan.growth.th_gh_cooperation"], none⟩,
  ⟨"lifespan.growth.th_bone", "TH与骨成熟", "TH支持骨成熟，并涉及GH和IGF相关信号。", 1, 5433, 5433, [402], ["lifespan.growth.th_gh_cooperation"], none⟩,
  ⟨"lifespan.growth.aromatization", "局部雌激素生成", "芳香化过程连接雄激素与雌激素信号，后者参与两性骺板成熟。", 1, 5434, 5434, [402], ["lifespan.growth.sex_steroid_effect"], none⟩,
  ⟨"lifespan.growth.sexual_maturation", "青春期不同变化", "性成熟、体格增长及骨骺成熟相关，但不是相同指标。", 1, 5434, 5435, [402], ["lifespan.growth.sex_steroid_effect"], none⟩,
  ⟨"lifespan.growth.insulin_anabolism", "胰岛素与合成", "胰岛素参与构建组织所需物质的合成代谢。", 1, 5436, 5436, [402], ["lifespan.growth.hormone_role"], none⟩,
  ⟨"lifespan.growth.insulin_prenatal", "胎儿期胰岛素", "胎儿期胰岛素信号还参与细胞增殖和分化。", 1, 5436, 5436, [402], ["lifespan.growth.endocrine_phase"], none⟩,
  ⟨"lifespan.growth.gc_protein", "过量GC与蛋白代谢", "持续过量GC可使蛋白质代谢偏向分解。", 1, 5438, 5438, [403], ["lifespan.growth.gc_target"], none⟩,
  ⟨"lifespan.growth.genetic", "遗传与发育", "遗传背景和实际环境共同影响发育表型。", 1, 5440, 5440, [403], ["lifespan.growth.factor_type"], none⟩,
  ⟨"lifespan.growth.nutrient_support", "营养物质与发育", "充足能量和各类营养物质是结构与代谢的基础。", 1, 5442, 5443, [403], ["lifespan.growth.factor_type"], none⟩,
  ⟨"lifespan.growth.environment", "环境对发育影响", "有害的物理、化学及生物因素可能干扰发育。", 1, 5444, 5445, [404], ["lifespan.growth.factor_type"], none⟩,
  ⟨"lifespan.growth.endocrine_disruption", "内分泌干扰物", "部分外来物质可能干扰内分泌调节，结果随背景变化。", 1, 5445, 5445, [404], ["lifespan.growth.environment"], none⟩,
  ⟨"lifespan.growth.social_context", "社会和心理因素", "良好的照护和心理社会环境有助于正常发育。", 1, 5447, 5448, [404], ["lifespan.growth.factor_type"], none⟩,
  ⟨"lifespan.aging.normal_vs_disease", "正常增龄与疾病", "正常衰老与疾病是不同概念，储备下降可能影响疾病易感性。", 2, 5454, 5455, [404], ["lifespan.aging.level"], none⟩,
  ⟨"lifespan.aging.population", "人口老龄化与个体衰老", "人口年龄结构是群体概念，不表示个体细胞老化程度。", 2, 5451, 5451, [404], ["lifespan.aging.level"], none⟩,
  ⟨"lifespan.aging.heterogeneity", "衰老异质性", "组织、系统和个体的增龄变化速度与程度并不统一。", 2, 5454, 5461, [404, 405, 406], ["lifespan.aging.level"], none⟩,
  ⟨"lifespan.aging.hallmark_interaction", "衰老特征相互联系", "特征之间相互影响，不能作为独立充分原因或简单相加的评分。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.genome", "基因组稳定性", "遗传物质维持过程变化是衰老研究的重要类别。", 2, 5456, 5456, [405, 406], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.epigenetics", "表观遗传调节变化", "表观调节变化可影响表达状态，并不等同于DNA序列改变。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.proteostasis", "蛋白质稳态", "合成、处理和清除的稳态变化属于衰老研究框架。", 2, 5456, 5456, [405, 406], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.macroautophagy", "大自噬和清除", "大自噬功能受损可影响细胞内部成分的质量控制。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.nutrient_sensing", "营养感应", "营养状态相关信号调节改变是衰老研究类别；不据此设定饮食方案。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.mitochondria", "线粒体功能", "线粒体功能改变可关联细胞能量代谢和氧化状态。", 2, 5456, 5456, [405, 406, 408], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.stem_cells", "干细胞与再生", "干细胞功能储备减退是再生能力变化的研究线索。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.communication", "细胞间通信", "通信变化及持续炎症可影响组织微环境。", 2, 5456, 5456, [405, 406], ["lifespan.aging.hallmark", "lifespan.aging.sasp"], none⟩,
  ⟨"lifespan.aging.microbiota", "微生态失调", "微生物群落与宿主关系改变被纳入衰老研究框架。", 2, 5456, 5456, [405], ["lifespan.aging.hallmark"], none⟩,
  ⟨"lifespan.aging.arrest_not_death", "衰老细胞不等于死亡", "衰老细胞仍可具有代谢和分泌活动。", 2, 5459, 5459, [405, 406], ["lifespan.aging.senescence_feature"], none⟩,
  ⟨"lifespan.aging.marker_scope", "辅助标志限度", "相关酶活性作为辅助描述，单项不足以确立完整衰老表型。", 2, 5459, 5459, [405], ["lifespan.aging.senescence_feature"], none⟩,
  ⟨"lifespan.aging.sasp_components", "SASP成分类别", "SASP含多类分泌因子，包括细胞因子及蛋白酶等。", 2, 5459, 5459, [405, 406], ["lifespan.aging.sasp"], none⟩,
  ⟨"lifespan.aging.homeostasis", "增龄与稳态", "调节功能退化可降低适应环境变化和恢复稳态的能力。", 2, 5461, 5461, [406], ["lifespan.aging.reserve"], none⟩,
  ⟨"lifespan.aging.immune_function", "免疫相关变化", "免疫反应能力和炎症调节随增龄可发生变化。", 2, 5461, 5461, [406], ["lifespan.aging.reserve"], none⟩,
  ⟨"lifespan.aging.skin_repair", "皮肤屏障与修复", "皮肤力学性质、屏障及损伤修复功能可随增龄改变。", 2, 5464, 5465, [406], ["lifespan.aging.skin_substrate"], none⟩,
  ⟨"lifespan.aging.hair_pigment", "毛发色素", "毛囊黑素细胞数量和色素合成功能变化影响毛干色素。", 2, 5466, 5466, [406], ["lifespan.aging.skin_substrate"], none⟩,
  ⟨"lifespan.aging.lens", "晶状体调节", "弹性降低影响调节，与透明度改变是不同机制。", 2, 5468, 5468, [406, 407], ["lifespan.aging.sensory_structure"], none⟩,
  ⟨"lifespan.aging.hearing", "听觉多环节", "增龄性听觉变化可涉及机械传导、感受和神经传递。", 2, 5468, 5468, [407], ["lifespan.aging.sensory_structure"], none⟩,
  ⟨"lifespan.aging.ovarian", "绝经过渡", "卵巢功能及激素分泌变化可能影响其他生理调节。", 2, 5470, 5470, [407], ["lifespan.aging.reproductive_pattern"], none⟩,
  ⟨"lifespan.aging.testicular", "男性生殖增龄差异", "男性生殖功能可逐渐改变，并非有统一终止年龄。", 2, 5470, 5470, [407], ["lifespan.aging.reproductive_pattern"], none⟩,
  ⟨"lifespan.aging.arterial", "动脉力学性质", "血管壁结构改变可降低动脉伸展能力。", 2, 5472, 5472, [407], ["lifespan.aging.organ_trend"], none⟩,
  ⟨"lifespan.aging.cardiac_reserve", "心脏功能储备", "日常功能尚可时额外负荷下仍可能出现储备减退。", 2, 5472, 5472, [407], ["lifespan.aging.reserve", "lifespan.aging.organ_trend"], none⟩,
  ⟨"lifespan.aging.neural", "神经增龄变化", "结构、递质和功能可改变，神经退行性疾病并非必然正常结局。", 2, 5474, 5474, [407], ["lifespan.aging.organ_trend"], none⟩,
  ⟨"lifespan.aging.endocrine", "内分泌调节增龄变化", "内分泌变化可涉及糖代谢与骨钙稳态，不推断个人化验值。", 2, 5476, 5476, [407], ["lifespan.aging.organ_trend"], none⟩,
  ⟨"lifespan.aging.terminal_repeat", "端粒末端重复结构", "端粒参与末端保护，完整重复片段算术与实际测量不同。", 2, 5480, 5480, [408], ["lifespan.aging.telomere"], none⟩,
  ⟨"lifespan.aging.telomerase", "端粒酶", "端粒酶参与重复序列维护，不能据此推出人体逆转衰老。", 2, 5480, 5480, [408], ["lifespan.aging.telomere"], none⟩,
  ⟨"lifespan.aging.hayflick", "体外增殖有限性", "某些培养细胞呈有限增殖代数，不能换算为人类寿命。", 2, 5480, 5480, [408], ["lifespan.aging.telomere"], none⟩,
  ⟨"lifespan.aging.oxidative_targets", "氧化损伤靶标", "氧化应激可损伤不同生物大分子，影响结构功能。", 2, 5482, 5482, [408], ["lifespan.aging.oxidative"], none⟩,
  ⟨"lifespan.aging.stress_senescence", "应激相关衰老", "应激可触发衰老状态而不必经过明显端粒缩短。", 2, 5482, 5482, [408], ["lifespan.aging.mechanism_evidence"], none⟩,
  ⟨"lifespan.aging.hypothesis_scope", "机制不完备", "端粒与氧化相关机制解释部分现象，不代表整体衰老的唯一解释。", 2, 5478, 5482, [407, 408], ["lifespan.aging.mechanism_evidence"], none⟩,
  ⟨"lifespan.aging.preclinical_scope", "基础证据外推限制", "基础研究提出线索，但不自动确立人体干预安全有效。", 2, 5484, 5488, [408, 409], ["lifespan.aging.research"], none⟩,
  ⟨"lifespan.aging.activity_adaptation", "活动相关生理适应", "身体活动与循环、呼吸及能量代谢的适应有关；无个人计划。", 2, 5488, 5488, [408, 409], ["lifespan.aging.research"], none⟩,
  ⟨"lifespan.aging.intervention_boundary", "衰老干预研究边界", "研究候选机制不意味着可自行用药、限制摄入或承诺延寿。", 2, 5483, 5488, [408, 409], ["lifespan.aging.research"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 90000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 90000 in
theorem everySectionCovered :
    ([1,2] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 90000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 2 ∧ 5409 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 5499) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (400 ≤ p ∧ p ≤ 409))) = true := by
  decide

set_option maxRecDepth 90000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 98 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 30 := by decide

end LifespanCatalog
