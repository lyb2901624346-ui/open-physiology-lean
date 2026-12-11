import Std

namespace RenalCatalog

set_option maxHeartbeats 5000000
set_option maxRecDepth 60000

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
  ⟨"renal.overview.renal_functions", "肾脏维持内环境稳态", "肾脏调节体液容量、电解质和酸碱状态，清除代谢产物，并借肾素、促红细胞生成素等参与全身调节。", 1, 2959, 2959, [213], [], none⟩,
  ⟨"renal.anatomy.cortex_medulla", "肾皮质与髓质", "皮质富含肾小体和曲细小管；髓质包含直行小管、髓袢和集合管等结构，参与建立尿浓缩所需的空间梯度。", 1, 2962, 2962, [213], [], none⟩,
  ⟨"renal.anatomy.nephron", "肾单位的组成", "肾小体包括毛细血管球及肾小囊，连接依序分化的肾小管；肾单位与集合管共同承担尿液形成。", 1, 2964, 2966, [213, 214], ["renal.anatomy.cortex_medulla"], none⟩,
  ⟨"renal.anatomy.nephron_type", "皮质肾单位与近髓肾单位", "皮质肾单位占多数、髓袢短；近髓肾单位的髓袢深入髓质，出球血流可进入直小血管，支持髓质渗透梯度。", 1, 2968, 2970, [214], ["renal.anatomy.nephron"], some "renal.anatomy.nephron_type"⟩,
  ⟨"renal.anatomy.cortical", "皮质肾单位的特点", "皮质肾单位的肾小体位于较浅皮质，短髓袢和管周毛细血管网络支持大量滤过后的物质重吸收。", 1, 2969, 2969, [214], ["renal.anatomy.nephron_type"], none⟩,
  ⟨"renal.anatomy.juxtamedullary", "近髓肾单位的功能", "近髓型肾单位虽较少，但较长髓袢和与之伴行的直小血管对尿浓缩机制十分关键。", 1, 2970, 2970, [214], ["renal.anatomy.nephron_type"], none⟩,
  ⟨"renal.anatomy.collecting_duct", "集合管的构造和作用", "多个肾单位远端小管液汇入集合管系统，集合管既传递尿液也在激素调节下改变终尿组成。", 1, 2972, 2972, [214], ["renal.anatomy.nephron"], none⟩,
  ⟨"renal.anatomy.jga", "球旁器的细胞组成", "球旁器整合血管和小管信号；球旁颗粒细胞释放肾素，致密斑感受NaCl，球外系膜细胞参与局部信息传递及支持。", 1, 2974, 2977, [214, 215], ["renal.anatomy.nephron"], some "renal.anatomy.jga"⟩,
  ⟨"renal.anatomy.granular", "球旁颗粒细胞", "球旁颗粒细胞来源于血管平滑肌的特化，储存和释放肾素，连接肾内灌注信息与内分泌反应。", 1, 2975, 2975, [214, 215], ["renal.anatomy.jga"], none⟩,
  ⟨"renal.anatomy.macula_densa", "致密斑的作用", "血管极附近的远端小管致密斑可感受小管NaCl递送变化，将信号反馈给邻近肾小球血管及球旁细胞。", 1, 2976, 2976, [215], ["renal.anatomy.jga"], none⟩,
  ⟨"renal.anatomy.mesangial", "球外和球内系膜细胞", "球外系膜细胞位于血管极旁；球内系膜细胞与毛细血管袢相联系，可通过收缩等改变有效滤过面积。", 1, 2977, 2977, [215], ["renal.anatomy.jga"], none⟩,
  ⟨"renal.anatomy.filter_layer", "肾小球滤过屏障三层", "有窗内皮、肾小球基膜及足细胞裂孔膜共同决定水和溶质的选择性滤过，三层的完整性均重要。", 1, 2979, 2987, [215, 216], ["renal.anatomy.nephron"], some "renal.anatomy.filter_layer"⟩,
  ⟨"renal.anatomy.endothelium", "肾小球内皮窗口", "毛细血管内皮窗孔允许水和小溶质通过，内皮及其表面结构限制血细胞、大分子等进入滤液。", 1, 2979, 2985, [215], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.anatomy.gbm", "肾小球基膜", "胶原等构成的基膜兼具结构支撑和选择性屏障功能，分子大小、形态和电荷等共同影响滤过。", 1, 2985, 2985, [215], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.anatomy.slit", "足细胞裂孔与裂孔膜", "相互嵌插的足突之间存在带有裂孔膜的通道；裂孔膜主要蛋白之一nephrin对保留血浆蛋白重要。", 1, 2985, 2985, [215], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.anatomy.size_selectivity", "滤过的分子大小选择性", "较小中性分子通常容易被滤过，随着有效分子半径增大，滤过通透性逐步降低；教材示意界限不是普适硬阈值。", 1, 2986, 2988, [215, 216], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.anatomy.charge_selectivity", "滤过的电荷选择性", "在教材右旋糖酐模型中相近大小的不同电荷溶质滤过能力有差异，负电荷屏障是白蛋白通常不易通过的因素之一。", 1, 2987, 2992, [215, 216], ["renal.anatomy.size_selectivity"], none⟩,
  ⟨"renal.anatomy.interstitium", "肾间质的组成", "肾内间质包含细胞外基质、间质细胞、组织液、神经和微血管等，部分间质细胞参与内分泌及局部介质产生。", 1, 2993, 2993, [216], ["renal.overview.renal_functions"], none⟩,
  ⟨"renal.anatomy.innervation", "肾交感神经分布", "肾交感神经纤维伴血管进入肾，支配小动脉、肾小管和球旁细胞，可协调血流、重吸收和肾素释放。", 1, 2995, 2995, [216], ["renal.anatomy.jga"], none⟩,
  ⟨"renal.anatomy.blood_supply", "肾脏血液流动路径", "肾动脉各级分支最后通向入球小动脉，经肾小球毛细血管、出球小动脉再进入管周毛细血管或直小血管，最终回流肾静脉。", 1, 2998, 2999, [216], ["renal.anatomy.nephron"], none⟩,
  ⟨"renal.anatomy.two_capillary_beds", "肾脏串联的两级毛细血管床", "第一套毛细血管静水压较高有利于滤过；第二套在出球血流后通常较低静水压、高胶体渗透压，支持重吸收。", 1, 2999, 2999, [216], ["renal.anatomy.blood_supply"], none⟩,
  ⟨"renal.anatomy.rbf", "肾血流量特点", "肾脏相对器官重量获得较丰富血供；教材安静成人示例两肾约1200 mL/min，实际随状态调整。", 1, 3001, 3001, [216], ["renal.anatomy.blood_supply"], none⟩,
  ⟨"renal.filtration.autoregulation", "肾血流量自身调节", "一定灌注压范围内肾血流和GFR相对稳定，依靠肌源性反应及管球反馈等机制；教材范围仅是代表性实验描述。", 1, 3003, 3010, [216, 217], ["renal.anatomy.rbf"], none⟩,
  ⟨"renal.filtration.myogenic", "肾小动脉肌源性调节", "在自身调节的适用范围内，灌注压升高使入球小动脉平滑肌牵张和收缩，降低灌注变化对血流的影响；降低时倾向相反。", 1, 3008, 3010, [217], ["renal.filtration.autoregulation"], some "renal.filtration.myogenic"⟩,
  ⟨"renal.filtration.tgf", "管球反馈", "致密斑NaCl递送减少可降低入球阻力并增强肾素信号，用以支持滤过；递送增加时反馈倾向相反。不同于球管平衡。", 1, 3010, 3010, [215, 217, 232], ["renal.anatomy.macula_densa", "renal.filtration.autoregulation"], some "renal.filtration.tgf"⟩,
  ⟨"renal.filtration.neural_vascular", "肾血流的神经调节", "明显增强的肾交感活动可使肾血管收缩，肾血流减少；这与全身血液重新分配有关。", 1, 3012, 3012, [217], ["renal.anatomy.innervation"], none⟩,
  ⟨"renal.filtration.humoral_vascular", "肾血管体液介质", "肾内外血管活性介质可调节肾小动脉张力，既包括缩血管信号，也包括局部扩血管信号；最终结果受多因素共同影响。", 1, 3012, 3012, [217], ["renal.filtration.autoregulation"], none⟩,
  ⟨"renal.filtration.nutrient_feedback", "近端转运与滤过反馈的联系", "近端营养物质与钠耦联重吸收改变远端NaCl递送，可通过致密斑反馈联系GFR；教材以此解释部分代谢状态下滤过变化。", 1, 3014, 3016, [217], ["renal.filtration.tgf"], none⟩,
  ⟨"renal.filtration.ultrafiltrate", "肾小球超滤液的成分", "正常情况下小分子和水易滤出，滤液与血浆的小溶质浓度及渗透状态较接近，而大分子蛋白很少。", 2, 3020, 3020, [218], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.filtration.gfr", "肾小球滤过率", "GFR是单位时间两肾生成的滤液量，并非终尿量；教材以1.73平方米体表面积成人的约125 mL/min作参考示例。", 2, 3022, 3026, [218], ["renal.filtration.ultrafiltrate"], none⟩,
  ⟨"renal.filtration.volume_interval", "滤过率与滤液体积", "恒定GFR乘时间得到滤液体积。教材示例125 mL/min在1440分钟内为180000 mL，绝大部分滤液随后被重吸收。", 2, 3022, 3026, [218], ["renal.filtration.gfr"], some "renal.filtration.volume_interval"⟩,
  ⟨"renal.filtration.ff", "肾小球滤过分数的计算", "滤过分数表示进入肾的血浆中形成滤液的比例，给定同一时段GFR与RPF，以比值或百分数表示，不能用RBF代替RPF。", 2, 3027, 3027, [218], ["renal.filtration.gfr"], some "renal.filtration.ff"⟩,
  ⟨"renal.filtration.efp", "有效滤过压公式", "局部有效滤过压是毛细血管静水压及囊液胶体渗透压之和减去血浆胶体渗透压和囊内静水压。", 2, 3029, 3032, [218, 219], ["renal.filtration.gfr"], some "renal.filtration.efp"⟩,
  ⟨"renal.filtration.pressure_components", "滤过四个压力项的方向", "毛细血管静水压向滤液侧驱动，囊内静水压与血浆胶体渗透压反向作用；囊液胶体渗透压在正常状态近零。", 2, 3029, 3032, [218, 219], ["renal.filtration.efp"], none⟩,
  ⟨"renal.filtration.pressure_example", "有效滤过压算例", "按教材入球端示意数据、囊液胶体压取零时，45减去25和10等于10 mmHg；这是局部例，不代表整个毛细血管平均驱动压力。", 2, 3032, 3032, [218, 219], ["renal.filtration.efp"], none⟩,
  ⟨"renal.filtration.equilibrium", "滤过平衡", "沿毛细血管滤出水和小溶质，血浆蛋白相对浓缩，胶体渗透压增高，净滤过驱动趋向减弱；局部净驱动为零时称滤过平衡。", 2, 3032, 3034, [218, 219], ["renal.filtration.efp"], none⟩,
  ⟨"renal.filtration.kf", "肾小球滤过系数", "滤过系数等于有效通透系数与滤过面积的乘积，反映滤过膜总的液体传导能力。", 2, 3037, 3037, [219], ["renal.anatomy.filter_layer"], none⟩,
  ⟨"renal.filtration.gfr_kf", "滤过率与滤过系数和平均有效压", "在有代表性平均有效滤过压和有效总滤过系数的简化模型中，二者乘积给出滤液流率。不能将局部单点有效压直接视为平均值。", 2, 3037, 3037, [218, 219], ["renal.filtration.kf", "renal.filtration.efp"], some "renal.filtration.gfr_kf"⟩,
  ⟨"renal.filtration.factor", "影响肾小球滤过率的因素", "改变滤过面积或通透性、毛细血管压力、囊压、血浆蛋白渗透力和血浆流量均可影响GFR，需区分单因素条件。", 2, 3037, 3042, [219, 220], ["renal.filtration.kf", "renal.filtration.efp"], some "renal.filtration.factor"⟩,
  ⟨"renal.filtration.afferent", "入球小动脉收缩与滤过", "入球阻力上升一般使下游肾小球毛细血管压力与血浆流量降低，因而GFR趋降。", 2, 3039, 3039, [219], ["renal.filtration.factor"], none⟩,
  ⟨"renal.filtration.efferent", "出球小动脉阻力的双重影响", "适度增加出球阻力可提高肾小球毛细血管压力；但肾血浆流量降低及胶体压变化可能抵消促进作用，不能推广至强烈收缩。", 2, 3039, 3039, [219, 233], ["renal.filtration.factor"], none⟩,
  ⟨"renal.filtration.obstruction", "囊内压升高影响滤过", "若尿液下游排出受阻，逆向传递的压力可使囊内压升高，增加滤过的反向作用。", 2, 3039, 3040, [219, 220], ["renal.filtration.efp"], none⟩,
  ⟨"renal.filtration.oncotic", "血浆胶体渗透压对滤过的影响", "其他因素一定时，血浆胶体渗透压升高增加对抗滤过的力量；降低则相反。", 2, 3040, 3040, [220], ["renal.filtration.efp"], none⟩,
  ⟨"renal.filtration.plasma_flow", "肾血浆流量与沿程滤过", "血浆流量增加可使沿程蛋白浓缩速度减慢，使滤过驱动维持的长度增加；效应取决于压力及滤过膜等共同条件。", 2, 3041, 3042, [220], ["renal.filtration.equilibrium"], none⟩,
  ⟨"renal.tubule.urine_generation", "尿液形成三过程", "滤过生成小管液，重吸收使成分由腔侧返回机体，分泌使成分进入管腔；终尿排出是它们综合作用的结果。", 3, 3043, 3047, [220], ["renal.filtration.ultrafiltrate"], none⟩,
  ⟨"renal.tubule.selectivity", "重吸收的量大且有选择性", "教材示例每日形成的大量滤液最终仅少量成为尿液，不同溶质的重吸收和分泌比例不同，反映上皮选择性转运。", 3, 3045, 3047, [220], ["renal.tubule.urine_generation"], none⟩,
  ⟨"renal.tubule.transport_path", "肾小管上皮转运类型", "肾小管转运包括利用ATP的泵、耦联梯度的载体、被动通道及旁细胞通路；水主要由渗透力驱动，少量蛋白经内吞处理。", 3, 3048, 3054, [220], ["renal.tubule.urine_generation"], some "renal.tubule.transport_path"⟩,
  ⟨"renal.tubule.polarity", "肾小管上皮的极性", "顶端膜面向小管腔，基底侧膜面向组织间液，分布不同的蛋白协同产生定向的跨上皮净通量。", 3, 3050, 3054, [220], ["renal.tubule.transport_path"], none⟩,
  ⟨"renal.tubule.excretion_balance", "物质排泄量的代数收支", "同一种物质在完整稳态收支模型中，尿排出率为滤过率减重吸收率加分泌率；质量单位与时间基准必须一致。", 3, 3045, 3047, [220, 236], ["renal.tubule.urine_generation"], some "renal.tubule.excretion_balance"⟩,
  ⟨"renal.tubule.filtered_load", "自由滤过物质的滤过负荷", "自由滤过溶质的肾小球滤过质量速率为GFR乘相应血浆浓度，蛋白结合或受筛选的溶质不能直接套用总血浆浓度。", 3, 3045, 3045, [220, 236], ["renal.filtration.gfr", "renal.tubule.excretion_balance"], some "renal.tubule.filtered_load"⟩,
  ⟨"renal.tubule.sodium_water_distribution", "钠盐和水的节段重吸收", "滤过NaCl和水在近端被大量重吸收，髓袢再次转运较大份额；远端与集合管承担激素控制的精细调节。", 3, 3059, 3063, [220], ["renal.tubule.selectivity"], none⟩,
  ⟨"renal.tubule.proximal_fraction", "近端定比重吸收的典型比例", "教材将近端钠重吸收描述为滤过负荷的约65%至70%；球管平衡存在时负荷变动与重吸收绝对量同向。", 3, 3059, 3065, [220, 221, 226], ["renal.tubule.sodium_water_distribution"], some "renal.tubule.proximal_fraction"⟩,
  ⟨"renal.tubule.proximal_region", "近端小管前后半段转运差异", "前半段以钠-营养物质协同及钠氢交换等为代表，后半段较多NaCl经跨细胞和细胞旁转运；水随溶质转运。", 3, 3065, 3107, [220, 221], ["renal.tubule.polarity"], some "renal.tubule.proximal_region"⟩,
  ⟨"renal.tubule.sodium_pump", "基底侧钠泵的驱动力作用", "基底侧钠泵维持上皮细胞内较低的Na⁺浓度，为多类顶端膜钠耦联重吸收提供电化学势能。", 3, 3069, 3085, [221], ["renal.tubule.transport_path"], none⟩,
  ⟨"renal.tubule.nhe", "近端钠氢交换", "顶端Na⁺/H⁺交换允许钠沿梯度入胞同时使H⁺入管腔，参与近端Na及碳酸氢盐重吸收。", 3, 3069, 3075, [221], ["renal.tubule.sodium_pump"], none⟩,
  ⟨"renal.tubule.nutrient_cotransport", "近端钠与营养物质耦联", "近端上皮利用钠梯度协同摄取葡萄糖、氨基酸等分子；营养物质再经基底侧膜的相应载体进入间质。", 3, 3079, 3087, [221], ["renal.tubule.sodium_pump"], none⟩,
  ⟨"renal.tubule.early_chloride", "近端前段Cl浓度变化", "前段优先重吸收碳酸氢盐、营养物质及水，使残余管液Cl相对浓缩，为后段盐重吸收提供条件。", 3, 3089, 3093, [221], ["renal.tubule.proximal_region"], none⟩,
  ⟨"renal.tubule.late_chloride", "近端后段Cl与钠的细胞旁转运", "后段管液相对富Cl，Cl可经细胞旁进入间质并造成腔内相对正电，促进阳离子细胞旁重吸收。", 3, 3095, 3105, [221], ["renal.tubule.proximal_region"], none⟩,
  ⟨"renal.tubule.proximal_water", "近端水重吸收及等渗性", "近端AQP1和旁细胞通道允许水伴随溶质重吸收，因此离开近端的小管液仍大体等渗。", 3, 3105, 3107, [221], ["renal.tubule.proximal_region"], none⟩,
  ⟨"renal.tubule.segment_profile", "肾小管节段通透性与转运图谱", "降支细段透水，升支对水通透低且存在盐向外转运；早段远曲继续重吸收盐，集合管水通透性受ADH调节。内外髓集合管尿素通透不同。", 3, 3105, 3156, [221, 222, 228], ["renal.tubule.proximal_water"], some "renal.tubule.segment_profile"⟩,
  ⟨"renal.tubule.thin_descending", "髓袢降支细段", "降支细段较易透水，外部髓质高渗促其失水，使管液渗透浓度增高；部分尿素可由髓质进入管腔。", 3, 3107, 3109, [221, 227, 228], ["renal.tubule.segment_profile"], none⟩,
  ⟨"renal.tubule.thin_ascending", "髓袢升支细段", "升支细段水通透低，管液NaCl可被动转向间质，使管液渗透浓度逐步下降。", 3, 3109, 3109, [221, 227], ["renal.tubule.segment_profile"], none⟩,
  ⟨"renal.tubule.tal", "髓袢升支粗段水盐分离", "升支粗段主动重吸收NaCl而对水的通透性低，管液趋向稀释，同时为髓质高渗环境提供盐。", 3, 3111, 3134, [221, 222], ["renal.tubule.segment_profile"], none⟩,
  ⟨"renal.tubule.nkcc2_stoich", "NKCC2耦联离子计量", "每次理想同向转运事件将1个Na⁺、1个K⁺及2个Cl⁻由管腔转入细胞，净电荷为零；不等同于整段的净K重吸收。", 3, 3121, 3129, [222], ["renal.tubule.tal"], some "renal.tubule.nkcc2_stoich"⟩,
  ⟨"renal.tubule.tal_k_recycle", "升支粗段K循环与管腔电位", "一部分经NKCC2摄入的K由顶端钾通道返回管腔，建立有利于阳离子旁细胞重吸收的电位差。", 3, 3125, 3131, [222], ["renal.tubule.nkcc2_stoich"], none⟩,
  ⟨"renal.tubule.tal_cation", "升支粗段阳离子旁细胞重吸收", "升支粗段的腔正电位可驱动某些阳离子经细胞旁路径向间质移动；不仅取决于单个跨膜转运体。", 3, 3127, 3131, [222], ["renal.tubule.tal_k_recycle"], none⟩,
  ⟨"renal.tubule.dct", "早期远曲小管钠氯转运", "早段远曲顶端NCC耦联NaCl入胞，基底侧钠泵维持梯度；水通透较低，进一步降低管液渗透浓度。", 3, 3140, 3142, [222, 223], ["renal.tubule.segment_profile"], none⟩,
  ⟨"renal.tubule.collecting_cell", "集合管主细胞与A型闰细胞", "主细胞受激素调节Na、水重吸收及K分泌；A型闰细胞具有主动分泌H⁺并将碳酸氢盐送往血侧的功能。", 3, 3143, 3156, [222, 223, 224], ["renal.tubule.segment_profile"], some "renal.tubule.collecting_cell"⟩,
  ⟨"renal.tubule.enac", "主细胞ENaC介导钠进入", "主细胞顶端ENaC允许Na入胞，基底钠泵维持驱动力；电生性钠重吸收使腔内相对负电。", 3, 3145, 3153, [222, 223], ["renal.tubule.collecting_cell"], none⟩,
  ⟨"renal.tubule.collecting_chloride", "集合管氯的细胞旁转运", "钠经上皮转运产生的管腔相对负电有利于阴离子由管液向血侧迁移；实际氯转运也有其他路径。", 3, 3149, 3155, [222], ["renal.tubule.enac"], none⟩,
  ⟨"renal.tubule.aqp", "集合管主细胞水通道分布", "AQP2位于可调控的顶端膜及胞内囊泡，AQP3/4位于基底侧膜，使水经上皮到间质；顶端通透性是调节关键。", 3, 3156, 3156, [222, 223], ["renal.tubule.collecting_cell"], none⟩,
  ⟨"renal.tubule.transporter_site", "各类转运体的位置与方向", "肾上皮顶端转运体和基底侧泵、通道按节段配置，实现钠、氯、钾、水及H的定向转移。", 3, 3069, 3156, [221, 222, 223, 224], ["renal.tubule.segment_profile", "renal.tubule.polarity"], some "renal.tubule.transporter_site"⟩,
  ⟨"renal.tubule.acid_roles", "肾脏排酸与保碱的机制", "肾小管通过重吸收滤过碳酸氢盐、分泌H以及铵生成和排泄参与酸碱稳态，与肺排CO2功能互补。", 3, 3159, 3167, [222, 223], ["renal.tubule.collecting_cell"], none⟩,
  ⟨"renal.tubule.bicarbonate_proximal", "近端碳酸氢盐重吸收的主要地位", "大部分可滤过的碳酸氢盐在近端回收，依赖顶端分泌H及碳酸酐酶介导的反应和基底侧溶质运送。", 3, 3167, 3189, [223, 224], ["renal.tubule.acid_roles"], none⟩,
  ⟨"renal.tubule.acid_step", "近端碳酸氢盐回收的反应顺序", "管腔H与碳酸氢盐反应生成CO2等，CO2易入胞，经胞内碳酸酐酶参与重新形成H及HCO3⁻；后者向血侧运送。", 3, 3167, 3189, [223, 224], ["renal.tubule.bicarbonate_proximal"], some "renal.tubule.acid_step"⟩,
  ⟨"renal.tubule.carbonic_anhydrase", "碳酸酐酶的功能", "腔侧和胞内碳酸酐酶加快CO2、水与碳酸体系的转换，支持H分泌及滤过碳酸氢盐的回收。", 3, 3171, 3189, [223, 224], ["renal.tubule.acid_step"], none⟩,
  ⟨"renal.tubule.acid_other_segments", "髓袢与远端回收碳酸氢盐", "髓袢升支粗段以及远曲相关转运机制也参与碳酸氢盐重吸收，分担近端未回收的部分。", 3, 3191, 3193, [224], ["renal.tubule.bicarbonate_proximal"], none⟩,
  ⟨"renal.tubule.intercalated_pumps", "A型闰细胞顶端质子泵", "A型闰细胞的两种顶端泵可将H主动转运到管腔；氢钾泵还联系钾的回收。", 3, 3194, 3204, [224], ["renal.tubule.collecting_cell"], none⟩,
  ⟨"renal.tubule.acid_buffer", "管腔H的缓冲反应", "分泌的H可与HCO3⁻、磷酸氢根或NH3结合形成相应产物；磷酸和铵参与净固定酸排出，回收滤过HCO3⁻并非同等的新碱生成。", 3, 3198, 3204, [224], ["renal.tubule.intercalated_pumps"], some "renal.tubule.acid_buffer"⟩,
  ⟨"renal.tubule.acid_gradient", "管腔pH与质子分泌", "随腔内H增多，继续逆梯度分泌的阻力上升，缓冲系统帮助降低游离H并持续排酸。教材示意pH限值不作为临床判定。", 3, 3202, 3204, [224], ["renal.tubule.acid_buffer"], none⟩,
  ⟨"renal.tubule.ammonia_origin", "肾内氨生成", "小管细胞代谢谷氨酰胺生成铵和可供进一步代谢的碳骨架，后续代谢产生碳酸氢盐；近端是重要部位。", 3, 3212, 3232, [213, 224, 230], ["renal.tubule.acid_roles"], none⟩,
  ⟨"renal.tubule.ammonium_stoich", "谷氨酰胺代谢的铵碳酸氢盐计量", "教材的理想代谢计量中一个谷氨酰胺对应两个NH4⁺及两个HCO3⁻；并非实际所有生成铵均排出体外。", 3, 3228, 3232, [224], ["renal.tubule.ammonia_origin"], some "renal.tubule.ammonium_stoich"⟩,
  ⟨"renal.tubule.ammonium_secretion", "近端铵经顶端转运", "NH4⁺可在特定交换途径中替代H进入小管液，NH3等也可跨膜转移；形成铵与碳酸氢盐生成相联系。", 3, 3220, 3232, [224], ["renal.tubule.ammonia_origin"], none⟩,
  ⟨"renal.tubule.ammonia_trapping", "集合管氨与铵的联动", "氨进入酸性管液后与H结合形成NH4⁺，较不易返回，支持尿内酸排出；氨转移还存在通道及其他机制。", 3, 3234, 3246, [224], ["renal.tubule.acid_buffer", "renal.tubule.ammonia_origin"], none⟩,
  ⟨"renal.tubule.chronic_acid", "慢性酸负荷与氨生成增强", "持续酸负荷可提高肾内氨生成及铵排泄能力，并与新碳酸氢盐形成相关，属于较长期酸碱代偿机制。", 3, 3242, 3246, [224], ["renal.tubule.ammonia_trapping"], none⟩,
  ⟨"renal.tubule.potassium_proximal", "滤过钾的上游重吸收", "大多数滤过K在近端及髓袢被回收；远端和集合管可按体内调节状态改变净钾转运。", 3, 3250, 3254, [224], ["renal.tubule.selectivity"], none⟩,
  ⟨"renal.tubule.distal_potassium", "远端钾分泌的驱动力", "基底钠泵摄取K，顶端钾通道使其向管腔扩散；钠重吸收产生的腔负电位也有利于K分泌。", 3, 3254, 3260, [223, 224, 225], ["renal.tubule.enac"], none⟩,
  ⟨"renal.tubule.k_secretion", "调节远端钾分泌的局部因素", "较高远端流量有利于带走已分泌的K，较负腔电位加强分泌驱动；ENaC抑制可削弱该电效应，醛固酮参与促进分泌。", 3, 3262, 3272, [225, 233], ["renal.tubule.distal_potassium"], some "renal.tubule.k_secretion"⟩,
  ⟨"renal.tubule.acid_k_interaction", "酸碱与钾转运的相互作用", "酸碱状态可通过多种跨膜与肾小管机制影响K分泌；不能把全部酸中毒或碱中毒归结为统一的血钾方向。", 3, 3274, 3280, [225], ["renal.tubule.distal_potassium"], none⟩,
  ⟨"renal.tubule.glucose_reabsorption", "肾小管葡萄糖重吸收", "滤过的葡萄糖主要在近端由顶端钠葡萄糖耦联载体吸收，基底侧经葡萄糖转运体离开；正常负荷下尿糖很少。", 3, 3282, 3284, [225], ["renal.tubule.nutrient_cotransport"], none⟩,
  ⟨"renal.tubule.glucose_site", "SGLT2和SGLT1的节段差异", "教材将近端早段SGLT2与大部分葡萄糖回收相联系，晚段SGLT1承担余量；比例是典型状态的近似。", 3, 3284, 3284, [225], ["renal.tubule.glucose_reabsorption"], some "renal.tubule.glucose_site"⟩,
  ⟨"renal.tubule.glucose_threshold", "肾糖阈与转运最大值的区别", "肾糖阈描述开始出现尿糖的血浆浓度；Tm描述最大重吸收质量速率。各肾单位能力不同导致两者之间存在过渡区域。", 3, 3284, 3285, [225], ["renal.tubule.glucose_reabsorption"], none⟩,
  ⟨"renal.tubule.glucose_tm", "葡萄糖硬饱和教学模型", "若假定全肾同一硬饱和、无分泌及过渡区域，则重吸收是滤过负荷和最大转运率的较小者，超额为排出量。", 3, 3284, 3285, [225], ["renal.tubule.glucose_threshold", "renal.tubule.filtered_load"], some "renal.tubule.glucose_tm"⟩,
  ⟨"renal.tubule.amino_acids", "肾小管氨基酸重吸收", "滤过氨基酸主要在近端经不同钠耦联载体回收，不同氨基酸的转运系统及竞争条件有差别。", 3, 3285, 3286, [225], ["renal.tubule.nutrient_cotransport"], none⟩,
  ⟨"renal.tubule.calcium_filter", "钙的可滤过部分", "血浆钙存在不同结合形态，蛋白结合部分难以通过正常滤过屏障；滤过钙的绝大部分进一步被重吸收。", 3, 3289, 3293, [225], ["renal.filtration.ultrafiltrate"], none⟩,
  ⟨"renal.tubule.calcium_reabsorption", "小管钙的节段性回收", "近端通过旁细胞等途径回收多数钙，升支粗段电位差可促进旁细胞转运，远端以调节性跨细胞转运为重要途径。", 3, 3289, 3301, [225], ["renal.tubule.calcium_filter"], none⟩,
  ⟨"renal.tubule.solvent_drag", "溶剂拖曳", "水沿渗透或压力驱动跨越可通透结构时，部分溶质可随水流移动，形成溶剂拖曳，而非直接消耗ATP的泵转运。", 3, 3295, 3299, [225], ["renal.tubule.calcium_reabsorption"], none⟩,
  ⟨"renal.tubule.urea_proximal", "尿素的滤过和近端重吸收", "尿素由蛋白质含氮代谢产生，能经肾小球滤过。近端大量水回收时伴随部分尿素回收，后续节段通透性有差别。", 3, 3303, 3303, [225], ["renal.tubule.selectivity"], none⟩,
  ⟨"renal.tubule.urea_recycling", "肾内尿素再循环", "内髓集合管经UT-A1/A3向间质输送尿素，尿素可经UT-A2返回部分降支，再沿小管流动回集合管。", 3, 3304, 3304, [226], ["renal.tubule.urea_proximal"], some "renal.tubule.urea_recycling"⟩,
  ⟨"renal.tubule.inner_urea", "内髓集合管尿素通透性", "外髓及皮质集合管相对不透尿素，水回收使尿素浓缩；内髓末段经ADH调控的尿素通路向间质释放尿素。", 3, 3304, 3304, [226], ["renal.tubule.urea_recycling"], none⟩,
  ⟨"renal.tubule.other_excretion", "其他代谢产物及异物的转运", "除滤过外，小管可通过分泌参与若干有机物的排泄，部分物质也可能被重吸收；实际净排泄是多个过程的合成。", 3, 3306, 3306, [226], ["renal.tubule.urine_generation"], none⟩,
  ⟨"renal.tubule.inhibition_site", "常见转运体抑制的生理作用部位", "阻断不同节段的主要重吸收通路可改变局部溶质转运，药理机制并不意味着可以据此选药或预测个体反应。", 3, 3131, 3153, [222, 224, 225], ["renal.tubule.transporter_site", "renal.tubule.glucose_site"], some "renal.tubule.inhibition_site"⟩,
  ⟨"renal.tubule.osmotic_diuresis", "渗透性利尿", "管液中难以重吸收的渗透活性物质保留水分，降低净水回收，使尿流量趋向增大；与单纯水利尿的刺激机制不同。", 3, 3308, 3310, [226], ["renal.tubule.proximal_water"], none⟩,
  ⟨"renal.tubule.gtb", "球管平衡", "近端重吸收随GFR的绝对变化适应性变化，使滤过负荷的回收比例相对稳定，减弱滤过波动对终尿的影响。", 3, 3312, 3326, [226], ["renal.tubule.proximal_fraction"], none⟩,
  ⟨"renal.tubule.gtb_mechanism", "管周毛细血管与球管平衡", "出球后血浆浓缩与管周毛细血管静水压等改变间质到血液的回收驱动力，参与近端定比重吸收。", 3, 3318, 3322, [226], ["renal.tubule.gtb"], none⟩,
  ⟨"renal.tubule.gtb_vs_tgf", "球管平衡与管球反馈的区别", "球管平衡由滤过负荷变动带动近端重吸收变动；管球反馈由远端递送信号反向调节肾小球血管与滤过。", 3, 3312, 3326, [217, 226], ["renal.tubule.gtb", "renal.filtration.tgf"], none⟩,
  ⟨"renal.concentration.definition", "尿液浓缩稀释的概念", "尿渗透浓度高于血浆称相对高渗，低于血浆称相对低渗；该比较不同于以尿量或比重单独判定。", 4, 3328, 3329, [226, 227], [], none⟩,
  ⟨"renal.concentration.osm_class", "尿渗透浓度相对分类", "在相同测量单位下比较尿与血浆的渗透浓度可得高渗、等渗或低渗分类，不能据此单独判断病因。", 4, 3329, 3329, [226, 227, 238], ["renal.concentration.definition"], some "renal.concentration.osm_class"⟩,
  ⟨"renal.concentration.prerequisites", "尿浓缩的两项必要条件", "正常尿浓缩机制依赖髓质间质渗透梯度驱动及集合管足够水通透性；仅具备其中一项不能保证完成浓缩。", 4, 3331, 3335, [227, 229], ["renal.concentration.definition"], some "renal.concentration.prerequisites"⟩,
  ⟨"renal.concentration.medullary_gradient", "皮质到内髓的纵向梯度", "皮质间质渗透浓度接近血浆，从外髓向乳头递增；较长髓袢等条件支持更大的浓缩梯度。", 4, 3331, 3335, [227, 229], ["renal.concentration.prerequisites"], none⟩,
  ⟨"renal.concentration.countercurrent", "逆流倍增、逆流交换与梯度利用", "髓袢建立梯度，直小血管帮助维持梯度，尿素循环强化内髓高渗，集合管以受ADH调控的透水性利用梯度。", 4, 3336, 3374, [227, 228, 229], ["renal.concentration.medullary_gradient"], some "renal.concentration.countercurrent"⟩,
  ⟨"renal.concentration.loop_flow", "髓袢和集合管的流向", "小管液沿髓袢降支向深部、折返沿升支上行，再经远端及集合管流向乳头，空间相邻且部分逆流的结构支持倍增。", 4, 3336, 3337, [227], ["renal.concentration.countercurrent"], none⟩,
  ⟨"renal.concentration.multiplier", "逆流倍增的起始驱动力", "升支粗段将盐转移至外髓间质而水难随行，产生横向渗透差；持续流动与降支水交换使差异扩展为纵向梯度。", 4, 3338, 3338, [227, 229], ["renal.tubule.tal", "renal.concentration.countercurrent"], none⟩,
  ⟨"renal.concentration.inner_medulla", "内髓高渗的溶质基础", "内髓高渗由盐和尿素等共同形成，教材示意强调尿素再循环及升支细段盐转移的重要性。", 4, 3370, 3370, [229], ["renal.tubule.urea_recycling", "renal.concentration.countercurrent"], none⟩,
  ⟨"renal.concentration.table", "表8-1节段功能与尿浓缩联系", "各段对水、盐和尿素的通透性不一致，使管液沿程存在浓缩与稀释区段；集合管的调节性通透决定能否利用髓质梯度。", 4, 3344, 3370, [228, 229], ["renal.tubule.segment_profile"], none⟩,
  ⟨"renal.concentration.vasa_recta", "直小血管降支升支的逆流交换", "降支血液逐渐进入高渗区，整体上失水并获得溶质；升支沿较低渗区返回时反向交换，减少溶质被持续洗出。", 4, 3371, 3372, [229], ["renal.concentration.countercurrent"], some "renal.concentration.vasa_recta"⟩,
  ⟨"renal.concentration.vasa_urea", "直小血管尿素循环", "血管尿素通道等结构允许尿素在血管与髓质间重新分布，与小管尿素再循环共同支持髓质高渗维持。", 4, 3371, 3372, [229], ["renal.concentration.vasa_recta"], none⟩,
  ⟨"renal.concentration.flow_washout", "髓质血流与梯度维持", "髓质血流过快可能洗脱溶质而削弱梯度；血流过低造成氧供不足也可能损害主动转运，两者不等价于单调关系。", 4, 3390, 3392, [230], ["renal.concentration.vasa_recta"], none⟩,
  ⟨"renal.concentration.adh_water", "ADH调控集合管水回收", "在髓质梯度存在时，ADH促进集合管水通透和水回收，终尿渗透浓度通常升高；缺少该信号时利用梯度的能力减弱。", 4, 3374, 3376, [229, 230], ["renal.concentration.prerequisites"], none⟩,
  ⟨"renal.concentration.dilution", "尿液稀释的基本机制", "当集合管水通透较低而盐继续重吸收时，稀释段所形成的低渗管液可保持或进一步稀释。", 4, 3374, 3376, [229, 230], ["renal.concentration.adh_water"], none⟩,
  ⟨"renal.concentration.gradient_factor", "影响髓质梯度和尿浓缩的因素", "髓袢结构、盐转运、尿素积聚、血管逆流交换及供氧状态影响梯度建立和维持，集合管水通透另为重要调节环节。", 4, 3379, 3392, [228, 230], ["renal.concentration.countercurrent"], some "renal.concentration.gradient_factor"⟩,
  ⟨"renal.concentration.loop_length", "髓袢长度和浓缩能力", "较长髓袢有助于建立较大的纵向梯度；髓质结构受损或转运异常可能使梯度建立减弱。", 4, 3379, 3379, [230], ["renal.concentration.multiplier"], none⟩,
  ⟨"renal.concentration.urea_supply", "尿素积聚对浓缩的贡献", "尿素来源、腔内浓度及尿素通道通透性共同决定内髓尿素积聚。ADH可促进内髓集合管尿素转运。", 4, 3386, 3386, [230], ["renal.concentration.inner_medulla"], none⟩,
  ⟨"renal.regulation.overview", "尿生成的多层调节", "血流和滤过、上皮重吸收及分泌受局部自身机制和全身神经体液信号共同影响。", 5, 3394, 3394, [230], ["renal.tubule.urine_generation"], none⟩,
  ⟨"renal.regulation.sympathetic", "肾交感神经调节的三个靶点", "肾交感活动增强可作用于肾血管、球旁细胞和近端转运，分别改变血管张力、肾素信号及钠水回收。", 5, 3396, 3399, [213, 224, 230, 231], ["renal.regulation.overview"], some "renal.regulation.sympathetic"⟩,
  ⟨"renal.regulation.sympathetic_volume", "循环信号改变肾交感活动", "循环容量及动脉压力信号可反射性改变肾交感输出，使肾功能调节与全身循环状态协调。", 5, 3399, 3399, [230, 231], ["renal.regulation.sympathetic"], none⟩,
  ⟨"renal.regulation.adh_origin", "抗利尿激素的合成与释放", "ADH由下丘脑神经内分泌细胞合成，经轴突运输至神经垂体储存和释放；不是在神经垂体本身合成。", 5, 3402, 3402, [231], ["renal.regulation.overview"], none⟩,
  ⟨"renal.regulation.adh_receptor", "ADH的V1与V2受体", "V1血管受体可介导血管收缩，V2主要在集合管主细胞基底侧膜，调节顶端AQP2及水回收。", 5, 3402, 3404, [231], ["renal.regulation.adh_origin"], some "renal.regulation.adh_receptor"⟩,
  ⟨"renal.regulation.adh_signal_pathway", "ADH-V2-AQP2信号链", "V2活化通过Gs-cAMP-PKA等信号促进含AQP2囊泡与顶端膜融合，水进入后可经基底侧水通道离开。", 5, 3402, 3404, [231], ["renal.regulation.adh_receptor", "renal.tubule.aqp"], none⟩,
  ⟨"renal.regulation.adh_short_long", "ADH短期与长期水通道调节", "ADH短期推动AQP2膜转位，信号减弱后可内吞；长期调节还涉及水通道基因表达和蛋白量。", 5, 3402, 3404, [231], ["renal.regulation.adh_signal_pathway"], none⟩,
  ⟨"renal.regulation.adh_signal", "抗利尿激素分泌调节因素", "有效渗透压升高或有效循环容量下降通常增加ADH释放；相反变化抑制释放。另有非渗透性刺激参与。", 5, 3404, 3411, [231, 232], ["renal.regulation.adh_origin"], some "renal.regulation.adh_signal"⟩,
  ⟨"renal.regulation.osmoreceptor", "渗透压感受器对ADH的调节", "下丘脑相关感受器对有效渗透变化敏感，通过改变ADH释放协调水回收；不同溶质并非具有相同刺激效果。", 5, 3404, 3406, [231, 232], ["renal.regulation.adh_signal"], none⟩,
  ⟨"renal.regulation.volume_adh", "循环血量对ADH的影响", "有效循环血量减少使牵张相关抑制信号减弱，ADH释放倾向增加；容量增加时倾向相反。", 5, 3407, 3410, [232], ["renal.regulation.adh_signal"], none⟩,
  ⟨"renal.regulation.osm_volume_interaction", "渗透与容量信号的交互", "循环压力及容量状态可改变渗透刺激引起ADH释放的设定关系，故不能以单一输入确定激素浓度。", 5, 3410, 3410, [232], ["renal.regulation.adh_signal"], none⟩,
  ⟨"renal.regulation.water_diuresis", "水利尿的生理机制", "体液水比例增加时有效渗透浓度可能降低，抑制ADH，集合管水回收减弱，产生相对稀释尿；不是临床饮水试验指导。", 5, 3406, 3409, [231, 232], ["renal.regulation.adh_signal", "renal.concentration.dilution"], none⟩,
  ⟨"renal.regulation.di_mechanism", "ADH不足和肾响应不足的机制差异", "ADH合成释放不足与集合管响应障碍都可妨碍水通透调节，影响尿浓缩，但需独立临床评价而不能凭尿量分类。", 5, 3404, 3404, [231], ["renal.regulation.adh_receptor"], none⟩,
  ⟨"renal.regulation.raas_step", "肾素-血管紧张素-醛固酮通路", "肾素使血管紧张素原生成Ang I，ACE参与产生Ang II，Ang II可促肾上腺皮质球状带释放醛固酮。", 5, 3413, 3413, [232], ["renal.regulation.overview"], some "renal.regulation.raas_step"⟩,
  ⟨"renal.regulation.renin_trigger", "肾素释放的三类主要促发信号", "灌注牵张降低、致密斑NaCl递送减少以及球旁细胞β受体活化均可促进肾素释放；Ang II参与负反馈抑制。", 5, 3414, 3417, [232], ["renal.regulation.raas_step"], some "renal.regulation.renin_trigger"⟩,
  ⟨"renal.regulation.renin_intrarenal", "肾内肾素分泌调节", "入球血管张力和致密斑递送信号分别提供灌注与小管信息，整合后影响球旁细胞肾素分泌。", 5, 3415, 3415, [232], ["renal.regulation.renin_trigger"], none⟩,
  ⟨"renal.regulation.renin_neural", "肾交感促肾素作用", "交感末梢去甲肾上腺素可通过颗粒细胞β受体直接促进肾素释放。", 5, 3416, 3416, [232], ["renal.regulation.renin_trigger"], none⟩,
  ⟨"renal.regulation.renin_feedback", "肾素的体液调节及反馈", "局部前列腺素等能够促进肾素释放，Ang II及ANP等可参与抑制调节，使RAAS响应受到反馈控制。", 5, 3417, 3417, [232], ["renal.regulation.renin_trigger"], none⟩,
  ⟨"renal.regulation.angiotensin", "Ang II对肾脏的浓度依赖作用", "Ang II影响近端钠转运，并可在不同信号强度下改变入球及出球阻力和滤过系数；较低浓度偏向出球效应，高信号可能降低GFR。", 5, 3418, 3420, [232, 233], ["renal.regulation.raas_step"], some "renal.regulation.angiotensin"⟩,
  ⟨"renal.regulation.angiotensin_proximal", "Ang II促进近端重吸收", "Ang II既可直接刺激近端钠回收，又可通过改变管周血管条件间接影响重吸收。", 5, 3420, 3420, [232, 233], ["renal.regulation.angiotensin"], none⟩,
  ⟨"renal.regulation.angiotensin_gfr", "Ang II与GFR的非单调关系", "较低Ang II水平偏向较敏感的出球小动脉收缩，可维持毛细血管压；水平较高时入球收缩或系膜收缩可使GFR下降。", 5, 3420, 3420, [233], ["renal.regulation.angiotensin"], none⟩,
  ⟨"renal.regulation.aldosterone", "醛固酮主要作用靶点", "醛固酮可经细胞内核受体途径增加醛固酮敏感远端节段的Na转运能力，促进K分泌；水回收还需相应通透条件。", 5, 3422, 3434, [233], ["renal.regulation.raas_step", "renal.tubule.collecting_cell"], some "renal.regulation.aldosterone"⟩,
  ⟨"renal.regulation.aldosterone_genomic", "醛固酮的基因调节机制", "激素与细胞内受体结合，作用于基因表达，改变ENaC、钠泵及能量代谢相关蛋白的功能和数量。", 5, 3424, 3433, [233], ["renal.regulation.aldosterone"], none⟩,
  ⟨"renal.regulation.aldosterone_K", "血钾反馈调节醛固酮", "较高血钾是促进醛固酮分泌的重要刺激；醛固酮促进远端钾分泌的功能与血钾稳态相关。", 5, 3455, 3465, [235], ["renal.regulation.aldosterone"], none⟩,
  ⟨"renal.regulation.anp_origin", "心房利尿钠肽的释放", "心房肌可在牵张等信号下释放ANP，连接循环容量信息与肾脏利钠排水调节。", 5, 3436, 3436, [233, 234], ["renal.regulation.overview"], none⟩,
  ⟨"renal.regulation.anp", "心房利尿钠肽的主要肾作用", "ANP可改变肾小球血管及有效滤过条件，抑制集合管钠回收，并抑制肾素、醛固酮和ADH信号，形成容量反馈。", 5, 3436, 3440, [233, 234], ["renal.regulation.anp_origin"], some "renal.regulation.anp"⟩,
  ⟨"renal.regulation.anp_glomerulus", "ANP对肾小球滤过的作用", "教材列举ANP促进肾小球滤过的机制包括血管平滑肌舒张以及有效滤过面积增大。", 5, 3438, 3438, [234], ["renal.regulation.anp"], none⟩,
  ⟨"renal.regulation.anp_collecting", "ANP对集合管钠回收的影响", "ANP的cGMP相关信号可抑制集合管钠重吸收，水回收随盐转运和通透条件而变动。", 5, 3439, 3439, [234], ["renal.regulation.anp"], none⟩,
  ⟨"renal.regulation.local_mediator", "肾内局部血管活性介质", "局部生成的NO、前列腺素和缓激肽等参与舒血管及上皮调节，腺苷参与致密斑反馈的入球收缩作用；效应有具体情境。", 5, 3442, 3446, [217, 234], ["renal.regulation.overview"], some "renal.regulation.local_mediator"⟩,
  ⟨"renal.regulation.water_balance", "肾脏与细胞外液容量稳态", "容量和渗透刺激通过ADH、RAAS、交感及ANP等相互作用调节尿液形成，帮助保持细胞外液状态。", 5, 3449, 3452, [234, 235], ["renal.regulation.adh_signal", "renal.regulation.raas_step", "renal.regulation.anp"], none⟩,
  ⟨"renal.regulation.homeostasis", "钾钙和酸碱的主要反馈", "血钾、血钙及持续酸负荷通过不同内分泌及肾小管调节机制影响电解质和酸碱稳态。", 5, 3455, 3499, [235], ["renal.regulation.water_balance"], some "renal.regulation.homeostasis"⟩,
  ⟨"renal.regulation.salt_balance", "钠钾稳态的调节", "醛固酮敏感远端调节、ANP和球管平衡等共同影响尿钠和尿钾排出；不应从单个激素推导完整个体浓度。", 5, 3455, 3465, [235], ["renal.regulation.homeostasis"], none⟩,
  ⟨"renal.regulation.pth", "PTH对肾钙转运的调节", "血钙降低和PTH释放相联系，PTH促进肾脏适当节段钙回收，帮助血钙反馈稳态。", 5, 3469, 3483, [235], ["renal.regulation.homeostasis", "renal.tubule.calcium_reabsorption"], none⟩,
  ⟨"renal.regulation.calcium_factors", "影响肾钙排泄的因素", "可滤过钙负荷、近端溶剂拖曳、远端调节性钙转运及内分泌信号共同影响净尿钙排出。", 5, 3469, 3483, [235], ["renal.regulation.pth"], none⟩,
  ⟨"renal.regulation.acid_homeostasis", "肾与肺缓冲系统的酸碱分工", "体液缓冲与肺CO2排出可较快响应，肾通过回收碳酸氢盐、净排酸及铵生成调节较长期酸碱稳态。", 5, 3485, 3499, [235], ["renal.regulation.homeostasis", "renal.tubule.acid_roles"], none⟩,
  ⟨"renal.regulation.acid_adaptation", "持续酸负荷的肾小管适应", "酸负荷可刺激质子分泌和氨生成等适应，支持净排酸及新碳酸氢盐形成；具体程度取决于肾功能和其他条件。", 5, 3493, 3499, [235], ["renal.regulation.acid_homeostasis", "renal.tubule.ammonia_origin"], none⟩,
  ⟨"renal.clearance.definition", "肾清除率的含义", "清除率是每单位时间排出的某物质量相当于所含该物质的血浆容积，不代表这部分血浆被实际全部清空。", 6, 3502, 3504, [236], [], none⟩,
  ⟨"renal.clearance.rate", "尿浆清除率公式", "同一物质的尿浓度乘单位时间尿量再除以血浆浓度，为等效血浆清除率；两浓度单位一致、血浆浓度大于零。", 6, 3502, 3504, [236], ["renal.clearance.definition"], some "renal.clearance.rate"⟩,
  ⟨"renal.clearance.marker", "菊粉、肌酐与PAH的清除意义", "菊粉是理想GFR示踪概念，肌酐清除近似GFR，PAH清除近似有效肾血浆流量；每种物质的滤过或小管处理条件不同。", 6, 3507, 3513, [236, 237], ["renal.clearance.rate"], some "renal.clearance.marker"⟩,
  ⟨"renal.clearance.inulin", "菊粉清除率与GFR", "假定菊粉自由滤过、无小管净转运且稳态，单位时间排出等于滤过负荷，菊粉清除率由此等于GFR。", 6, 3509, 3511, [236, 237], ["renal.clearance.marker", "renal.tubule.excretion_balance"], none⟩,
  ⟨"renal.clearance.inulin_example", "菊粉清除教材算例", "以教材给定同单位尿浓度125、血浆浓度1及尿流1 mL/min，理想菊粉清除率为125 mL/min。", 6, 3511, 3511, [237], ["renal.clearance.inulin"], none⟩,
  ⟨"renal.clearance.creatinine", "内生肌酐清除率的近似性", "肌酐清除率可近似反映GFR，但存在生成量及肾小管处理影响，不能视为与真实GFR完全相等。", 6, 3511, 3511, [237], ["renal.clearance.marker"], none⟩,
  ⟨"renal.clearance.timed", "定时收集尿液求清除率", "在给定代表性血浆浓度、定时尿液体积及尿浓度的情况下，先用体积除以时间求尿流，再代入通用清除关系。", 6, 3511, 3511, [237], ["renal.clearance.rate", "renal.clearance.creatinine"], some "renal.clearance.timed"⟩,
  ⟨"renal.clearance.pah", "PAH有效肾血浆流量", "在合适的模型范围内PAH经滤过及分泌清除，尿清除率近似有效肾血浆流率；因提取不完全，与总肾血浆流量不同。", 6, 3513, 3513, [237], ["renal.clearance.marker"], none⟩,
  ⟨"renal.clearance.pah_rpf", "PAH提取率校正", "若已知流经肾脏的PAH单程提取率，用其清除率除以提取分数推算RPF；90%不是所有情境固定值。", 6, 3513, 3513, [237], ["renal.clearance.pah"], some "renal.clearance.pah_rpf"⟩,
  ⟨"renal.filtration.rpf", "肾血浆流量与血流量关系", "血流量乘去除红细胞体积分数后的比例得到相应血浆流量，要求血细胞比容与血流量为同一测量基础。", 6, 3513, 3513, [237], ["renal.clearance.pah_rpf"], some "renal.filtration.rpf"⟩,
  ⟨"renal.clearance.rbf", "肾血浆流量反推肾血流量", "血浆流量除以血液中非血细胞体积分数可得到血流量，教材660 mL/min及45%比容示例为1200 mL/min。", 6, 3513, 3513, [237], ["renal.filtration.rpf"], some "renal.clearance.rbf"⟩,
  ⟨"renal.clearance.net_transport", "清除率与GFR的净转运比较", "对自由滤过稳态溶质，清除率低于GFR表示净重吸收，高于GFR表示净分泌，相等表示净转运为零，不能排除两种方向转运同时存在。", 6, 3515, 3515, [238], ["renal.clearance.rate", "renal.tubule.excretion_balance"], some "renal.clearance.net_transport"⟩,
  ⟨"renal.clearance.osmolar", "渗透单位清除率", "渗透单位清除率用尿液携带的渗透性溶质量与血浆渗透浓度联系，表示等效等渗液体的排泄速率。", 6, 3520, 3520, [238], ["renal.clearance.rate"], none⟩,
  ⟨"renal.clearance.osm_free_water", "渗透清除与无溶质水清除的统一公式", "同基准下Cosm=Uosm×V/Posm，CH2O=V−Cosm。两者相加回到尿流量，CH2O为有符号的理论水分量。", 6, 3517, 3523, [238], ["renal.clearance.osmolar"], some "renal.clearance.osm_free_water"⟩,
  ⟨"renal.clearance.free_water_sign", "无溶质水清除率的正负", "当尿流大于零时，尿渗透浓度低于血浆对应正CH2O，高于血浆对应负值，相等时为零；无尿流时模型返回零，不能仅由比值推出严格正负。", 6, 3523, 3529, [238], ["renal.clearance.osm_free_water"], none⟩,
  ⟨"renal.clearance.free_water_reabsorption", "无溶质水重吸收概念", "浓缩尿条件下，可把负的无溶质水清除率的相反数表示为理论上的无溶质水回收量；并非单个节段实测水通量。", 6, 3525, 3529, [238], ["renal.clearance.free_water_sign"], none⟩,
  ⟨"renal.clearance.tests_scope", "清除率和其他肾功能测定的边界", "不同示踪物及实验方法考察不同肾脏功能，必须结合相应测量前提，不能仅凭某个公式判定疾病或治疗。", 6, 3531, 3531, [238], ["renal.clearance.marker"], none⟩,
  ⟨"renal.micturition.route", "尿液的排放通路", "集合管持续将小管液送入肾盏肾盂，经输尿管进入膀胱储存，再由尿道间歇排出。", 7, 3533, 3533, [238], [], none⟩,
  ⟨"renal.micturition.ureter", "输尿管蠕动", "肾盂输尿管交界平滑肌自发节律形成推进波，肾盂充盈变化可影响蠕动频率。", 7, 3535, 3535, [238], ["renal.micturition.route"], none⟩,
  ⟨"renal.micturition.nerve", "膀胱和尿道的三类神经支配", "盆神经副交感促进逼尿肌收缩及内出口舒张；腹下交感促进储尿；阴部神经控制骨骼肌外括约肌。", 7, 3537, 3538, [239], ["renal.micturition.route"], some "renal.micturition.nerve"⟩,
  ⟨"renal.micturition.pelvic", "盆神经的排尿相关效应", "盆神经含膀胱充盈感受传入以及骶段副交感通路；其传出活动促逼尿肌收缩并协调放松出口。", 7, 3537, 3537, [239], ["renal.micturition.nerve"], none⟩,
  ⟨"renal.micturition.hypogastric", "腹下神经的储尿效应", "腰段交感腹下神经可经β受体促进逼尿肌松弛，经α受体促进内出口收缩。", 7, 3537, 3537, [239], ["renal.micturition.nerve"], none⟩,
  ⟨"renal.micturition.pudendal", "阴部神经与外括约肌", "阴部神经传出兴奋使外括约肌收缩，正常排尿反射期间其活动受抑制，出口阻力降低。", 7, 3537, 3537, [239], ["renal.micturition.nerve"], none⟩,
  ⟨"renal.micturition.phase", "储尿期与排尿期的协调", "储尿时逼尿肌相对舒张、出口闭合；排尿时逼尿肌收缩，内外出口协调舒张，依赖神经系统的切换。", 7, 3537, 3537, [239, 240], ["renal.micturition.nerve"], some "renal.micturition.phase"⟩,
  ⟨"renal.micturition.compliance", "膀胱的顺应性及感受刺激", "膀胱在一定充盈范围能以相对小的压力升高储尿，壁牵张增大将推动感觉传入和排尿欲；不是个人憋尿容量指导。", 7, 3540, 3540, [239, 240], ["renal.micturition.phase"], none⟩,
  ⟨"renal.micturition.reflex_step", "排尿反射的主要环节", "膀胱壁传入信息到达骶髓并上传，高级中枢与脊髓协调盆神经及出口效应，尿液通过尿道可再次加强反射。", 7, 3540, 3541, [239, 240], ["renal.micturition.phase"], some "renal.micturition.reflex_step"⟩,
  ⟨"renal.micturition.positive_feedback", "排尿反射的正反馈", "在已启动的协调排尿过程中，尿液流经尿道的感觉输入可进一步加强收缩和放松出口，直至排空终止反馈。", 7, 3540, 3541, [239, 240], ["renal.micturition.reflex_step"], none⟩,
  ⟨"renal.micturition.higher_control", "排尿的高级中枢调节", "骶段具有初级反射机制，脑干和大脑皮层允许在合适时机启动或抑制排尿，并协调躯体与自主运动。", 7, 3540, 3540, [239, 240], ["renal.micturition.reflex_step"], none⟩,
  ⟨"renal.micturition.afferent_failure", "感觉传入受损的反射影响", "若仅假设膀胱传入中断，壁牵张信息无法正常激活骶段反射，可使充盈及排空调控受损；这是理论机制而非个体诊断。", 7, 3544, 3544, [240], ["renal.micturition.reflex_step"], none⟩,
  ⟨"renal.micturition.efferent_failure", "传出或骶反射环节受损", "若盆神经运动输出或初级反射中枢严重障碍，逼尿肌不能正常参与反射收缩，可能影响膀胱排空。", 7, 3544, 3544, [240], ["renal.micturition.reflex_step"], none⟩,
  ⟨"renal.micturition.supraspinal_failure", "高级调控中断与反射变化", "若高级调控途径受损而骶反射弧保持，其调控可发生改变；急性脊髓休克与恢复期状态不同，机制不能简单当作相同病变。", 7, 3544, 3544, [240], ["renal.micturition.higher_control"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 60000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 60000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6,7] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 60000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 7 ∧ 2957 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 3555) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (213 ≤ p ∧ p ≤ 241))) = true := by
  decide

set_option maxRecDepth 60000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 190 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 53 := by decide

end RenalCatalog
