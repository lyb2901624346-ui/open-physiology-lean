import Std

namespace BloodCatalog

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
  ⟨"blood.functions", "血液的主要功能", "血液承担气体、营养和代谢物运输，参与酸碱与热量调节，并通过免疫和止血维持机体完整性。", 1, 833, 833, [53], [], none⟩,
  ⟨"blood.composition", "血液组成", "全血由液态血浆和分散其中的红细胞、白细胞、血小板组成。", 1, 835, 856, [53, 54], ["blood.functions"], none⟩,
  ⟨"blood.plasma.solutes", "血浆与组织液的溶质", "水和小分子溶质在血浆与组织液间交换，血浆蛋白相对受毛细血管屏障限制；细胞内外的离子分布并不相同。", 1, 838, 853, [53], ["blood.composition"], none⟩,
  ⟨"blood.plasma.protein", "血浆蛋白组成与功能", "血浆蛋白参与运输、胶体渗透压、缓冲、免疫和凝血，多数由肝合成，免疫球蛋白主要来自浆细胞。教材总量参考为65–85 g/L。", 1, 854, 854, [53, 54], ["blood.plasma.solutes"], none⟩,
  ⟨"blood.plasma.albumin_ratio", "白蛋白/球蛋白比值", "同单位白蛋白浓度除以球蛋白浓度；教材参考区间约1.5–2.5。单项比值不能确定疾病。", 1, 854, 854, [54], ["blood.plasma.protein"], some "blood.plasma.albumin_ratio"⟩,
  ⟨"blood.composition.hematocrit", "血细胞比容", "离心后血细胞所占全血体积百分数；主要反映红细胞体积份额。教材成年男性40–50%、女性37–48%，新生儿较高。", 1, 856, 856, [54], ["blood.composition"], some "blood.composition.hematocrit"⟩,
  ⟨"blood.physical.specific_gravity", "血液比重", "红细胞数量影响全血比重；血浆蛋白影响血浆比重。教材正常全血相对比重约1.050–1.060。", 1, 859, 859, [54], ["blood.composition"], none⟩,
  ⟨"blood.physical.viscosity", "血液黏滞度", "全血黏滞度受到红细胞比容、变形与聚集、血浆蛋白及流动状态影响；不能把全血视为固定黏度的理想液体。", 1, 861, 861, [54], ["blood.composition.hematocrit", "blood.plasma.protein"], none⟩,
  ⟨"blood.osmosis.particle_count", "渗透压与粒子浓度", "半透膜两侧存在有效渗透压差时产生水的净移动；总渗透压与溶液粒子数相关，血浆总渗透浓度约300 mOsm/kg水。", 1, 863, 867, [54, 55], ["blood.plasma.solutes"], none⟩,
  ⟨"blood.osmosis.colloid", "晶体与胶体渗透压", "血浆总渗透压主要由小分子/离子贡献；约25 mmHg的胶体渗透压主要依赖白蛋白，影响毛细血管内外的水交换。", 1, 863, 868, [54, 55], ["blood.osmosis.particle_count", "blood.plasma.protein"], none⟩,
  ⟨"blood.osmosis.classify", "等渗与等张", "总渗透浓度相同不意味着细胞体积保持不变；可透膜溶质对持续张力的贡献小于不透膜溶质。教材0.9% NaCl为等渗等张，1.9%尿素为等渗但非等张的例子。", 1, 868, 868, [55], ["blood.osmosis.particle_count"], some "blood.osmosis.classify"⟩,
  ⟨"blood.plasma.ph_range", "血浆pH参考区间", "教材血浆pH参考范围7.35–7.45；血液缓冲系统和肺肾共同维持酸碱稳定。", 1, 870, 870, [55], ["blood.functions"], some "blood.plasma.ph_range"⟩,
  ⟨"blood.plasma.buffer", "血浆缓冲系统", "碳酸氢盐/碳酸是重要缓冲对，生理状态下比例约20:1；肺与肾分别参与调节CO₂及酸碱物质。", 1, 870, 870, [55], ["blood.plasma.ph_range"], none⟩,
  ⟨"blood.immunity.innate", "固有免疫", "固有免疫提供泛化的早期防御，涉及吞噬细胞、NK细胞及补体等。", 1, 872, 874, [55], ["blood.functions"], none⟩,
  ⟨"blood.immunity.adaptive", "获得性免疫", "适应性免疫针对特定抗原，B细胞分化产生抗体的细胞，T细胞参与细胞免疫和调控。", 1, 876, 876, [55], ["blood.immunity.innate"], none⟩,
  ⟨"blood.hematopoiesis.stem", "造血干细胞与分化", "成年血细胞主要来自骨髓造血干细胞，经自我更新、定向分化、前体发育形成成熟细胞。", 2, 880, 880, [56], ["blood.composition"], none⟩,
  ⟨"blood.hematopoiesis.niche", "造血微环境", "骨髓基质、细胞外环境及局部信号为造血细胞的定居、生存和分化提供支持。", 2, 881, 882, [56], ["blood.hematopoiesis.stem"], none⟩,
  ⟨"blood.rbc.count", "红细胞计数与血红蛋白", "教材成年男性RBC为(4.3–5.8)×10¹²/L、女性(3.8–5.1)×10¹²/L；Hb分别130–175与115–150 g/L。参考范围随人群及实验室而异。", 2, 884, 888, [56], ["blood.composition"], none⟩,
  ⟨"blood.rbc.lineage", "红系细胞分化", "红系祖细胞经原红、幼红和网织红细胞阶段成为成熟红细胞。BFU-E和CFU-E代表不同成熟程度的红系祖细胞。", 2, 889, 896, [57], ["blood.hematopoiesis.stem"], none⟩,
  ⟨"blood.rbc.shape_metabolism", "成熟红细胞形态和代谢", "成熟红细胞无细胞核和线粒体，以糖酵解供给ATP，维持膜转运、离子分布和双凹形态。", 2, 897, 899, [57], ["blood.rbc.lineage"], none⟩,
  ⟨"blood.rbc.deformability", "红细胞可塑变形性", "双凹形态提供较大的表面积/体积比，膜弹性和胞质黏度共同决定变形能力。", 2, 901, 906, [58], ["blood.rbc.shape_metabolism"], none⟩,
  ⟨"blood.rbc.esr", "红细胞悬浮稳定性及血沉", "聚集成缗钱状使红细胞更易沉降；纤维蛋白原和部分球蛋白促进聚集，白蛋白作用相反。血沉加快不特指某一种疾病。", 2, 907, 908, [58], ["blood.rbc.deformability", "blood.plasma.protein"], none⟩,
  ⟨"blood.rbc.fragility", "红细胞渗透脆性", "低张环境可令红细胞吸水膨胀直至破裂；红细胞的面积/体积比和膜状态影响抵抗低张的能力。", 2, 909, 909, [58], ["blood.rbc.deformability", "blood.osmosis.classify"], none⟩,
  ⟨"blood.rbc.gas_buffer", "红细胞的气体运输与缓冲", "血红蛋白承担主要的氧运输，红细胞内碳酸酐酶和血红蛋白参与二氧化碳运输与酸碱缓冲。", 2, 910, 910, [58], ["blood.rbc.shape_metabolism"], none⟩,
  ⟨"blood.rbc.production_resources", "红细胞生成原料", "蛋白质和铁用于血红蛋白合成，叶酸及维生素B12支持DNA合成和红系细胞成熟。满足这些原料条件不能证明造血一定正常。", 2, 913, 915, [59], ["blood.rbc.lineage"], some "blood.rbc.production_resources"⟩,
  ⟨"blood.rbc.b12_absorption", "维生素B12吸收", "胃壁细胞分泌的内因子与维生素B12结合，有助于其在回肠吸收；B12不足影响叶酸利用及红细胞成熟。", 2, 913, 915, [59], ["blood.rbc.production_resources"], none⟩,
  ⟨"blood.rbc.epo_feedback", "EPO负反馈调节", "肾组织缺氧可促进EPO合成，EPO支持红系祖细胞存活和发育；增加红细胞后改善氧供，从而削弱原始刺激。", 2, 915, 919, [59, 60], ["blood.rbc.lineage", "blood.rbc.gas_buffer"], none⟩,
  ⟨"blood.rbc.hormone", "性激素等对红系调节", "雄激素可通过促进EPO产生等机制支持红系生成；其他激素及炎症介质也可改变红系调节。", 2, 920, 921, [60], ["blood.rbc.epo_feedback"], none⟩,
  ⟨"blood.rbc.turnover", "红细胞衰老和清除", "教材红细胞平均寿命约120天，衰老细胞主要由脾、肝等处的巨噬细胞清除，铁可回收再利用。", 2, 923, 923, [61], ["blood.rbc.shape_metabolism"], none⟩,
  ⟨"blood.wbc.groups", "白细胞分类和数量", "白细胞分中性、嗜酸、嗜碱粒细胞、单核和淋巴细胞。教材成人总数参考(3.5–9.5)×10⁹/L；分类比例受生理状态影响。", 2, 926, 930, [61], ["blood.composition"], none⟩,
  ⟨"blood.cells.differential_count", "白细胞分类绝对计数", "分类绝对计数由同一份样本的白细胞总浓度乘该分类所占比例得到，须区分百分数、分数和单位。", 2, 926, 930, [61], ["blood.wbc.groups"], some "blood.cells.differential_count"⟩,
  ⟨"blood.wbc.migration", "白细胞游走与趋化", "白细胞通过变形、游走、趋化、吞噬和分泌等过程参与组织防御；循环池与边缘池之间可转换。", 2, 932, 936, [61, 62], ["blood.wbc.groups"], none⟩,
  ⟨"blood.wbc.neutrophil", "中性粒细胞", "中性粒细胞由骨髓储备并释放，可趋化至炎症部位、吞噬和杀伤微生物，尤其参与细菌感染防御。", 2, 932, 936, [61, 62], ["blood.wbc.migration"], none⟩,
  ⟨"blood.wbc.monocyte", "单核-巨噬细胞", "单核细胞迁入组织后可分化成巨噬细胞，参与吞噬、清除和抗原呈递，也能分泌调节因子。", 2, 937, 937, [62], ["blood.wbc.migration"], none⟩,
  ⟨"blood.wbc.eosinophil", "嗜酸性粒细胞", "嗜酸性粒细胞参与抗寄生虫防御和过敏相关反应，数量可随昼夜及激素状态变化。", 2, 938, 938, [62], ["blood.wbc.groups"], none⟩,
  ⟨"blood.wbc.basophil", "嗜碱性粒细胞", "嗜碱性粒细胞含组胺等颗粒成分，可参与过敏相关反应。", 2, 939, 939, [62], ["blood.wbc.groups"], none⟩,
  ⟨"blood.wbc.lymphocyte", "淋巴细胞分类", "B、T细胞分别承担适应性免疫的重要效应和调控；NK细胞可参与固有免疫杀伤。", 2, 939, 939, [62, 63], ["blood.immunity.adaptive", "blood.immunity.innate"], none⟩,
  ⟨"blood.wbc.production", "白细胞生成与更新", "骨髓造血干细胞经分化生成各类白细胞，炎症信号与集落刺激因子影响粒系和单核系生成；各细胞亚群寿命与归宿不同。", 2, 941, 943, [63], ["blood.hematopoiesis.stem", "blood.wbc.groups"], none⟩,
  ⟨"blood.platelet.count", "血小板结构、计数与功能", "血小板为无核细胞质片，内含致密体及α颗粒。教材成年计数(100–300)×10⁹/L，参与止血和血管壁完整性维护。", 2, 946, 952, [63, 64], ["blood.composition"], none⟩,
  ⟨"blood.platelet.adhesion", "血小板黏附", "损伤暴露的胶原结合vWF，vWF又与血小板GP Ib/IX/V结合，使血小板在损伤处黏附。", 2, 954, 954, [64], ["blood.platelet.count"], none⟩,
  ⟨"blood.platelet.release", "血小板释放", "活化血小板释放颗粒内容物，例如致密体内ADP、Ca²⁺和5-HT，α颗粒内PF4、vWF及多种蛋白，促进止血反应。", 2, 955, 957, [64], ["blood.platelet.count"], none⟩,
  ⟨"blood.platelet.binding", "黏附与聚集的受体桥梁", "黏附的典型桥梁为GP Ib/IX/V—vWF—胶原；聚集常由活化GP IIb/IIIa结合纤维蛋白原在Ca²⁺参与下连接相邻血小板。", 2, 954, 962, [64], ["blood.platelet.adhesion", "blood.platelet.release"], some "blood.platelet.binding"⟩,
  ⟨"blood.platelet.aggregation_phases", "血小板聚集的阶段", "研究中的致聚剂浓度和血小板释放反应可影响聚集的强度与阶段；低浓度ADP可出现可逆聚集。", 2, 963, 967, [65], ["blood.platelet.binding"], none⟩,
  ⟨"blood.platelet.txa2_pgi2", "TXA2与PGI2的平衡", "血小板TXA₂促进聚集和血管收缩；内皮PGI₂通过升高cAMP抑制聚集，NO也有抗聚集作用。", 2, 967, 973, [65], ["blood.platelet.binding"], none⟩,
  ⟨"blood.platelet.contraction", "血小板收缩与血凝块回缩", "活化后的血小板借助收缩蛋白及膜受体牵拉纤维蛋白，推动血凝块收缩。", 2, 973, 975, [65, 66], ["blood.platelet.binding"], none⟩,
  ⟨"blood.platelet.tpo", "血小板生成与破坏", "巨核细胞胞质脱落形成血小板；肝脏来源TPO是重要生成调节因子，衰老血小板被清除。", 2, 977, 981, [66], ["blood.hematopoiesis.stem", "blood.platelet.count"], none⟩,
  ⟨"blood.hemostasis.stages", "生理性止血的基本过程", "血管收缩减少局部血流，血小板形成初步止血栓，凝血形成纤维蛋白加固；三者互相促进且时间重叠。", 3, 983, 990, [66, 67], ["blood.platelet.binding"], none⟩,
  ⟨"blood.hemostasis.vasoconstriction", "血管收缩与初期止血", "损伤刺激、局部血管因素和活化血小板介质可引发收缩；降低局部血流有助于血小板止血。", 3, 985, 987, [67], ["blood.hemostasis.stages"], none⟩,
  ⟨"blood.coagulation.fibrin", "凝血的基本结果", "血浆中可溶性纤维蛋白原被转变为纤维蛋白，形成稳定止血结构。", 3, 992, 992, [67], ["blood.hemostasis.stages"], none⟩,
  ⟨"blood.coagulation.factors", "凝血因子与激活", "编号凝血因子I至XIII中VI已不作为独立因子，IV是Ca²⁺; 多数蛋白因子经激活或作为辅因子参与级联。", 3, 994, 1037, [68, 69], ["blood.coagulation.fibrin"], none⟩,
  ⟨"blood.coagulation.vitamin_k", "维生素K依赖性编号凝血因子", "凝血因子II、VII、IX、X依赖维生素K相关修饰以支持与Ca²⁺和膜表面结合；此编号列表不包括蛋白C等其他依赖性蛋白。", 3, 996, 998, [68], ["blood.coagulation.factors"], some "blood.coagulation.vitamin_k"⟩,
  ⟨"blood.coagulation.intrinsic", "内源性凝血途径", "经典接触激活途径中XII、XI及IX依次参与，IXa与VIIIa、Ca²⁺、膜磷脂形成内源性因子X酶复合物。", 3, 1043, 1045, [69], ["blood.coagulation.factors"], none⟩,
  ⟨"blood.coagulation.extrinsic", "外源性凝血途径", "活化VII与组织因子及Ca²⁺形成复合物，促进X和IX激活；组织因子暴露是生理性凝血的重要启动机制。", 3, 1046, 1047, [69], ["blood.coagulation.factors"], none⟩,
  ⟨"blood.coagulation.complex", "凝血复合物与共同途径", "两种因子X酶复合物都活化X；Xa、Va、Ca²⁺和膜磷脂组成凝血酶原酶复合物，将凝血酶原II转为IIa。", 3, 1043, 1052, [69, 70], ["blood.coagulation.intrinsic", "blood.coagulation.extrinsic"], some "blood.coagulation.complex"⟩,
  ⟨"blood.coagulation.thrombin", "凝血酶及纤维蛋白交联", "凝血酶裂解纤维蛋白原形成可聚合的单体，并促使XIII激活，后者参与纤维蛋白交联；凝血酶也可增强前级反应。", 3, 1053, 1072, [70], ["blood.coagulation.complex"], none⟩,
  ⟨"blood.coagulation.tests", "体外凝血试验与血清", "经典体外凝血时间和凝血酶原时间反映不同启动及共同途径环节；血清是血液凝固后分离的液体，与抗凝血浆组成不同。", 3, 1073, 1075, [70, 71], ["blood.coagulation.complex"], none⟩,
  ⟨"blood.coagulation.physiological", "体内生理性凝血", "生理性凝血以组织因子途径启动，由凝血酶及截短的内源性途径参与放大；经典试管接触激活模型与体内过程需区分。", 3, 1077, 1080, [71], ["blood.coagulation.extrinsic", "blood.coagulation.intrinsic"], none⟩,
  ⟨"blood.anticoag.endothelium", "血管内皮的抗凝作用", "完整内皮隔离血液与内皮下成分并提供抗凝、抗聚集和促纤溶信号，有助于限制止血在局部。", 3, 1082, 1089, [71], ["blood.hemostasis.stages", "blood.platelet.txa2_pgi2"], none⟩,
  ⟨"blood.anticoag.antithrombin", "抗凝血酶与肝素作用", "抗凝血酶抑制凝血酶及若干活化凝血因子，包括Xa等；肝素主要通过增强抗凝血酶作用产生抗凝效应。", 3, 1089, 1091, [71, 72], ["blood.coagulation.factors"], none⟩,
  ⟨"blood.anticoag.protein_c", "蛋白C系统", "凝血酶与内皮凝血酶调节蛋白结合促进蛋白C活化；活化蛋白C在蛋白S协助下灭活Va及VIIIa，限制凝血。", 3, 1089, 1089, [71, 72], ["blood.coagulation.thrombin"], none⟩,
  ⟨"blood.anticoag.tfpi", "组织因子途径抑制物", "TFPI先结合Xa，再抑制组织因子-VIIa复合物，限制外源性凝血途径。", 3, 1090, 1090, [72], ["blood.coagulation.extrinsic"], none⟩,
  ⟨"blood.fibrinolysis.system", "纤溶系统与止血平衡", "纤溶酶原激活为纤溶酶，随后降解纤维蛋白；纤溶激活与抑制的平衡帮助局部止血后恢复血管通畅。", 3, 1094, 1099, [72], ["blood.coagulation.fibrin"], none⟩,
  ⟨"blood.fibrinolysis.activation", "纤溶酶原激活", "组织型和尿激酶型纤溶酶原激活物可使纤溶酶原转变为纤溶酶。", 3, 1101, 1102, [72], ["blood.fibrinolysis.system"], none⟩,
  ⟨"blood.fibrinolysis.degradation", "纤维蛋白降解", "纤溶酶可水解纤维蛋白及纤维蛋白原产生可溶性降解片段，其中部分片段影响凝血。", 3, 1104, 1104, [72, 73], ["blood.fibrinolysis.activation"], none⟩,
  ⟨"blood.fibrinolysis.role", "纤溶因子的作用映射", "tPA与uPA激活纤溶酶原，纤溶酶降解底物；PAI-1抑制激活物，α₂-抗纤溶酶抑制纤溶酶，TAFI抑制纤溶。", 3, 1101, 1106, [72, 73], ["blood.fibrinolysis.activation", "blood.fibrinolysis.degradation"], some "blood.fibrinolysis.role"⟩,
  ⟨"blood.group.agglutination", "血型抗原与红细胞凝集", "血型由红细胞表面遗传相关抗原决定；相应抗体结合抗原可以引起红细胞凝集。", 4, 1110, 1113, [73], ["blood.composition"], none⟩,
  ⟨"blood.abo.antigens", "ABO血型的抗原与预期抗体", "普通成年ABO模型中A型红细胞有A抗原、血清预期有抗B；B型相反；AB型有两种抗原，O型无A/B抗原。两者预期抗体与抗原互补。", 4, 1115, 1121, [74], ["blood.group.agglutination"], some "blood.abo.antigens"⟩,
  ⟨"blood.abo.h_antigen", "ABH抗原与亚型", "A和B的特异性源于细胞表面糖链修饰；H抗原是通常的前体。H缺失或A/B亚型不适用简化四型模型。", 4, 1122, 1125, [74, 75], ["blood.abo.antigens"], none⟩,
  ⟨"blood.abo.genotype", "普通ABO遗传关系", "在普通H抗原存在的模型中，A、B共显性，O相对隐性；AA/AO对应A，BB/BO对应B，AB对应AB，OO对应O。", 4, 1125, 1129, [75], ["blood.abo.h_antigen"], some "blood.abo.genotype"⟩,
  ⟨"blood.abo.typing", "ABO正反定型的教学判读", "正向用抗A/抗B观察红细胞抗原，反向用A/B标准细胞观察预期抗体。两个方向一致才符合普通成人模式，O型标准红细胞阳性或不一致提示模型不匹配。", 4, 1130, 1143, [75, 76], ["blood.abo.antigens"], some "blood.abo.typing"⟩,
  ⟨"blood.abo.typing_exceptions", "ABO定型的适用范围", "亚型的反应强弱可能造成定型差异，教材另列O型血清和O型标准细胞；新生儿抗体来源不同，不可套用普通成人正反定型模型。", 4, 1140, 1143, [75, 76], ["blood.abo.typing", "blood.abo.h_antigen"], none⟩,
  ⟨"blood.rh.d_antigen", "RhD分型", "Rh系统有多种抗原；以D抗原存在与否区分通常所称的RhD阳性/阴性。弱D或部分D等不属于二值教学模型。", 4, 1145, 1146, [76], ["blood.group.agglutination"], some "blood.rh.d_antigen"⟩,
  ⟨"blood.rh.immune_antibody", "Rh免疫抗体与胎盘", "Rh相关抗体多在免疫暴露后产生，IgG可跨胎盘，因此母胎抗原抗体不相容可能影响胎儿红细胞。", 4, 1147, 1148, [76], ["blood.rh.d_antigen"], none⟩,
  ⟨"blood.volume.estimate", "成年人血量的教学估算", "教材正常成人血量可按约70–80 mL/kg作粗略教学估算。体重60 kg时约4.2–4.8 L；不是个体实测值。", 4, 1151, 1151, [76], ["blood.composition"], some "blood.volume.estimate"⟩,
  ⟨"blood.volume.distribution", "循环血量及储存血量", "血液在快速循环和相对缓慢储存的血管床之间分配，神经与体液调节有助于维持有效循环。", 4, 1151, 1152, [76, 77], ["blood.volume.estimate"], none⟩,
  ⟨"blood.abo.rbc_antigen_conflict", "供者红细胞与受者血清ABO抗原冲突", "教学上仅检查供者红细胞A/B抗原与受者预期抗A/B是否冲突；没有这两类冲突不代表临床输血相容或安全。", 4, 1154, 1154, [77], ["blood.abo.antigens"], some "blood.abo.rbc_antigen_conflict"⟩,
  ⟨"blood.transfusion.crossmatch", "交叉配血的两个方向", "主侧观察供者红细胞与受者血清，次侧交换两者角色。血型一致不能排除其它抗体及相容性问题；此处只描述实验方向，不给输血决策。", 4, 1154, 1154, [77], ["blood.abo.rbc_antigen_conflict", "blood.rh.immune_antibody"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 10000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 10000 in
theorem everySectionCovered :
    ([1,2,3,4] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 10000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 4 ∧ 831 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 1166) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (53 ≤ p ∧ p ≤ 78))) = true := by
  decide

set_option maxRecDepth 10000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 77 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 16 := by decide

end BloodCatalog
