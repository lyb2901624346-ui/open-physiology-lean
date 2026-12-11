import Std

namespace DigestionCatalog

set_option maxHeartbeats 2000000
set_option maxRecDepth 30000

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
  ⟨"digestion.overview.digestion", "消化的两种方式", "机械处理使食物破碎、混匀和推进；化学处理利用消化酶水解大分子，让营养成分便于吸收。", 1, 2309, 2309, [165], [], none⟩,
  ⟨"digestion.overview.absorption", "吸收的概念", "营养物质、水和电解质通过消化道上皮进入血液或淋巴，称为吸收。", 1, 2309, 2309, [165], ["digestion.overview.digestion"], none⟩,
  ⟨"digestion.motility.smooth_muscle", "消化道平滑肌特性", "平滑肌兴奋性较低、收缩缓慢，有持续张力、自动节律和对牵张的敏感性，适合混合推进内容物。", 1, 2314, 2314, [165], [], none⟩,
  ⟨"digestion.motility.resting_potential", "胃肠静息电位", "消化道平滑肌静息膜电位并非恒定，可随部位和状态而变化，钾等离子通透性参与维持。", 1, 2316, 2318, [165, 166], ["digestion.motility.smooth_muscle"], none⟩,
  ⟨"digestion.motility.icc", "慢波起源", "Cajal间质细胞提供慢波节律活动，经缝隙连接向平滑肌传播；慢波不等同动作电位。", 1, 2318, 2324, [165, 166], ["digestion.motility.resting_potential"], none⟩,
  ⟨"digestion.motility.slow_wave", "慢波的机械阈与电阈", "慢波低于机械阈时没有该慢波诱发的收缩；达到机械阈而未达到电阈可产生小幅收缩；达到电阈可伴动作电位和更强收缩。", 1, 2325, 2334, [166], ["digestion.motility.icc"], some "digestion.motility.slow_wave"⟩,
  ⟨"digestion.motility.spike_ions", "平滑肌锋电位离子机制", "平滑肌锋电位去极化主要依靠Ca²⁺内流，复极化以K⁺外流为主；钙进入越多通常使收缩加强。", 1, 2329, 2333, [166], ["digestion.motility.slow_wave"], none⟩,
  ⟨"digestion.overview.secretions", "消化液的共同作用", "消化液除了水解营养物质，还承担稀释溶解、调节腔内化学环境、润滑和保护黏膜的作用。", 1, 2335, 2337, [166], ["digestion.overview.digestion"], none⟩,
  ⟨"digestion.neural.parasympathetic", "副交感神经调节胃肠", "消化道外来副交感调节通常增强运动和腺体分泌，不过对不同平滑肌及括约肌可存在不同作用。", 1, 2339, 2340, [166, 167], ["digestion.motility.smooth_muscle"], none⟩,
  ⟨"digestion.neural.sympathetic", "交感神经调节胃肠", "交感兴奋总体倾向于抑制消化活动，作用可通过肠内神经系统及血管等途径实现。", 1, 2341, 2342, [167], ["digestion.neural.parasympathetic"], none⟩,
  ⟨"digestion.neural.plexus", "肠神经系统两类神经丛", "肌间神经丛位于环行肌和纵行肌之间，主要支配肌肉运动；黏膜下神经丛主要调节腺体和上皮功能。", 1, 2342, 2343, [167], ["digestion.motility.smooth_muscle"], some "digestion.neural.plexus"⟩,
  ⟨"digestion.neural.local_reflex", "肠壁局部反射", "肠神经系统包含感觉、中间与运动神经元，基本局部反射无须外来神经直接参与；外来神经仍能调制。", 1, 2343, 2343, [167], ["digestion.neural.plexus"], none⟩,
  ⟨"digestion.hormone.endocrine_types", "胃肠内分泌细胞的类型", "开放型细胞直接接触腔内容物，闭合型细胞则主要感受局部神经和体液信号。", 1, 2346, 2346, [167], ["digestion.overview.secretions"], none⟩,
  ⟨"digestion.hormone.profile", "五种主要胃肠激素", "胃泌素、缩胆囊素、促胰液素、抑胃肽和胃动素分别主要联系胃酸调节、胰酶和胆囊、碳酸氢盐分泌、进食后胰岛素释放、消化间期运动；其来源与刺激不同。", 1, 2347, 2372, [168], ["digestion.hormone.endocrine_types"], some "digestion.hormone.profile"⟩,
  ⟨"digestion.hormone.gastrin", "促胃液素的作用", "胃窦及十二指肠G细胞释放促胃液素；促进泌酸和胃蛋白酶原分泌，并可通过幽门张力增加使净胃排空减慢。", 1, 2352, 2352, [168], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.hormone.cck", "缩胆囊素的作用", "小肠上段I细胞对蛋白消化产物和脂肪酸响应；增强胰液分泌、胆囊收缩和壶腹括约肌舒张。", 1, 2353, 2353, [168], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.hormone.secretin", "促胰液素的作用", "上段小肠遇酸性内容物后可释放促胰液素，主要提高胰液和胆汁中碳酸氢盐的分泌，同时抑制胃酸和胃排空。", 1, 2358, 2358, [168], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.hormone.gip", "抑胃肽的作用", "小肠K细胞受葡萄糖、脂肪酸和氨基酸刺激；其激素可促进胰岛素释放，并抑制胃分泌和排空。", 1, 2354, 2354, [168], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.hormone.motilin", "胃动素的作用", "小肠Mo细胞产生胃动素，它与空腹胃和小肠周期性推进运动有关。", 1, 2355, 2355, [168], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.hormone.trophic", "胃肠激素的营养作用", "胃肠激素不仅控制即时分泌和运动，还可对消化腺和黏膜组织产生生长调节作用。", 1, 2373, 2375, [169], ["digestion.hormone.profile"], none⟩,
  ⟨"digestion.oral.glands", "唾液腺及分泌", "三对大唾液腺与口腔小腺共同提供唾液，参与口腔环境维持和食团形成。", 2, 2377, 2379, [169], [], none⟩,
  ⟨"digestion.oral.saliva_action", "唾液的功能", "唾液润湿食物和黏膜，使食团便于吞咽并溶解呈味物质；淀粉酶开始淀粉消化，抗菌成分参与防御。", 2, 2380, 2387, [169], ["digestion.oral.glands"], none⟩,
  ⟨"digestion.oral.saliva_reflex", "唾液分泌反射", "口内化学机械刺激可直接引起反射；与进食有关的已习得线索也可经条件反射增加唾液。", 2, 2389, 2389, [169], ["digestion.oral.glands"], none⟩,
  ⟨"digestion.oral.saliva_control", "自主神经对唾液的影响", "两类自主神经都可促进唾液分泌，但副交感所致分泌较多且稀薄，交感所致较少而固体成分较丰富。", 2, 2389, 2393, [169, 170], ["digestion.oral.saliva_reflex"], some "digestion.oral.saliva_control"⟩,
  ⟨"digestion.oral.chewing", "咀嚼作用", "咀嚼将食物机械破碎并与唾液混匀，扩大酶与食物接触的面积并便于吞咽。", 2, 2395, 2396, [170], ["digestion.oral.saliva_action"], none⟩,
  ⟨"digestion.oral.swallow_phase", "吞咽三期", "口腔期以随意舌运动为主；咽期启动保护气道和开放食管上口的反射；食管期经推进性蠕动及下括约肌舒张使食团入胃。", 2, 2398, 2402, [170, 171], ["digestion.oral.chewing"], some "digestion.oral.swallow_phase"⟩,
  ⟨"digestion.oral.swallow_center", "吞咽中枢", "咽部感受器激活脑干吞咽网络，统一协调呼吸道保护、咽肌收缩和食管入口开放。", 2, 2400, 2400, [170], ["digestion.oral.swallow_phase"], none⟩,
  ⟨"digestion.oral.peristaltic_wave", "食管推进性蠕动", "食团前方食管舒张，后方收缩，形成沿管腔前进的运动波。", 2, 2401, 2401, [170], ["digestion.oral.swallow_phase"], none⟩,
  ⟨"digestion.oral.les", "食管下括约肌", "LES是功能性高压区，静息时限制反流；吞咽时经抑制通路开放，食团通过后恢复张力。", 2, 2402, 2402, [171], ["digestion.oral.swallow_phase"], none⟩,
  ⟨"digestion.oral.les_transmitters", "食管下括约肌递质", "迷走抑制通路中的VIP和NO参与舒张；兴奋性ACh作用有利于恢复括约肌收缩。", 2, 2402, 2402, [171], ["digestion.oral.les"], none⟩,
  ⟨"digestion.gastric.glands", "胃黏膜腺体", "贲门腺和幽门腺以黏液分泌为主，胃底胃体的泌酸腺含壁细胞、主细胞及颈黏液细胞。", 3, 2406, 2406, [171], [], none⟩,
  ⟨"digestion.gastric.cell_product", "胃细胞与分泌产物", "壁细胞提供盐酸和内因子；主细胞提供胃蛋白酶原；表面黏液细胞供给黏液及碳酸氢盐；G、ECL、D细胞分别以胃泌素、组胺、生长抑素为代表产物。", 3, 2406, 2406, [171, 172, 173, 175, 176], ["digestion.gastric.glands"], some "digestion.gastric.cell_product"⟩,
  ⟨"digestion.gastric.juice", "胃液组成", "胃液的代表成分是盐酸、胃蛋白酶原、黏液、内因子以及水和电解质；不同细胞分工决定其组成。", 3, 2408, 2410, [171], ["digestion.gastric.cell_product"], none⟩,
  ⟨"digestion.gastric.basal_acid", "基础胃酸分泌", "空腹无食物刺激仍有基础酸分泌，其水平具有个体差异和日节律，迷走神经张力等参与调节。", 3, 2410, 2418, [171], ["digestion.gastric.juice"], none⟩,
  ⟨"digestion.gastric.acid_transport", "壁细胞泌酸的膜转运", "壁细胞生成H⁺和HCO₃⁻，顶端质子泵使H⁺进入分泌小管，Cl⁻经顶端通道进入腔内，基底侧Cl⁻/HCO₃⁻交换向血侧排出HCO₃⁻。", 3, 2418, 2443, [171, 172], ["digestion.gastric.cell_product"], some "digestion.gastric.acid_transport"⟩,
  ⟨"digestion.gastric.pump_stoich", "质子泵理想交换比例", "教材示意的顶端H⁺/K⁺泵按1:1交换阳离子；每n个H⁺转向腔侧对应n个K⁺入细胞，不代表整细胞净钾流。", 3, 2427, 2439, [172], ["digestion.gastric.acid_transport"], some "digestion.gastric.pump_stoich"⟩,
  ⟨"digestion.gastric.alkaline_tide", "餐后碱潮", "大量泌酸同时使HCO₃⁻经基底膜进入血侧，餐后血液可暂时向碱性方向变化。", 3, 2440, 2443, [172], ["digestion.gastric.acid_transport"], none⟩,
  ⟨"digestion.gastric.hcl_role", "胃酸主要作用", "胃酸提供胃蛋白酶反应环境、促进蛋白变性、防御摄入微生物；进入小肠的酸也是消化液调节信号。", 3, 2444, 2444, [172], ["digestion.gastric.juice"], none⟩,
  ⟨"digestion.gastric.pepsin", "胃蛋白酶原激活", "主细胞分泌无活性胃蛋白酶原，腔内酸促其活化；活化酶又加速同类酶原转化，偏酸环境有利于蛋白水解。", 3, 2445, 2445, [172], ["digestion.gastric.cell_product"], none⟩,
  ⟨"digestion.gastric.intrinsic_factor", "胃内因子的意义", "内因子来自壁细胞，为膳食维生素B12在回肠经特异受体吸收所需的关键结合蛋白。", 3, 2446, 2447, [173], ["digestion.gastric.cell_product"], none⟩,
  ⟨"digestion.gastric.mucus", "胃黏液的保护性", "黏液在胃黏膜表面形成物理保护和润滑层，并减慢腔内氢离子靠近上皮的过程。", 3, 2448, 2452, [173], ["digestion.gastric.cell_product"], none⟩,
  ⟨"digestion.gastric.bicarbonate_barrier", "胃黏液-碳酸氢盐屏障", "上皮分泌的碳酸氢盐滞留于黏液层，与向内扩散的酸发生中和，使靠近上皮的微环境较腔内温和。", 3, 2448, 2456, [173], ["digestion.gastric.mucus"], none⟩,
  ⟨"digestion.gastric.epithelial_barrier", "胃黏膜上皮屏障", "上皮细胞之间的连接限制酸向组织方向反扩散，与黏液-碳酸氢盐保护共同发挥作用。", 3, 2457, 2465, [173, 174], ["digestion.gastric.bicarbonate_barrier"], none⟩,
  ⟨"digestion.gastric.secretion_phase", "消化期胃液分泌三期", "按食物刺激发生部位分为头期、胃期和肠期，教材近似份额分别为30%、60%、10%，三期可有重叠。", 3, 2467, 2474, [174, 175], ["digestion.gastric.juice"], some "digestion.gastric.secretion_phase"⟩,
  ⟨"digestion.gastric.cephalic", "头期泌酸调节", "食物尚未进入胃时，感觉线索与口腔刺激可通过神经反射使胃腺分泌，迷走传出是重要环节。", 3, 2468, 2471, [174, 175], ["digestion.gastric.secretion_phase"], none⟩,
  ⟨"digestion.gastric.gastric_phase", "胃期泌酸调节", "胃扩张同时激活长反射和局部短反射；肽类等化学刺激可促胃泌素释放，使胃液大量分泌。", 3, 2471, 2473, [175], ["digestion.gastric.secretion_phase"], none⟩,
  ⟨"digestion.gastric.intestinal_phase", "肠期泌酸调节", "小肠对食糜的机械和化学感受可通过体液信号轻度促进胃分泌；与此同时也存在肠源性抑制。", 3, 2473, 2473, [175], ["digestion.gastric.secretion_phase"], none⟩,
  ⟨"digestion.gastric.acid_signaling", "促胃酸信号转导", "壁细胞ACh及促胃液素相关信号以Ca²⁺/PLC通路为代表，组胺H2信号以Gs-AC-cAMP-PKA通路为代表，生长抑素起抑制作用。", 3, 2475, 2481, [175, 176, 177], ["digestion.gastric.acid_transport"], some "digestion.gastric.acid_signaling"⟩,
  ⟨"digestion.gastric.vagal_grp", "迷走神经与G细胞", "迷走相关的G细胞促分泌信号由GRP介导；ACh可直接作用壁细胞或经ECL、D细胞间接影响泌酸。", 3, 2475, 2481, [175, 176, 177], ["digestion.gastric.acid_signaling"], none⟩,
  ⟨"digestion.gastric.ecl_histamine", "ECL旁分泌", "ECL细胞受到胃泌素或胆碱能刺激后释放组胺，组胺通过邻近壁细胞的H2受体推动泌酸。", 3, 2475, 2481, [175, 176, 177], ["digestion.gastric.acid_signaling"], none⟩,
  ⟨"digestion.gastric.acid_feedback", "胃酸负反馈", "胃腔酸度增大时可抑制G细胞活动，并借D细胞生长抑素信号进一步降低胃泌素和胃酸。", 3, 2481, 2481, [176, 177], ["digestion.gastric.acid_signaling"], none⟩,
  ⟨"digestion.gastric.enteric_inhibition", "肠源性抑胃", "十二指肠内酸性、脂质及高渗性刺激可通过神经和激素反应减少胃液分泌。", 3, 2481, 2481, [177], ["digestion.gastric.acid_feedback"], none⟩,
  ⟨"digestion.gastric.regional_motor", "胃的运动区域分工", "近端胃主要提供储存与容受功能，远端胃的收缩用于混合研磨和向幽门推进食糜。", 3, 2483, 2487, [177, 178], ["digestion.motility.smooth_muscle"], none⟩,
  ⟨"digestion.gastric.receptive_relaxation", "胃容受性舒张", "吞咽和进食相关反射使近端胃在内容物增加时舒张，容积上升而压力不会相应大幅增高。", 3, 2485, 2486, [177, 178], ["digestion.gastric.regional_motor"], none⟩,
  ⟨"digestion.gastric.grinding", "胃窦蠕动研磨", "胃窦收缩与幽门阻力配合，使较大颗粒被回推、研碎，同时允许合适的内容物进入十二指肠。", 3, 2490, 2491, [178], ["digestion.gastric.regional_motor"], none⟩,
  ⟨"digestion.gastric.emptying", "胃排空的调节方向", "胃扩张的神经反射可增强胃运动，而胃泌素的幽门效应可延迟排空；十二指肠扩张、酸、脂质和高渗信号通常抑制排空。", 3, 2493, 2496, [178], ["digestion.gastric.grinding"], some "digestion.gastric.emptying"⟩,
  ⟨"digestion.gastric.emptying_intermit", "胃排空的间歇性", "胃和十二指肠压差提供推进动力，十二指肠的反馈在食糜进入后暂时抑制胃运动，待内容物处理后解除抑制。", 3, 2496, 2496, [178], ["digestion.gastric.emptying"], none⟩,
  ⟨"digestion.motility.mmc_phase", "消化间期移行性复合运动", "空腹MMC依次表现为静息、不规则活动、规则强收缩和短暂过渡；第三相具有清除残余内容物的作用。", 3, 2498, 2501, [178, 179], ["digestion.gastric.regional_motor"], some "digestion.motility.mmc_phase"⟩,
  ⟨"digestion.motility.mmc_control", "MMC调节与意义", "第三相与胃动素释放相关，静息相可能涉及NO；周期性推进帮助移除前次消化残余和脱落物。", 3, 2501, 2501, [179], ["digestion.motility.mmc_phase"], none⟩,
  ⟨"digestion.gastric.vomiting", "呕吐的生理反射", "多类内脏和感觉刺激可经脑干网络产生呕吐，协调腹壁、膈肌、胃与食管运动；持续呕吐可能扰乱内环境。", 3, 2503, 2503, [179], ["digestion.gastric.regional_motor"], none⟩,
  ⟨"digestion.pancreas.cell_product", "胰腺外分泌细胞分工", "腺泡提供消化酶，导管细胞提供富含碳酸氢盐的分泌液，两部分共同形成胰液。", 4, 2507, 2514, [179, 180], [], some "digestion.pancreas.cell_product"⟩,
  ⟨"digestion.pancreas.bicarbonate", "胰液碳酸氢盐", "碳酸氢盐中和进入十二指肠的胃酸、缓冲局部酸度，为适宜pH下的消化酶作用创造条件。", 4, 2509, 2513, [180], ["digestion.pancreas.cell_product"], none⟩,
  ⟨"digestion.pancreas.amylase", "胰淀粉酶", "胰α淀粉酶把淀粉水解为更短糖链和麦芽糖；进一步的糖水解还需刷状缘相关酶。", 4, 2515, 2515, [180], ["digestion.pancreas.cell_product"], none⟩,
  ⟨"digestion.pancreas.lipase", "胰脂肪酶", "胰脂肪酶作用于甘油三酯，产物以脂肪酸和部分甘油酯等为代表。", 4, 2516, 2516, [180], ["digestion.pancreas.cell_product"], none⟩,
  ⟨"digestion.pancreas.colipase", "辅脂酶的功能", "辅脂酶提高胰脂肪酶在被胆盐覆盖的脂滴界面的有效附着，支持脂质水解。", 4, 2517, 2517, [180], ["digestion.pancreas.lipase"], none⟩,
  ⟨"digestion.pancreas.other_lipolytic", "其他胰脂质水解酶", "胆固醇酯酶与磷脂酶A2分别水解胆固醇酯和相关磷脂。", 4, 2518, 2518, [180], ["digestion.pancreas.cell_product"], none⟩,
  ⟨"digestion.pancreas.protease_activation", "胰蛋白酶原级联活化", "肠激酶使胰蛋白酶原活化；生成的胰蛋白酶既可继续活化其酶原，也可活化糜蛋白酶原和羧基肽酶原。", 4, 2519, 2520, [180], ["digestion.pancreas.cell_product"], some "digestion.pancreas.protease_activation"⟩,
  ⟨"digestion.enzymes.substrate", "胰消化酶与底物", "多种胰酶分别处理淀粉、甘油三酯、蛋白质肽链、胆固醇酯和磷脂；选择性底物关系不能相互替换。", 4, 2515, 2520, [180], ["digestion.pancreas.protease_activation"], some "digestion.enzymes.substrate"⟩,
  ⟨"digestion.pancreas.carboxypeptidase", "羧基肽酶", "羧基肽酶从肽链具有自由羧基的一端逐步水解释放氨基酸。", 4, 2520, 2520, [180], ["digestion.enzymes.substrate"], none⟩,
  ⟨"digestion.pancreas.autodigestion", "胰酶异常激活", "无活性蛋白酶原按正常路径进入肠腔再活化，有助于避免胰腺组织内的蛋白水解；异常提前活化可造成自身损伤。", 4, 2521, 2522, [180], ["digestion.pancreas.protease_activation"], none⟩,
  ⟨"digestion.pancreas.secretion_control", "胰液分泌的三类调节", "促胰液素主要促进水和HCO₃⁻分泌，CCK主要促进消化酶分泌，迷走兴奋引起的胰液也偏富酶；这些信号具有协同。", 4, 2524, 2533, [180, 181], ["digestion.pancreas.cell_product"], some "digestion.pancreas.secretion_control"⟩,
  ⟨"digestion.pancreas.secretin_trigger", "十二指肠泌酸反馈与胰液", "胃排入小肠的酸性食糜尤其能触发上段小肠S细胞释放促胰液素，形成应对酸负荷的碱性分泌反应。", 4, 2529, 2531, [181], ["digestion.pancreas.secretion_control"], none⟩,
  ⟨"digestion.pancreas.synergy", "胰腺分泌协同", "促胰液素和CCK主要依靠不同的细胞内信号通路，两者及迷走神经之间可以相互加强分泌响应。", 4, 2532, 2533, [181], ["digestion.pancreas.secretion_control"], none⟩,
  ⟨"digestion.bile.production", "胆汁形成与储存", "肝细胞持续形成胆汁，消化间期相当部分流入胆囊储存；进食后胆囊排放胆汁至十二指肠。", 4, 2534, 2536, [181], [], none⟩,
  ⟨"digestion.bile.composition", "胆汁的主要成分", "胆汁含胆盐、胆色素、磷脂、胆固醇及水和电解质；主要依靠物理化学性质帮助脂质处理，并非胰酶样水解液。", 4, 2537, 2544, [181, 182], ["digestion.bile.production"], none⟩,
  ⟨"digestion.bile.emulsification", "胆汁乳化脂质", "胆汁的两亲性组分使脂质形成较细小的分散脂滴，增大脂肪酶可作用的界面。", 4, 2545, 2546, [182], ["digestion.bile.composition"], none⟩,
  ⟨"digestion.bile.micelles", "胆盐混合微胶粒", "脂质消化产物进入胆盐形成的混合微胶粒，较易穿过黏膜前静水层，促进脂质与脂溶性维生素吸收。", 4, 2547, 2547, [182], ["digestion.bile.emulsification"], none⟩,
  ⟨"digestion.bile.recirculation", "胆盐肠肝循环", "肝分泌的胆盐进入小肠，多数在回肠重新吸收，经门静脉返回肝脏并进入下一轮胆汁分泌。", 4, 2548, 2548, [182], ["digestion.bile.micelles"], some "digestion.bile.recirculation"⟩,
  ⟨"digestion.bile.choleretic", "胆盐的利胆效应", "经回肠吸收返回肝脏的胆盐还能促进肝胆汁分泌；不等于增加新生胆汁酸。", 4, 2548, 2548, [182], ["digestion.bile.recirculation"], none⟩,
  ⟨"digestion.bile.regulation", "胆汁分泌与排出的调节", "促胰液素增加碱性胆汁组分；CCK对胆囊收缩和壶腹括约肌松弛的协调有利于胆汁排出。", 4, 2550, 2561, [182, 183], ["digestion.bile.production"], none⟩,
  ⟨"digestion.bile.gallbladder", "胆囊浓缩胆汁", "胆囊的储存与吸收功能使胆汁浓缩；胆囊收缩后将储存胆汁输出。", 4, 2563, 2563, [183], ["digestion.bile.production"], none⟩,
  ⟨"digestion.intestinal.juice", "小肠液与黏膜分泌", "小肠分泌液参与稀释润滑和保护；刷状缘相关酶负责若干末端消化步骤而不等同游离腔内胰酶。", 4, 2565, 2569, [183], ["digestion.overview.secretions"], none⟩,
  ⟨"digestion.motility.small_intestine", "小肠运动主要形式", "小肠基础张力支持运动，分节运动以混合与黏膜接触为主，蠕动负责推进，空腹MMC参与清除内容物。", 4, 2572, 2578, [183, 184], ["digestion.motility.mmc_phase"], some "digestion.motility.small_intestine"⟩,
  ⟨"digestion.motility.segmentation", "分节运动的意义", "相邻环行肌段交替收缩和舒张，反复混合食糜并增加与黏膜接触，通常远距离推进作用有限。", 4, 2572, 2577, [183, 184], ["digestion.motility.small_intestine"], none⟩,
  ⟨"digestion.motility.peristalsis", "小肠蠕动推进", "蠕动主要将食糜送到新的肠段再混合；特定情况下快速推进波或局部逆向运动也可出现。", 4, 2577, 2578, [184], ["digestion.motility.small_intestine"], none⟩,
  ⟨"digestion.motility.intestinal_regulation", "小肠运动调节", "腔内容物刺激通过肠壁局部反射加强运动，副交感总体促运动，交感总体抑制，体液信号也参与。", 4, 2580, 2581, [184], ["digestion.motility.small_intestine"], none⟩,
  ⟨"digestion.motility.ileocecal", "回盲括约肌", "回盲交界维持一定张力以限制过快排入大肠及反流；胃回肠反射及推进波有利于回肠内容物通过，盲肠扩张可加强阻力。", 4, 2582, 2583, [184], ["digestion.motility.small_intestine"], none⟩,
  ⟨"digestion.liver.portal", "肝脏双重血供", "肝脏接受门静脉的含吸收物质血液及肝动脉供血，血液在肝内交换后进入肝静脉。", 5, 2585, 2591, [184, 185], [], none⟩,
  ⟨"digestion.liver.bile_synthesis", "肝脏胆汁酸合成", "胆汁酸由肝脏合成，肠肝回收减少时可通过反馈增加合成以补偿损失。", 5, 2592, 2594, [185], ["digestion.bile.recirculation"], none⟩,
  ⟨"digestion.liver.carbohydrate", "肝脏糖代谢", "肝细胞把吸收的单糖用于糖原合成等过程，需要时糖原分解等途径参与维持血糖。", 5, 2595, 2596, [185], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.protein", "肝脏蛋白质代谢", "肝脏处理门静脉氨基酸、合成多数血浆蛋白，含氮代谢与尿素生成相联系。", 5, 2596, 2596, [185], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.lipid", "肝脏脂质代谢", "肝细胞参与脂质合成、分解及转运物质形成，连接消化道营养吸收与全身代谢。", 5, 2596, 2596, [185], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.detoxification", "肝脏物质转化和清除", "肝脏通过化学转化、结合、胆汁排出及细胞清除等过程处理内外源物质；氨转化为尿素是典型代谢实例。", 5, 2597, 2599, [185, 186], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.kupffer", "肝脏免疫防御", "肝窦相关的库普弗细胞能吞噬进入肝脏的颗粒、微生物等成分，肝脏亦参与免疫调节。", 5, 2599, 2601, [186], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.coagulation", "肝脏凝血因子合成", "肝细胞是多种凝血因子的主要合成场所，合成能力下降可影响凝血。", 5, 2603, 2603, [186], ["digestion.liver.protein"], none⟩,
  ⟨"digestion.liver.reserve", "肝功能储备和再生", "肝脏有较大功能储备和再生能力，具体程度受损伤范围、宿主状态等影响，不能将实验数据直接作临床界限。", 5, 2604, 2606, [186], ["digestion.liver.portal"], none⟩,
  ⟨"digestion.liver.dysfunction", "肝功能受损的生理联系", "肝实质损害可同时影响合成代谢、胆汁处理及清除功能，因而可能出现蛋白、凝血和胆红素稳态异常。", 5, 2607, 2608, [186], ["digestion.liver.protein", "digestion.liver.coagulation", "digestion.liver.detoxification"], none⟩,
  ⟨"digestion.colon.primary", "大肠的主要功能", "大肠继续吸收水和无机盐，储存和加工残余物形成粪便，并参与黏膜免疫。", 6, 2611, 2611, [186], [], none⟩,
  ⟨"digestion.colon.secretion", "大肠液", "大肠腺体分泌的黏液及碱性组分帮助保护黏膜并润滑内容物，远非主要营养消化液。", 6, 2613, 2616, [186], ["digestion.colon.primary"], none⟩,
  ⟨"digestion.motility.colon", "结肠的运动形式", "袋状往返以局部混合为主，分节和多袋推进转运相邻肠段内容物，集团蠕动可进行较远距离推进。", 6, 2618, 2620, [187], ["digestion.colon.primary"], some "digestion.motility.colon"⟩,
  ⟨"digestion.colon.defecation", "排便反射", "直肠充盈激活腰骶反射及大脑便意；排便时结直肠收缩、内外括约肌协调活动，外括约肌受随意控制。", 6, 2621, 2622, [187], ["digestion.motility.colon"], none⟩,
  ⟨"digestion.colon.microbial_metabolism", "大肠菌群代谢", "微生物利用未被吸收的底物产生有机酸、气体及含氮代谢物等；部分产物可被宿主吸收。", 6, 2623, 2624, [187], ["digestion.colon.primary"], none⟩,
  ⟨"digestion.colon.vitamins", "菌群和维生素", "肠内微生物能合成某些维生素，宿主可利用其中可吸收的部分。", 6, 2624, 2624, [187], ["digestion.colon.microbial_metabolism"], none⟩,
  ⟨"digestion.colon.fiber", "纤维与大肠功能", "不被人体酶充分消化的膳食纤维可影响内容物容积、保水、转运和大肠微生物代谢。", 6, 2625, 2626, [187, 188], ["digestion.colon.microbial_metabolism"], none⟩,
  ⟨"digestion.absorption.site", "主要吸收部位", "多数营养成分在小肠吸收，环形皱襞、绒毛和微绒毛扩展有效接触面积；血管、淋巴与相对缓慢停留支持吸收。", 7, 2628, 2640, [188, 189], ["digestion.overview.absorption"], none⟩,
  ⟨"digestion.absorption.water_balance", "小肠水量收支", "在同一稳态区间内，摄入水与进入腔内的消化液总量减去流向大肠的水量，给出小肠整体净吸收；不等同单向跨膜通量。", 7, 2642, 2642, [189], ["digestion.absorption.site"], some "digestion.absorption.water_balance"⟩,
  ⟨"digestion.absorption.osmosis", "水吸收的动力", "水随溶质转运形成的渗透梯度被动移动；肠腔高渗时亦可发生从血侧向肠腔的水流。", 7, 2642, 2642, [189], ["digestion.absorption.water_balance"], none⟩,
  ⟨"digestion.absorption.sodium", "钠吸收的能量基础", "基底侧Na⁺/K⁺泵维持低胞内钠，为顶端钠进入和钠耦联营养物质转运提供驱动力。", 7, 2645, 2657, [189, 190], ["digestion.absorption.site"], none⟩,
  ⟨"digestion.absorption.sodium_coupling", "钠的多种入胞途径", "小肠利用钠与有机溶质的同向转运，以及与氢离子交换等机制吸收钠，不同区段贡献不同。", 7, 2645, 2657, [189, 190], ["digestion.absorption.sodium"], none⟩,
  ⟨"digestion.absorption.iron_valence", "非血红素铁的形态", "无机铁吸收受溶解与氧化还原状态影响；二价铁利于DMT1转运，酸性环境和还原条件可有助于这一过程。", 7, 2658, 2664, [190], ["digestion.absorption.site"], none⟩,
  ⟨"digestion.absorption.iron_transport", "铁的跨膜和储存", "非血红素铁的典型通路为刷状缘DMT1入胞、基底侧FPN1输出；部分铁在细胞内以铁蛋白形式暂存。", 7, 2665, 2671, [190], ["digestion.absorption.iron_valence"], some "digestion.absorption.iron_transport"⟩,
  ⟨"digestion.absorption.iron_epithelial_loss", "肠上皮铁的去向", "暂存在上皮内的铁可后来转出，未转出的铁可能随上皮更新脱落而丢失。", 7, 2670, 2671, [190], ["digestion.absorption.iron_transport"], none⟩,
  ⟨"digestion.absorption.calcium_routes", "钙吸收的两种路径", "十二指肠是主动跨细胞钙吸收的主要部位；其他小肠区段也可通过细胞旁路径被动吸收钙。", 7, 2682, 2686, [190], ["digestion.absorption.site"], none⟩,
  ⟨"digestion.absorption.calcium_transport", "钙跨上皮主动吸收", "钙由顶端通道进入细胞，胞内结合蛋白有助于转运并缓冲游离钙，基底膜钙泵和钠钙交换体使钙到达血侧。", 7, 2686, 2696, [190], ["digestion.absorption.calcium_routes"], some "digestion.absorption.calcium_transport"⟩,
  ⟨"digestion.absorption.calcitriol", "活性维生素D调节钙吸收", "活性维生素D通过基因表达调节跨细胞钙吸收所需蛋白的合成，促进钙吸收能力。", 7, 2672, 2680, [190], ["digestion.absorption.calcium_transport"], none⟩,
  ⟨"digestion.absorption.chloride", "氯和碳酸氢盐吸收", "腔内离子交换和钠盐转运等过程影响氯以及碳酸氢盐的净转移，不同肠段存在差异。", 7, 2697, 2698, [190], ["digestion.absorption.sodium"], none⟩,
  ⟨"digestion.absorption.sugar_transport", "葡萄糖和半乳糖吸收", "葡萄糖和半乳糖经顶端SGLT1利用钠梯度共同入胞，向血侧的输出主要依赖GLUT2易化扩散。", 7, 2700, 2706, [190, 191], ["digestion.absorption.sodium"], some "digestion.absorption.sugar_transport"⟩,
  ⟨"digestion.absorption.sglt1_stoich", "SGLT1钠糖耦联比例", "教材描述一次理想SGLT1耦联转运包含两个Na⁺和一个葡萄糖或半乳糖分子；钠梯度而非糖转运体直接水解ATP提供驱动力。", 7, 2702, 2706, [191], ["digestion.absorption.sugar_transport"], some "digestion.absorption.sglt1_stoich"⟩,
  ⟨"digestion.absorption.sugar_speed", "单糖吸收差异", "不同糖的吸收速率受载体选择性影响；教材列出的己糖吸收快慢不应推导成所有单糖均使用钠糖耦联。", 7, 2700, 2706, [190, 191], ["digestion.absorption.sugar_transport"], none⟩,
  ⟨"digestion.absorption.amino_transport", "氨基酸与短肽的吸收", "氨基酸可通过继发性主动转运入胞；二肽三肽也可经独立载体进入，常在胞内水解后以氨基酸形式去往门静脉。", 7, 2708, 2708, [191], ["digestion.absorption.site"], some "digestion.absorption.amino_transport"⟩,
  ⟨"digestion.absorption.amino_carriers", "氨基酸转运分类", "刷状缘存在对不同电荷类型氨基酸具有选择性的转运系统，速率因底物和载体而异。", 7, 2708, 2708, [191], ["digestion.absorption.amino_transport"], none⟩,
  ⟨"digestion.absorption.intact_protein", "少量完整蛋白跨上皮", "大部分蛋白质需消化后才吸收；少量保留抗原性的蛋白成分可能跨越肠黏膜，营养贡献通常很小。", 7, 2708, 2708, [191], ["digestion.absorption.amino_transport"], none⟩,
  ⟨"digestion.absorption.lipid_micelle", "脂质消化产物入胞", "胆盐微胶粒将脂肪酸、一酰甘油和胆固醇等交付到上皮表面，脂质从胶粒释放后进入细胞。", 7, 2710, 2710, [191], ["digestion.bile.micelles"], none⟩,
  ⟨"digestion.absorption.lipid_route", "不同脂肪酸链长的主要吸收路线", "长链来源的脂质多重新合成甘油三酯并装入乳糜微粒，经淋巴转运；中短链来源的消化产物更多直接进入血侧。", 7, 2710, 2712, [191, 192], ["digestion.absorption.lipid_micelle"], some "digestion.absorption.lipid_route"⟩,
  ⟨"digestion.absorption.chylomicron", "乳糜微粒形成", "长链脂质经内质网重新酯化，装配成乳糜微粒，经高尔基体与胞吐进入间质，继而到达淋巴管。", 7, 2710, 2711, [191], ["digestion.absorption.lipid_route"], none⟩,
  ⟨"digestion.absorption.cholesterol", "胆固醇吸收", "酯化胆固醇需先水解，游离胆固醇通过胶粒抵达上皮，吸收后不少被再酯化并参与乳糜微粒组装。", 7, 2713, 2714, [192], ["digestion.absorption.lipid_route"], none⟩,
  ⟨"digestion.absorption.cholesterol_factors", "胆固醇吸收的影响因素", "胆盐胶粒形成、底物竞争及载脂蛋白合成都可影响吸收效率，摄入量与吸收量之间并非简单线性关系。", 7, 2715, 2715, [192], ["digestion.absorption.cholesterol"], none⟩,
  ⟨"digestion.absorption.vitamins", "维生素吸收概览", "多数维生素主要在小肠上段吸收，水溶性维生素有各自转运机制；脂溶性A、D、E、K借助脂质消化吸收过程。", 7, 2717, 2721, [192, 193], ["digestion.absorption.lipid_micelle"], none⟩,
  ⟨"digestion.absorption.b12", "维生素B12的吸收过程", "食物结合B12在胃内释放后先与R蛋白结合，小肠中胰蛋白酶帮助解除该结合，随后B12转与内因子结合并由回肠顶端受体摄取。", 7, 2717, 2721, [192, 193], ["digestion.gastric.intrinsic_factor", "digestion.pancreas.protease_activation"], some "digestion.absorption.b12"⟩,
  ⟨"digestion.absorption.b12_dependency", "B12吸收与胃胰回肠联系", "B12的典型食物吸收途径连接胃酸与蛋白消化、壁细胞内因子、胰酶以及回肠受体，任何关键环节受损均可能降低吸收。", 7, 2719, 2721, [192, 193], ["digestion.absorption.b12"], none⟩,
  ⟨"digestion.absorption.colon", "大肠继发吸收", "进入结肠的剩余水盐可继续被吸收，离子转运形成渗透动力，影响最终粪便含水。", 7, 2723, 2725, [193], ["digestion.colon.primary", "digestion.absorption.osmosis"], none⟩,
  ⟨"digestion.microbiota.definition", "肠道微生态", "消化道微生物与局部微环境相互作用，形成具有部位差异的共生生态系统。", 8, 2729, 2731, [193], [], none⟩,
  ⟨"digestion.microbiota.roles", "肠道微生态生理作用", "微生物参与底物代谢、维生素合成、免疫发育、上皮维护及竞争性定植，并通过多种信号与远端器官联系。", 8, 2732, 2733, [193], ["digestion.microbiota.definition"], none⟩,
  ⟨"digestion.barrier.component", "肠屏障的四类组成", "常用分类中，生物屏障以共生菌为基础，化学屏障以黏液等分泌物为基础，机械屏障以连续上皮及细胞连接为基础，免疫屏障以肠相关免疫组织及效应成分为基础。", 8, 2736, 2741, [194], ["digestion.microbiota.definition"], some "digestion.barrier.component"⟩,
  ⟨"digestion.barrier.biological", "生物屏障", "共生菌通过竞争生态位、改变局部化学环境和影响免疫等方式限制病原体定植。", 8, 2738, 2738, [194], ["digestion.barrier.component"], none⟩,
  ⟨"digestion.barrier.chemical", "化学屏障", "杯状细胞分泌的黏液与消化液及微生物来源的抑菌物质形成化学防御环境，并限制病原与上皮直接接触。", 8, 2739, 2739, [194], ["digestion.barrier.component"], none⟩,
  ⟨"digestion.barrier.mechanical", "机械屏障", "完整上皮及细胞间连接限制大分子、毒素和微生物跨越黏膜，是选择性通透的重要结构。", 8, 2740, 2740, [194], ["digestion.barrier.component"], none⟩,
  ⟨"digestion.barrier.immune", "免疫屏障", "肠道相关淋巴组织、分散免疫细胞和分泌性免疫成分共同参与抗原识别、防御及免疫调控。", 8, 2741, 2741, [194], ["digestion.barrier.component"], none⟩,
  ⟨"digestion.barrier.cooperation", "肠屏障各组分协作", "四类经典屏障相互支持；教材另提示血管屏障。屏障完整兼顾营养物质跨膜与限制有害微生物成分通过。", 8, 2736, 2736, [194], ["digestion.barrier.component"], none⟩,
  ⟨"digestion.barrier.translocation", "屏障受损与细菌移位", "严重应激可伤害绒毛上皮并提升通透性，使微生物和其产物更易跨越黏膜，从而进一步加剧炎症及屏障损害。", 8, 2744, 2745, [194], ["digestion.barrier.mechanical", "digestion.barrier.immune"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 30000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 30000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6,7,8] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 30000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 8 ∧ 2307 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 2755) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (165 ≤ p ∧ p ≤ 195))) = true := by
  decide

set_option maxRecDepth 30000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 140 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 28 := by decide

end DigestionCatalog
