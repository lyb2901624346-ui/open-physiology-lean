import Std

namespace ReproductionCatalog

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
  ⟨"reproduction.male.testis_cells", "睾丸的主要细胞分工", "曲细精管中的生精细胞经历精子发生，支持细胞协调支持环境；间质Leydig细胞主要合成睾酮。", 1, 5231, 5235, [383, 384, 385], [], some "reproduction.male.testis_cells"⟩,
  ⟨"reproduction.male.spermatogenesis_stage", "生精的代表阶段与下一产物", "精原细胞经增殖及分化进入初级精母细胞阶段；两次减数分裂形成单倍体精子细胞；精子形成是形态分化而非另一次减数分裂。", 1, 5236, 5240, [383, 384], ["reproduction.male.testis_cells"], some "reproduction.male.spermatogenesis_stage"⟩,
  ⟨"reproduction.male.meiosis_state", "生精细胞倍性和DNA含量", "n表示染色体组数，C表示单倍组DNA量。已完成复制的初级精母细胞为2n4C；第一次减数分裂后为n2C；第二次后为n1C。", 1, 5236, 5239, [383, 384], ["reproduction.male.spermatogenesis_stage"], some "reproduction.male.meiosis_state"⟩,
  ⟨"reproduction.male.meiosis_yield", "理想生精减数分裂产物计数", "给定全部完成两次减数分裂且无细胞丢失的初级精母细胞数，理论上形成每个2个次级精母细胞及4个精子细胞。", 1, 5238, 5238, [384], ["reproduction.male.meiosis_state"], some "reproduction.male.meiosis_yield"⟩,
  ⟨"reproduction.male.sertoli_function", "支持细胞的多层次功能", "支持细胞形成关键紧密连接、保护和营养生精细胞，并分泌ABP、抑制素等参与微环境及内分泌反馈。", 1, 5243, 5245, [384, 385], ["reproduction.male.testis_cells"], some "reproduction.male.sertoli_function"⟩,
  ⟨"reproduction.male.sperm_maturation", "睾丸、附睾与获能的区别", "睾丸完成精子形态分化，附睾支持精子成熟与储存；受精能力所需的获能是后续功能改变，不能把附睾成熟视为获能已完成。", 1, 5239, 5242, [384, 393], ["reproduction.male.spermatogenesis_stage"], some "reproduction.male.sperm_maturation"⟩,
  ⟨"reproduction.male.androgen_conversion", "雄激素的代表转化", "胆固醇经多步酶促转化生成雄激素；睾酮可经5α还原酶形成双氢睾酮，也可经芳香化酶形成雌二醇。", 1, 5245, 5255, [385], ["reproduction.male.testis_cells"], some "reproduction.male.androgen_conversion"⟩,
  ⟨"reproduction.male.androgen_receptor", "雄激素受体经典作用", "雄激素与细胞内AR结合可调节基因表达；也有非基因组作用。受体表达、局部代谢及年龄阶段塑造组织响应。", 1, 5247, 5255, [385], ["reproduction.male.androgen_conversion"], some "reproduction.male.androgen_receptor"⟩,
  ⟨"reproduction.male.hpg_forward", "男性性腺轴的主要靶细胞", "脉冲GnRH促进垂体促性腺激素输出；FSH主要作用于支持细胞，LH主要作用于间质细胞以支持睾酮合成。", 1, 5257, 5263, [386], ["reproduction.male.testis_cells", "reproduction.male.sertoli_function"], some "reproduction.male.hpg_forward"⟩,
  ⟨"reproduction.male.hpg_feedback", "睾酮与抑制素反馈", "睾酮相关信号对下丘脑和垂体反馈抑制，支持细胞抑制素对FSH具有较选择性抑制，不能将所有促性腺激素等同调节。", 1, 5264, 5267, [386], ["reproduction.male.hpg_forward"], some "reproduction.male.hpg_feedback"⟩,
  ⟨"reproduction.female.oocyte_stage", "卵母细胞发育的停滞与转换", "初级卵母细胞长期停留于减数第一次分裂前期；排卵相关成熟完成I，次级卵母细胞停在II中期；若发生受精相关激活则完成II。", 2, 5273, 5277, [386, 387, 388], [], some "reproduction.female.oocyte_stage"⟩,
  ⟨"reproduction.female.oocyte_meiosis_state", "卵母细胞倍性及DNA量", "复制后的初级卵母细胞为2n4C；减数I后次级卵母细胞为n2C；正常完成减数II后的卵细胞核为n1C。", 2, 5273, 5273, [386, 387, 393], ["reproduction.female.oocyte_stage"], some "reproduction.female.oocyte_meiosis_state"⟩,
  ⟨"reproduction.female.oocyte_yield", "理想卵发生的功能性产物计数", "每个完全完成减数分裂的初级卵母细胞理论上只形成一个主要功能性卵细胞核，另有极体；不假定全部极体继续分裂或存活。", 2, 5273, 5273, [386, 387], ["reproduction.female.oocyte_meiosis_state"], some "reproduction.female.oocyte_yield"⟩,
  ⟨"reproduction.female.follicle_stage", "卵泡的主要发育阶段", "原始卵泡由卵母细胞和单层前颗粒细胞组成；发育中颗粒细胞增殖、透明带和卵泡腔等结构形成，成熟卵泡有较发达的腔及卵丘。", 2, 5274, 5276, [387, 388], ["reproduction.female.oocyte_stage"], some "reproduction.female.follicle_stage"⟩,
  ⟨"reproduction.female.follicle_regulation", "卵泡生长的阶段性依赖", "早期生长主要由局部机制支持，随后对促性腺激素依赖增强；周期募集后竞争性选择优势卵泡，其余可走向闭锁。", 2, 5275, 5279, [387, 388], ["reproduction.female.follicle_stage"], some "reproduction.female.follicle_regulation"⟩,
  ⟨"reproduction.female.two_cell", "卵巢双细胞双促性腺激素机制", "典型卵泡中LH促进内膜细胞产生雄激素前体，FSH促进颗粒细胞芳香化酶相关活动，将来自内膜的雄激素转成雌激素。", 2, 5281, 5286, [388, 389], ["reproduction.female.follicle_stage"], some "reproduction.female.two_cell"⟩,
  ⟨"reproduction.female.ovarian_structure", "卵泡、黄体、白体的功能区别", "卵泡在生长中分泌雌激素；排卵后LH相关黄体化形成暂时内分泌结构，通常以孕酮输出突出；退化后的白体为纤维性残余。", 2, 5277, 5281, [387, 388], ["reproduction.female.follicle_stage"], some "reproduction.female.ovarian_structure"⟩,
  ⟨"reproduction.female.ovulation_trigger", "排卵触发的经典反馈链", "成熟优势卵泡相关的持续高雌二醇信号，在适宜周期背景下形成正反馈，引发LH峰，继而参与卵泡破裂和黄体化。", 2, 5277, 5278, [388, 391, 392], ["reproduction.female.two_cell", "reproduction.female.ovarian_structure"], some "reproduction.female.ovulation_trigger"⟩,
  ⟨"reproduction.female.hormonal_effect", "雌激素与孕激素的代表靶效应", "雌激素支持内膜增生等生殖组织效应；排卵后孕酮与已受雌激素作用的内膜相互配合，促进分泌期改变。", 2, 5288, 5291, [389, 390], [], some "reproduction.female.hormonal_effect"⟩,
  ⟨"reproduction.female.endometrial_phase", "子宫内膜周期三期", "子宫内膜随卵巢信号发生功能层脱落、雌激素相关修复增生及孕酮相关分泌分化；日期因人而异，模型仅按阶段。", 2, 5292, 5300, [390, 391], ["reproduction.female.hormonal_effect"], some "reproduction.female.endometrial_phase"⟩,
  ⟨"reproduction.female.cycle_correspondence", "卵巢周期与内膜改变的对应", "典型自然排卵周期中，早卵泡期与月经期重叠，后续卵泡期与内膜增生相联系，黄体期主要对应内膜分泌改变。", 2, 5295, 5311, [390, 391, 392], ["reproduction.female.endometrial_phase"], some "reproduction.female.cycle_correspondence"⟩,
  ⟨"reproduction.female.hpg_feedback", "卵巢激素反馈的条件差异", "多数周期背景中雌孕信号对上游有负反馈；特定排卵前持续高雌二醇信号具有正反馈效应；抑制素偏向抑制FSH。", 2, 5302, 5303, [390, 391, 392], ["reproduction.female.ovulation_trigger"], some "reproduction.female.hpg_feedback"⟩,
  ⟨"reproduction.female.gnrh_pattern", "GnRH脉冲与持续受体刺激的区别", "脉冲性GnRH支持垂体促性腺激素分泌，而持续性受体刺激可出现反应下降；模型不包含任何药物或刺激参数。", 2, 5301, 5303, [390, 391], [], some "reproduction.female.gnrh_pattern"⟩,
  ⟨"reproduction.female.luteal_outcome", "黄体的维持与退化", "未建立妊娠相关维持信号时，黄体可退化，类固醇支持下降；妊娠早期胚胎相关hCG信号可支持妊娠黄体延续。", 2, 5278, 5278, [388, 392], ["reproduction.female.ovarian_structure"], some "reproduction.female.luteal_outcome"⟩,
  ⟨"reproduction.female.ovarian_aging", "卵巢衰退后的反馈变化", "卵泡池及卵巢反应随年龄改变，可使排卵周期及激素输出不稳定；反馈减少时促性腺激素趋于增高。", 2, 5314, 5317, [392], ["reproduction.female.hpg_feedback"], some "reproduction.female.ovarian_aging"⟩,
  ⟨"reproduction.pregnancy.fertilization_stage", "受精相关的主要细胞事件", "具获能条件的精子与卵周结构发生相互作用；顶体相关改变与穿越、配子膜融合之后，卵激活与皮质颗粒反应及第二次减数分裂相联。", 3, 5323, 5331, [393], ["reproduction.male.sperm_maturation", "reproduction.female.oocyte_stage"], some "reproduction.pregnancy.fertilization_stage"⟩,
  ⟨"reproduction.pregnancy.chromosomes", "理想同倍性配子贡献的染色体计数", "在教材典型同倍性配子融合的抽象模型中，各贡献n条染色体，合子在复制前总数为2n；正常人类示意n=23，得到46。", 3, 5331, 5331, [393], ["reproduction.female.oocyte_meiosis_state", "reproduction.male.meiosis_state"], some "reproduction.pregnancy.chromosomes"⟩,
  ⟨"reproduction.pregnancy.preimplantation", "植入前胚胎的代表阶段", "受精后早期胚胎经卵裂形成细胞团，进一步形成具有不同细胞群和腔结构的胚泡；进入植入过程需具相应发育状态。", 3, 5332, 5337, [393, 394], [], some "reproduction.pregnancy.preimplantation"⟩,
  ⟨"reproduction.pregnancy.implantation_sync", "着床的两方面准备条件", "成功着床需要胚泡发育和母体内膜适宜状态相互协调。仅满足其中任一条件不够；两者均准备也不保证成功。", 3, 5333, 5336, [393, 394], ["reproduction.pregnancy.preimplantation"], some "reproduction.pregnancy.implantation_sync"⟩,
  ⟨"reproduction.pregnancy.implantation_stage", "胚泡植入的三阶段", "教材将植入分为胚泡定位/靠近、黏附、侵入内膜等环节；滋养层分化参与后续胎盘建立。", 3, 5337, 5340, [394], ["reproduction.pregnancy.implantation_sync"], some "reproduction.pregnancy.implantation_stage"⟩,
  ⟨"reproduction.pregnancy.luteal_placental_shift", "妊娠早期黄体到胎盘支持", "妊娠早期滋养层相关hCG支持黄体分泌，随胎盘内分泌功能建立，胎盘成为重要孕激素来源，支持妊娠环境。", 3, 5341, 5345, [394, 395], ["reproduction.female.luteal_outcome"], some "reproduction.pregnancy.luteal_placental_shift"⟩,
  ⟨"reproduction.pregnancy.placental_exchange", "胎盘物质交换的代表方式", "母体与胎儿血液循环通常彼此分开，通过胎盘组织实现选择性交换；气体主要扩散，葡萄糖和氨基酸涉及相应转运系统。", 3, 5346, 5348, [395], [], some "reproduction.pregnancy.placental_exchange"⟩,
  ⟨"reproduction.pregnancy.placental_hormone", "胎盘主要内分泌信号", "胎盘具有重要内分泌功能。hCG参与早黄体支持；hPL参与母胎代谢相关调节；孕酮支持子宫低兴奋性；雌激素参与妊娠组织适应。", 3, 5348, 5349, [395], ["reproduction.pregnancy.luteal_placental_shift"], some "reproduction.pregnancy.placental_hormone"⟩,
  ⟨"reproduction.pregnancy.maternal_adaptation", "妊娠期母体系统的典型适应", "妊娠中多系统调整支持母胎需求；常见趋势包括循环血容量与心输出量增加、血浆增量相对红细胞更明显及通气增强。", 3, 5350, 5355, [396], [], some "reproduction.pregnancy.maternal_adaptation"⟩,
  ⟨"reproduction.pregnancy.uterine_phase", "妊娠至产后的子宫活动分期", "教材示意子宫由妊娠静息转入分娩前激活、分娩期收缩及产后复原，反映组织兴奋性及信号网络动态。", 3, 5357, 5361, [396], [], some "reproduction.pregnancy.uterine_phase"⟩,
  ⟨"reproduction.pregnancy.labor_feedback", "分娩时缩宫素相关正反馈", "生理分娩相关宫颈等感觉传入可促进OT释放，子宫收缩又影响机械反馈，形成代表性正反馈环节；并非唯一分娩启动机制。", 3, 5362, 5365, [397], ["reproduction.pregnancy.uterine_phase"], some "reproduction.pregnancy.labor_feedback"⟩,
  ⟨"reproduction.pregnancy.labor_regulation", "分娩启动的多因素机制", "人类分娩启动涉及胎儿、胎盘和母体共同变化，子宫对孕酮信号的功能性反应改变及收缩相关信号增强是重要概念。", 3, 5364, 5365, [397], ["reproduction.pregnancy.uterine_phase", "reproduction.pregnancy.labor_feedback"], some "reproduction.pregnancy.labor_regulation"⟩,
  ⟨"reproduction.sexual.maturation_axis", "青春期性腺轴的启动", "青春期相关中枢成熟及脉冲GnRH活动增强调节促性腺激素和性腺输出，生殖成熟依遗传、环境、内分泌等多因素。", 4, 5375, 5377, [397, 398], [], some "reproduction.sexual.maturation_axis"⟩,
  ⟨"reproduction.sexual.autonomic_reflex", "生殖器官血流和运动的神经调节", "一般生理学中，副交感及局部NO等参与勃起组织血管舒张；交感参与移精，排射还需要相应躯体运动神经。", 4, 5382, 5383, [398], [], some "reproduction.sexual.autonomic_reflex"⟩,
  ⟨"reproduction.sexual.contraception_mechanism", "避孕的抽象生理机制分类", "教材按控制生殖环节概括避孕。机制分类可区分配子接触受阻、部分激素方法的排卵抑制、配子运输受阻等；具体方法作用可能重叠。", 4, 5395, 5396, [399], [], some "reproduction.sexual.contraception_mechanism"⟩,
  ⟨"reproduction.male.reproductive_functions", "男性生殖系统的主要功能", "睾丸产生精子并分泌性激素，其他生殖器官参与精子成熟、转运与提供分泌环境。", 1, 5230, 5232, [383], ["reproduction.male.testis_cells"], none⟩,
  ⟨"reproduction.male.seminiferous_structure", "曲细精管的结构组织", "曲细精管上皮内不同阶段的生精细胞与支持细胞相联，周围有基底膜和间质结构。", 1, 5232, 5235, [383], ["reproduction.male.testis_cells"], none⟩,
  ⟨"reproduction.male.stem_self_renewal", "精原细胞的增殖与分化", "生精谱系中一部分细胞维持增殖能力，另一部分进入分化轨道和随后减数分裂阶段。", 1, 5236, 5237, [383, 384], ["reproduction.male.spermatogenesis_stage"], none⟩,
  ⟨"reproduction.male.meiosis_i", "精母细胞第一次减数分裂", "常规减数分裂I将复制后的同源染色体组分配到两个次级精母细胞，染色体组数减半而姐妹染色单体仍在。", 1, 5238, 5238, [384], ["reproduction.male.meiosis_state"], none⟩,
  ⟨"reproduction.male.meiosis_ii", "精母细胞第二次减数分裂", "减数II分离姐妹染色单体，理想单个初级精母细胞最终形成四个单倍体精子细胞。", 1, 5238, 5238, [384], ["reproduction.male.meiosis_yield"], none⟩,
  ⟨"reproduction.male.spermiogenesis", "精子形成的形态分化", "精子细胞发生核及细胞结构重塑，形成特化头尾结构；此阶段不再增加减数分裂轮次。", 1, 5239, 5239, [384], ["reproduction.male.spermatogenesis_stage"], none⟩,
  ⟨"reproduction.male.acrosome", "精子顶体的生理功能", "顶体位于精子头部，包含与受精过程相关成分，功能需在适当细胞状态下发挥。", 1, 5239, 5239, [384, 393], ["reproduction.male.spermiogenesis"], none⟩,
  ⟨"reproduction.male.flagellum", "精子运动结构", "精子尾部的运动装置支持其运动，最终活动由结构和所处环境共同决定。", 1, 5239, 5239, [384], ["reproduction.male.spermiogenesis"], none⟩,
  ⟨"reproduction.male.microenvironment", "生精微环境的重要性", "生精过程依赖支持细胞、性激素和适合的局部理化条件，不从单一外部条件推算个体生育能力。", 1, 5240, 5240, [384], ["reproduction.male.sertoli_function"], none⟩,
  ⟨"reproduction.male.epididymis", "附睾支持成熟与储存", "附睾为睾丸产生的精子提供进一步成熟及储存环境；完整获能还涉及后续功能改变。", 1, 5241, 5242, [384], ["reproduction.male.sperm_maturation"], none⟩,
  ⟨"reproduction.male.blood_testis_barrier", "血睾屏障的结构基础", "邻近支持细胞间的紧密连接形成生精上皮重要物质交换限制，协调不同生精阶段微环境。", 1, 5244, 5244, [384], ["reproduction.male.sertoli_function"], none⟩,
  ⟨"reproduction.male.abp", "雄激素结合蛋白的局部功能", "支持细胞分泌ABP参与管内雄激素结合与局部高效环境的维持，不等于独立控制全部生精步骤。", 1, 5245, 5245, [385], ["reproduction.male.sertoli_function"], none⟩,
  ⟨"reproduction.male.inhibin", "支持细胞抑制素反馈", "支持细胞产生抑制素，参与对垂体FSH的选择性反馈调节。", 1, 5245, 5245, [385, 386], ["reproduction.male.hpg_feedback"], none⟩,
  ⟨"reproduction.male.androgen_precursor", "睾丸甾体合成的共同前体", "睾丸间质细胞利用胆固醇并经多个酶促中间体形成雄激素；局部后续转化增加信号多样性。", 1, 5247, 5248, [385], ["reproduction.male.androgen_conversion"], none⟩,
  ⟨"reproduction.male.androgen_transport", "血液中雄激素结合与游离", "血中睾酮在蛋白结合与游离形式间动态交换，不能简单以总量或固定比例推算实际细胞信号。", 1, 5249, 5255, [385], ["reproduction.male.androgen_receptor"], none⟩,
  ⟨"reproduction.male.androgen_development", "雄激素参与生殖系统发育", "胚胎及青春期的特定雄激素信号参与生殖器官和部分性征的发育，具体表型还取决于受体、局部酶及发育条件。", 1, 5255, 5255, [385], ["reproduction.male.androgen_receptor"], none⟩,
  ⟨"reproduction.male.androgen_spermatogenesis", "睾酮信号与生精支持", "睾酮信号在睾丸局部参与支持细胞相关生精过程；循环浓度与局部功能并非简单一一对应。", 1, 5255, 5255, [385, 386], ["reproduction.male.hpg_forward"], none⟩,
  ⟨"reproduction.male.fsh_signaling", "FSH与Sertoli信号", "FSH通过支持细胞受体及相关信号调节ABP等生精支持功能。", 1, 5260, 5262, [386], ["reproduction.male.hpg_forward"], none⟩,
  ⟨"reproduction.male.lh_signaling", "LH与Leydig信号", "LH与间质细胞受体结合后，经G蛋白/cAMP等通路调节类固醇合成。", 1, 5263, 5263, [386], ["reproduction.male.hpg_forward"], none⟩,
  ⟨"reproduction.male.axis_local", "睾丸局部旁分泌调节", "除下丘脑和垂体调节之外，多种睾丸细胞信号互相影响生精及内分泌活动。", 1, 5266, 5267, [386], ["reproduction.male.hpg_feedback"], none⟩,
  ⟨"reproduction.male.exogenous_feedback", "外源雄激素与反馈的生理关系", "外源性雄激素信号可能抑制内源促性腺激素输出及局部生精支持，从而与生育功能发生冲突。此条仅讲反馈机制。", 1, 5265, 5265, [386], ["reproduction.male.hpg_feedback"], none⟩,
  ⟨"reproduction.female.ovarian_function", "卵巢的配子与内分泌功能", "卵巢以卵泡谱系支持生殖细胞发生，同时产生调节生殖系统的多类激素。", 2, 5269, 5272, [386], ["reproduction.female.oocyte_stage"], none⟩,
  ⟨"reproduction.female.fetal_oocyte", "胎儿期卵母细胞的形成", "卵原细胞在胎儿期增殖并进入首次减数分裂，随后长期处于前期停滞状态。", 2, 5273, 5273, [386, 387], ["reproduction.female.oocyte_stage"], none⟩,
  ⟨"reproduction.female.asymmetric_division", "卵母细胞的不等分裂", "减数分裂过程中卵母细胞保留较多细胞质、分出极体，有效卵细胞与极体的细胞质分配不对称。", 2, 5273, 5273, [386, 387], ["reproduction.female.oocyte_yield"], none⟩,
  ⟨"reproduction.female.secondary_at_ovulation", "排卵时卵母细胞的阶段", "典型排卵释放的是完成减数I并暂时停滞于减数II中期的次级卵母细胞，而非已完成减数II的核。", 2, 5273, 5273, [386, 387, 388], ["reproduction.female.oocyte_stage"], none⟩,
  ⟨"reproduction.female.follicle_unit", "卵泡作为卵巢功能单位", "卵泡以卵母细胞及围绕的支持细胞构成发育单位，卵母细胞与卵泡结构发育需协调。", 2, 5274, 5275, [387], ["reproduction.female.follicle_stage"], none⟩,
  ⟨"reproduction.female.zona", "透明带的形成", "卵泡发育过程中卵母细胞周围形成糖蛋白相关透明带结构，并参与后续细胞相互作用。", 2, 5275, 5275, [387, 393], ["reproduction.female.follicle_stage"], none⟩,
  ⟨"reproduction.female.granulosa_theca", "颗粒细胞与卵泡膜", "发育中的卵泡形成颗粒细胞层、卵泡膜等结构，不同细胞的受体及酶谱支持协作性甾体合成。", 2, 5275, 5276, [387, 388, 389], ["reproduction.female.two_cell"], none⟩,
  ⟨"reproduction.female.amh", "抗苗勒管激素与局部卵泡调节", "部分发育卵泡表达AMH等局部信号，参与卵泡发育和募集调节；不能据单项分子值推断个人生育结局。", 2, 5275, 5275, [387], ["reproduction.female.follicle_regulation"], none⟩,
  ⟨"reproduction.female.follicle_pool", "卵泡池和闭锁", "卵泡在不同发育阶段可闭锁，只有少部分进入最终成熟及排卵过程。卵泡池随生命历程变化。", 2, 5275, 5275, [387, 388], ["reproduction.female.follicle_regulation"], none⟩,
  ⟨"reproduction.female.dominant_follicle", "优势卵泡选择的反馈逻辑", "周期募集的生长卵泡产生激素和抑制素等信号，FSH支持变化及卵泡响应差异有助于选择优势卵泡。", 2, 5276, 5276, [388, 392], ["reproduction.female.follicle_regulation"], none⟩,
  ⟨"reproduction.female.luteinization", "排卵后黄体形成", "卵泡破裂后残余颗粒和卵泡膜细胞发生黄体化，形成有暂时内分泌功能的黄体。", 2, 5277, 5278, [388], ["reproduction.female.ovarian_structure"], none⟩,
  ⟨"reproduction.female.luteal_secretion", "黄体的孕酮与雌激素信号", "黄体输出孕酮及雌激素等调节信号，并与内膜分泌期变化及反馈有关。", 2, 5278, 5281, [388, 392], ["reproduction.female.luteal_outcome"], none⟩,
  ⟨"reproduction.female.steroid_synthesis", "卵巢甾体合成前体及局部转化", "卵巢性甾体以胆固醇为共同生化前体，内膜-颗粒细胞间的底物传递和酶谱决定典型雌激素合成。", 2, 5282, 5286, [388, 389], ["reproduction.female.two_cell"], none⟩,
  ⟨"reproduction.female.estrogen_forms", "雌激素的代表化学形式", "雌酮和雌二醇为代表性卵巢雌激素，存在相互转化；受体响应还取决于组织和生理条件。", 2, 5281, 5281, [388], ["reproduction.female.two_cell"], none⟩,
  ⟨"reproduction.female.steroid_transport", "雌孕激素运输与代谢", "雌孕激素在血浆存在结合与游离组分，并经代谢和排泄调节总量；不据固定比例计算个体浓度。", 2, 5287, 5287, [388], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.steroid_receptor", "雌孕激素受体作用", "雌孕受体参与基因组调节，也存在快速跨膜信号机制；雌激素相关组织准备与孕酮效应可相互联系。", 2, 5288, 5288, [389], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.estrogen_endometrium", "雌激素对内膜的作用", "在典型卵泡期，雌激素支持内膜修复、细胞生长和相关组织分化。", 2, 5289, 5289, [389, 390], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.progesterone_endometrium", "孕酮对内膜的作用", "在雌激素准备的内膜基础上，孕酮信号支持腺体分泌及间质相关分化，而非仅继续无条件增生。", 2, 5290, 5291, [389, 390], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.cervical_changes", "宫颈黏液随信号改变", "典型周期中宫颈分泌物性质受到雌孕激素调节，有机会反映不同组织状态，但不能单凭这些变化预测时机。", 2, 5289, 5291, [389, 390], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.temperature", "孕酮相关温度调节", "孕酮信号与周期相关基础体温变化有关，体温还受多种因素影响，不作为预测排卵或避孕依据。", 2, 5290, 5291, [389, 390, 391], ["reproduction.female.hormonal_effect"], none⟩,
  ⟨"reproduction.female.menstrual_definition", "月经周期以子宫内膜变化表征", "月经周期表征生殖轴和内膜的周期性变化；周期长度存在生理差异，教材示意周期不等同于个体日历。", 2, 5292, 5296, [390], ["reproduction.female.endometrial_phase"], none⟩,
  ⟨"reproduction.female.functional_layer", "内膜功能层剥脱及保留修复来源", "卵巢类固醇支持撤退与功能层剥脱相关，残留内膜结构为后续修复提供基础。", 2, 5297, 5298, [390], ["reproduction.female.endometrial_phase"], none⟩,
  ⟨"reproduction.female.proliferative_histology", "内膜增生期组织特征", "雌激素相关增生期表现为内膜修复、生长和腺体及血管相关改变，不按厚度数字诊断。", 2, 5298, 5298, [390], ["reproduction.female.endometrial_phase"], none⟩,
  ⟨"reproduction.female.secretory_histology", "内膜分泌期组织特征", "黄体激素背景下腺体分泌增强，腺体形态及间质发生适合后续生理功能的改变。", 2, 5299, 5299, [390], ["reproduction.female.endometrial_phase"], none⟩,
  ⟨"reproduction.female.hpg_network", "下丘脑垂体卵巢轴整合", "下丘脑脉冲信号、垂体促性腺激素和卵巢类固醇及抑制素形成动态反馈网络，支持周期活动。", 2, 5301, 5304, [390, 391], ["reproduction.female.hpg_feedback"], none⟩,
  ⟨"reproduction.female.kisspeptin", "kisspeptin与GnRH调节", "教材列举的kisspeptin神经元网络参与GnRH相关调控；具体正负反馈机制和物种差异不能归为唯一脑区。", 2, 5303, 5303, [391], ["reproduction.female.hpg_feedback"], none⟩,
  ⟨"reproduction.female.cycle_start", "黄体退化与新周期联系", "当黄体类固醇支持减弱，内膜功能层发生月经期改变，上游负反馈减弱也可支持下一阶段卵泡募集。", 2, 5309, 5309, [392], ["reproduction.female.luteal_outcome", "reproduction.female.cycle_correspondence"], none⟩,
  ⟨"reproduction.female.lh_surge", "周期中期的LH峰", "优势卵泡形成的持续雌二醇信号在特定背景下促进上游输出，LH峰参与排卵相关细胞改变；不能换算个人时间。", 2, 5310, 5310, [392], ["reproduction.female.ovulation_trigger"], none⟩,
  ⟨"reproduction.female.other_hormones", "其他内分泌信号参与周期调节", "生殖轴还与催乳素、甲状腺和代谢信号联系，单一轴的概念模型不完整解释周期变异。", 2, 5313, 5313, [392], ["reproduction.female.hpg_network"], none⟩,
  ⟨"reproduction.female.perimenopause", "围绝经期生理变化", "卵泡及内分泌功能的衰退可带来周期不稳定和最终停止的生命阶段变化，具体过程个体差异明显。", 2, 5314, 5317, [392], ["reproduction.female.ovarian_aging"], none⟩,
  ⟨"reproduction.pregnancy.fertilization_site", "受精的典型解剖部位", "教材将输卵管壶腹部作为典型受精场所；受精机制依配子状态和生殖道环境。仅作解剖生理概念。", 3, 5323, 5323, [393], ["reproduction.pregnancy.fertilization_stage"], none⟩,
  ⟨"reproduction.pregnancy.capacitation", "获能的细胞学含义", "获能代表精子在适宜环境中的一组膜和功能状态改变，为后续受精相关相互作用提供条件。", 3, 5323, 5323, [393], ["reproduction.pregnancy.fertilization_stage"], none⟩,
  ⟨"reproduction.pregnancy.acrosome_reaction", "顶体反应", "获能后的精子可出现顶体相关膜及内容物改变，与卵周结构相互作用过程有关。", 3, 5323, 5328, [393], ["reproduction.pregnancy.fertilization_stage"], none⟩,
  ⟨"reproduction.pregnancy.cortical_response", "卵激活与防止多精受精", "配子融合相关卵内钙信号触发皮质颗粒释放和透明带等结构改变，有助于限制多精受精。", 3, 5324, 5331, [393], ["reproduction.pregnancy.fertilization_stage"], none⟩,
  ⟨"reproduction.pregnancy.pronuclei", "母源和父源遗传贡献", "受精后两组亲本染色体在合子发育过程中共同参与后续细胞周期；不将图示的原核融合字面理解成所有事件瞬间完成。", 3, 5329, 5331, [393], ["reproduction.pregnancy.chromosomes"], none⟩,
  ⟨"reproduction.pregnancy.early_cleavage", "早期卵裂过程", "合子开始连续细胞分裂并向桑葚胚及胚泡等结构发育，细胞数量和组织结构逐步改变。", 3, 5333, 5336, [393, 394], ["reproduction.pregnancy.preimplantation"], none⟩,
  ⟨"reproduction.pregnancy.blastocyst", "胚泡的细胞群分化", "胚泡含参与胚体发育及与母体建立界面的不同细胞群，滋养层与胎盘相关结构的建立相联。", 3, 5333, 5340, [393, 394], ["reproduction.pregnancy.preimplantation"], none⟩,
  ⟨"reproduction.pregnancy.decidualization", "内膜蜕膜化和胚胎发育同步", "母体内膜相关分化依性激素与局部信号，适宜内膜状态与胚泡发育需要协调；同时发生也不保证结局。", 3, 5333, 5336, [393, 394], ["reproduction.pregnancy.implantation_sync"], none⟩,
  ⟨"reproduction.pregnancy.zona_hatching", "胚泡脱离透明带", "胚泡植入前需要脱离相应透明带并与内膜接触，是正常发育示意的一部分。", 3, 5337, 5337, [394], ["reproduction.pregnancy.implantation_stage"], none⟩,
  ⟨"reproduction.pregnancy.trophoblast", "滋养层与胎盘形成", "植入后滋养层分化与绒毛以及母胎界面建立相关，胎盘经历持续组织发育。", 3, 5337, 5345, [394], ["reproduction.pregnancy.implantation_stage"], none⟩,
  ⟨"reproduction.pregnancy.immune_interface", "母胎界面的免疫适应", "母胎界面存在复杂免疫调节，使胚胎组织与母体组织维持合适相互作用，不能归因于单一激素。", 3, 5341, 5341, [394], ["reproduction.pregnancy.trophoblast"], none⟩,
  ⟨"reproduction.pregnancy.hcg_origin", "hCG的代表来源与早期作用", "hCG主要由妊娠相关滋养层分泌，其早期生理作用包括支持黄体激素输出；不提供个体检验判读。", 3, 5341, 5341, [394, 395], ["reproduction.pregnancy.placental_hormone"], none⟩,
  ⟨"reproduction.pregnancy.placental_barrier", "胎盘的两套循环与交换界面", "母胎循环通常由胎盘交换界面隔开，选择性转运而非普通直接混合；屏障结构与性质随妊娠发展改变。", 3, 5346, 5348, [395], ["reproduction.pregnancy.placental_exchange"], none⟩,
  ⟨"reproduction.pregnancy.placental_nutrients", "母胎间气体与营养交换", "胎盘交换支持供氧及营养、清除代谢产物；不同物质通过不同物理和细胞转运机制实现交换。", 3, 5348, 5348, [395], ["reproduction.pregnancy.placental_exchange"], none⟩,
  ⟨"reproduction.pregnancy.hpl", "胎盘催乳素相关适应", "胎盘相关肽激素参与母胎代谢与发育信号，不能仅凭类似激素命名推断其在人乳腺的全部效应。", 3, 5348, 5349, [395], ["reproduction.pregnancy.placental_hormone"], none⟩,
  ⟨"reproduction.pregnancy.estriol", "胎儿胎盘单位及雌三醇", "胎儿、母体与胎盘前体和酶谱相互协作形成胎盘雌激素，尤其雌三醇涉及胎儿-胎盘联合代谢。", 3, 5348, 5349, [395], ["reproduction.pregnancy.placental_hormone"], none⟩,
  ⟨"reproduction.pregnancy.progesterone", "妊娠相关孕酮支持", "孕酮参与维持适宜子宫内环境及相对低兴奋性；实际组织响应依受体与信号通路。", 3, 5343, 5345, [394, 395], ["reproduction.pregnancy.luteal_placental_shift"], none⟩,
  ⟨"reproduction.pregnancy.hormone_dynamics", "妊娠激素的异步动态", "教材图12-12示意不同激素随妊娠阶段呈不同趋势，不能用图中曲线确定个人妊娠周数、功能或结局。", 3, 5348, 5349, [395], ["reproduction.pregnancy.placental_hormone"], none⟩,
  ⟨"reproduction.pregnancy.hemodilution", "母体血浆与红细胞量的相对改变", "妊娠适应中血浆容量和红细胞量可同时改变而增长幅度不同；实际实验结果需结合条件判读。", 3, 5352, 5352, [396], ["reproduction.pregnancy.maternal_adaptation"], none⟩,
  ⟨"reproduction.pregnancy.respiratory", "妊娠期间通气适应", "妊娠期间呼吸中枢信号与机械条件改变，常见通气相关功能适应；不推断个体呼吸状况。", 3, 5354, 5354, [396], ["reproduction.pregnancy.maternal_adaptation"], none⟩,
  ⟨"reproduction.pregnancy.systemic_adaptation", "母体多系统适应", "随胎盘信号及妊娠发展，母体多个系统发生协调改变以支持母胎需求，原书能量变化数据不用于摄入或个人体重推算。", 3, 5350, 5355, [396], ["reproduction.pregnancy.maternal_adaptation"], none⟩,
  ⟨"reproduction.pregnancy.uterine_gap_junction", "子宫激活期的组织联系", "分娩前组织兴奋性、信号受体、细胞间连接等改变增强平滑肌协调活动的能力。", 3, 5358, 5361, [396], ["reproduction.pregnancy.uterine_phase"], none⟩,
  ⟨"reproduction.pregnancy.functional_withdrawal", "功能性孕酮信号撤退", "在人类相关生理机制中，分娩前组织对孕酮抑制性信号的反应可改变，不必以血中孕酮绝对下降解释。", 3, 5364, 5365, [397], ["reproduction.pregnancy.labor_regulation"], none⟩,
  ⟨"reproduction.pregnancy.cervical_remodeling", "分娩相关宫颈组织变化", "宫颈发生与分娩相关的基质和组织状态改变，配合协调的子宫活动；此条不提供分娩引导操作。", 3, 5362, 5363, [397], ["reproduction.pregnancy.labor_feedback"], none⟩,
  ⟨"reproduction.pregnancy.labor_multifactorial", "分娩依赖多个信号系统", "分娩启动和维持不由一个单独信号决定，而是胎儿、胎盘、子宫局部和母体神经内分泌等多因素协同。", 3, 5364, 5365, [397], ["reproduction.pregnancy.labor_regulation"], none⟩,
  ⟨"reproduction.sexual.maturity_definition", "生殖成熟的概念", "性成熟包含生殖器官与功能逐渐成熟及相关性征变化，是受多因素影响的连续发育过程。", 4, 5368, 5369, [397], ["reproduction.sexual.maturation_axis"], none⟩,
  ⟨"reproduction.sexual.male_maturation", "男性青春期的代表生殖改变", "青春期性腺轴激活后，睾丸内分泌和生精功能逐渐发展，附属生殖器官及其功能随之变化。", 4, 5370, 5371, [397], ["reproduction.sexual.maturation_axis"], none⟩,
  ⟨"reproduction.sexual.female_maturation", "女性青春期的代表生殖改变", "青春期卵巢与生殖组织逐渐成熟，性激素及周期性活动逐步建立，成熟过程存在个体差异。", 4, 5372, 5374, [398], ["reproduction.sexual.maturation_axis"], none⟩,
  ⟨"reproduction.sexual.neuroendocrine_control", "生殖反应的多层控制", "生殖相关生理反应受到中枢神经、自主神经、局部信号、激素及心理环境共同影响。", 4, 5378, 5392, [398, 399], ["reproduction.sexual.autonomic_reflex"], none⟩,
  ⟨"reproduction.sexual.female_vascular_response", "女性生殖组织相关血流和分泌变化", "相关生理反应包括局部血流及分泌变化，受神经、血管和组织状态等共同调节，个体差异较大。", 4, 5384, 5388, [398], ["reproduction.sexual.neuroendocrine_control"], none⟩,
  ⟨"reproduction.sexual.multifactorial_function", "性功能与生理心理因素", "生殖相关功能是生理和心理整合过程，变化可能涉及多类因素；不能根据单条生理机制作个人诊断。", 4, 5393, 5394, [399], ["reproduction.sexual.neuroendocrine_control"], none⟩,
  ⟨"reproduction.sexual.contraception_scope", "避孕机制的证据范围", "不同避孕措施可影响不同生殖环节且机制重叠。仅整理机制分类，不从教材周期日数推出安全期或作选择、用法、疗效判断。", 4, 5395, 5396, [399], ["reproduction.sexual.contraception_mechanism"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 90000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 90000 in
theorem everySectionCovered :
    ([1,2,3,4] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 90000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 4 ∧ 5226 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 5408) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (383 ≤ p ∧ p ≤ 399))) = true := by
  decide

set_option maxRecDepth 90000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 123 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 40 := by decide

end ReproductionCatalog
