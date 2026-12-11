import Std

namespace MetabolismCatalog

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
  ⟨"metabolism.overview.energy_metabolism", "能量代谢的含义", "物质的合成与分解伴随化学能的转移、储存及释放，能量代谢关注这些变化及其对生命活动的供能。", 1, 2758, 2760, [196], [], none⟩,
  ⟨"metabolism.energy.atp_source", "ATP的生成与消耗", "ATP水解直接支持细胞工作；底物水平磷酸化和氧化磷酸化可再生ATP，磷酸肌酸缓冲短时ATP需求。", 1, 2763, 2764, [196], ["metabolism.overview.energy_metabolism"], some "metabolism.energy.atp_source"⟩,
  ⟨"metabolism.energy.phosphocreatine", "磷酸肌酸的缓冲作用", "ATP供应相对充足时可将磷酸基转给肌酸；ATP需求骤增时，磷酸肌酸经肌酸激酶向ADP转移磷酸基，快速补充ATP。", 1, 2764, 2764, [196], ["metabolism.energy.atp_source"], none⟩,
  ⟨"metabolism.energy.fuel_pathway", "主要营养物质的供能途径", "葡萄糖有氧氧化最终形成二氧化碳和水，无氧糖酵解则形成乳酸；脂肪酸可经β氧化产生乙酰辅酶A，氨基酸可脱氨后进入代谢网络。", 1, 2765, 2766, [196, 197], ["metabolism.energy.atp_source"], some "metabolism.energy.fuel_pathway"⟩,
  ⟨"metabolism.energy.glucose_atp", "葡萄糖有氧与无氧ATP产量", "教材以每摩尔葡萄糖计，有氧完全氧化约生成30至32摩尔ATP，无氧糖酵解净得2摩尔ATP；实际有氧产率随细胞条件变化。", 1, 2765, 2765, [196], ["metabolism.energy.fuel_pathway"], some "metabolism.energy.glucose_atp"⟩,
  ⟨"metabolism.energy.oxygen_deficit", "运动转换期氧供应与ATP再生", "肌肉工作骤增时氧供应可能暂不及需求，磷酸肌酸和糖酵解参与补偿；活动结束后的恢复过程仍需额外耗氧。", 1, 2765, 2766, [196, 197], ["metabolism.energy.phosphocreatine"], none⟩,
  ⟨"metabolism.energy.erythrocyte", "成熟红细胞的供能", "成熟红细胞无具备有氧氧化功能的线粒体，依赖糖酵解获得ATP，与其运输氧的功能并不矛盾。", 1, 2766, 2766, [197], ["metabolism.energy.fuel_pathway"], none⟩,
  ⟨"metabolism.energy.brain", "脑组织的供能特点", "通常脑组织主要利用葡萄糖的有氧氧化；供能条件改变时酮体也可成为重要底物，具体比例随代谢状态而异。", 1, 2766, 2766, [197], ["metabolism.energy.fuel_pathway"], none⟩,
  ⟨"metabolism.energy.glycogen", "糖原储存与血糖稳定", "肝和骨骼肌是糖原的重要储存部位。肝糖原的合成及分解与血糖稳定有关，肌糖原则主要服务局部肌肉活动。", 1, 2766, 2766, [197], ["metabolism.energy.fuel_pathway"], none⟩,
  ⟨"metabolism.energy.gluconeogenesis", "糖异生的生理意义", "乳酸、甘油和部分氨基酸可作为糖异生前体，肝等器官参与维持葡萄糖供应。", 1, 2766, 2766, [197], ["metabolism.energy.glycogen"], none⟩,
  ⟨"metabolism.energy.fat_storage", "脂质能量储备", "脂质是高密度化学能的储存形式。甘油三酯动员产生的甘油和脂肪酸进入各自的代谢途径。", 1, 2766, 2766, [197], ["metabolism.energy.fuel_pathway"], none⟩,
  ⟨"metabolism.energy.amino_metabolism", "氨基酸的组织利用", "氨基酸主要用于蛋白质和生物活性物质的合成，也可脱氨后通过碳骨架参与能量代谢。", 1, 2766, 2766, [197], ["metabolism.energy.fuel_pathway"], none⟩,
  ⟨"metabolism.energy.utilization", "组织能量利用与产热", "化学能支持跨膜转运、细胞信号、分泌和肌肉工作；许多利用过程最终使能量成为热，外部机械功需单独计入。", 1, 2767, 2768, [197], ["metabolism.energy.atp_source"], none⟩,
  ⟨"metabolism.calorimetry.energy_rate", "能量代谢率的含义", "能量代谢率衡量给定时间内能量转化的速率，常通过热量、外功或气体交换间接测定。", 1, 2769, 2773, [197], ["metabolism.energy.utilization"], none⟩,
  ⟨"metabolism.calorimetry.energy_conservation", "产热和外功的能量收支", "若完整计入同一时段释放的热与外部机械功，且不发生其他形式能量储存变化，两者之和等于释放的能量。", 1, 2771, 2771, [197], ["metabolism.calorimetry.energy_rate"], some "metabolism.calorimetry.energy_conservation"⟩,
  ⟨"metabolism.calorimetry.measurement", "测热方法原理比较", "直接测热观察散出的热，间接测热借净耗氧及二氧化碳生成量推算；开放与闭合气体分析及稳定同位素法分别利用不同可测量信号。", 1, 2772, 2775, [197, 198, 200, 201], ["metabolism.calorimetry.energy_conservation"], some "metabolism.calorimetry.measurement"⟩,
  ⟨"metabolism.calorimetry.direct", "直接测热的物理依据", "隔热量热装置借热交换介质的温度变化测量释放的热；产热与散热的对应需要稳态且无未计量外功。", 1, 2773, 2774, [197, 198], ["metabolism.calorimetry.measurement"], none⟩,
  ⟨"metabolism.calorimetry.indirect", "间接测热基本依据", "物质完全氧化的化学计量关系决定耗氧量、二氧化碳生成量与释放的热之间的联系。", 1, 2774, 2776, [198], ["metabolism.calorimetry.measurement"], none⟩,
  ⟨"metabolism.calorimetry.glucose_oxidation", "葡萄糖完全氧化的计量关系", "理想反应中一摩尔葡萄糖消耗六摩尔氧，生成六摩尔二氧化碳和六摩尔水；元素数目守恒。", 1, 2774, 2775, [198], ["metabolism.calorimetry.indirect"], some "metabolism.calorimetry.glucose_oxidation"⟩,
  ⟨"metabolism.calorimetry.food_heat", "物理热价与生物热价", "物理热价表示完全燃烧释放的热，生物热价表示体内氧化释放的热；蛋白质有含氮终产物等残余化学能，二者不同。", 1, 2777, 2785, [198], ["metabolism.calorimetry.indirect"], none⟩,
  ⟨"metabolism.calorimetry.substrate_profile", "糖脂蛋白热价、氧热价及呼吸商", "教材按底物列出每克氧化产热、氧耗、二氧化碳产量、呼吸商和单位氧耗产热的近似参考常数；各列需按原始单位独立使用。", 1, 2778, 2785, [198], ["metabolism.calorimetry.food_heat"], some "metabolism.calorimetry.substrate_profile"⟩,
  ⟨"metabolism.calorimetry.oxygen_equivalent", "氧热价的定义", "氧热价描述耗用一升氧时伴随的热释放，数值随氧化底物组成而异，与每克物质的热价不是同一量。", 1, 2786, 2786, [198], ["metabolism.calorimetry.substrate_profile"], none⟩,
  ⟨"metabolism.calorimetry.rq", "呼吸商的计算", "呼吸商是氧化过程中二氧化碳产生与氧消耗的摩尔比；在相同温压气体体积基准下可用体积比。整体气体交换比还会受到非稳态通气等因素影响。", 1, 2787, 2789, [198, 199], ["metabolism.calorimetry.glucose_oxidation"], some "metabolism.calorimetry.rq"⟩,
  ⟨"metabolism.calorimetry.rq_substrate", "底物的代表性呼吸商", "葡萄糖完全氧化的呼吸商为1；教材用约0.70与0.80分别表示脂肪和蛋白质氧化的代表值。", 1, 2783, 2788, [198], ["metabolism.calorimetry.rq"], none⟩,
  ⟨"metabolism.calorimetry.rq_limits", "整体气体交换比的局限", "糖脂相互转化以及体内二氧化碳储量或通气改变会使整体气体交换比偏离底物氧化比，不能仅由单次气体比确定底物比例。", 1, 2789, 2789, [199], ["metabolism.calorimetry.rq"], none⟩,
  ⟨"metabolism.calorimetry.nprq", "非蛋白呼吸商的概念", "将蛋白质氧化贡献扣除后，剩余二氧化碳生成与耗氧的比例称为非蛋白呼吸商，适用于糖脂氧化的简化分析。", 1, 2789, 2809, [199], ["metabolism.calorimetry.rq"], none⟩,
  ⟨"metabolism.calorimetry.nprq_reference", "非蛋白呼吸商对应氧热价", "教材给出0.70至1.00的非蛋白呼吸商查表值，氧热价随该表中的呼吸商增大而提高；仅提供确切表格网格的氧热价。", 1, 2790, 2809, [199], ["metabolism.calorimetry.nprq"], some "metabolism.calorimetry.nprq_reference"⟩,
  ⟨"metabolism.calorimetry.oxygen_heat", "氧耗与氧热价求产热", "给定同一稳态实验区间非蛋白耗氧量及该模型适用的氧热价，二者乘积是相应热量；需统一升与毫升及千焦与焦耳。", 1, 2786, 2786, [198, 199, 200], ["metabolism.calorimetry.nprq_reference"], some "metabolism.calorimetry.oxygen_heat"⟩,
  ⟨"metabolism.calorimetry.protein_nitrogen", "尿氮与蛋白氧化量的教学关系", "经典间接测热模型以约16%的蛋白含氮质量比例，用尿氮质量除以0.16估计氧化蛋白质量；要求尿氮代表同时间的氧化氮损失。", 1, 2810, 2810, [199], ["metabolism.calorimetry.indirect"], some "metabolism.calorimetry.protein_nitrogen"⟩,
  ⟨"metabolism.calorimetry.nonprotein_correction", "经典间接测热的扣除步骤", "先以尿氮估计蛋白质氧化，再从总耗氧与总CO2生成中分别扣除蛋白质贡献，查非蛋白呼吸商及氧热价，最后计入蛋白产热。", 1, 2810, 2811, [199, 200], ["metabolism.calorimetry.protein_nitrogen", "metabolism.calorimetry.nprq_reference"], none⟩,
  ⟨"metabolism.calorimetry.simplified", "简化测热法的假设", "教材举例在特定基础状态用0.82近似非蛋白呼吸商，对应20.20 kJ/L；近似依赖所假定的实验条件。", 1, 2812, 2812, [200], ["metabolism.calorimetry.oxygen_heat"], none⟩,
  ⟨"metabolism.calorimetry.open_circuit", "开放气体分析法", "以进出气体的体积流量与气体组分求净氧摄取和二氧化碳排出，计算时需要统一测量基础，不能默认吸入和呼出体积完全相等。", 1, 2813, 2813, [200], ["metabolism.calorimetry.measurement"], none⟩,
  ⟨"metabolism.calorimetry.closed_circuit", "闭合式耗氧测量", "闭合装置在二氧化碳等被吸收时，气体容积的下降反映净氧耗；气体吸收和装置校准是原理的一部分。", 1, 2814, 2815, [200], ["metabolism.calorimetry.measurement"], none⟩,
  ⟨"metabolism.calorimetry.dlw", "双标记水法", "稳定同位素氘主要随水周转，氧18还进入二氧化碳周转；两者消除差异可用于估计二氧化碳生成，实际模型还需校正。", 1, 2816, 2826, [200, 201], ["metabolism.calorimetry.measurement"], none⟩,
  ⟨"metabolism.regulation.metabolic_factors", "能量代谢的主要影响因素", "肌肉工作、冷热条件、精神应激和餐后代谢均可改变单位时间能量转化；效应取决于具体生理条件。", 1, 2827, 2836, [201], ["metabolism.overview.energy_metabolism"], some "metabolism.regulation.metabolic_factors"⟩,
  ⟨"metabolism.regulation.activity", "肌肉活动与耗氧", "骨骼肌收缩增加ATP周转，随之改变氧消耗与产热；教材列出的各活动代谢率为群体示意而非个人预测。", 1, 2828, 2835, [201], ["metabolism.regulation.metabolic_factors"], none⟩,
  ⟨"metabolism.regulation.ambient", "环境温度与代谢", "较舒适的安静环境中代谢相对稳定，偏冷时肌紧张和产热反应可增强，极热时散热相关活动等也可能增大能量消耗。", 1, 2836, 2836, [201], ["metabolism.regulation.metabolic_factors"], none⟩,
  ⟨"metabolism.regulation.stress", "精神应激与代谢", "精神紧张可由非随意肌活动及交感、内分泌调节引起代谢变化，不等同于认知任务本身的能量需求。", 1, 2836, 2836, [201], ["metabolism.regulation.metabolic_factors"], none⟩,
  ⟨"metabolism.regulation.sda", "食物特殊动力作用", "消化、吸收、转运和储存营养物质涉及额外能量消耗，部分餐后产热亦可能关联褐色脂肪组织。", 1, 2836, 2836, [201], ["metabolism.regulation.metabolic_factors"], none⟩,
  ⟨"metabolism.regulation.sda_relative", "不同营养物质的餐后热效应", "在教材列举的典型条件下，蛋白质引起的相对餐后热效应高于糖与脂肪；该关系不代表总膳食方案或个人能量需求。", 1, 2836, 2836, [201], ["metabolism.regulation.sda"], none⟩,
  ⟨"metabolism.regulation.energy_balance", "能量稳态的生理含义", "在较长时间尺度，机体摄入、消耗及能量存储的变化互相联系；体重受多种因素影响，不能由简单短期能量算术直接预测。", 1, 2837, 2841, [202], ["metabolism.overview.energy_metabolism"], none⟩,
  ⟨"metabolism.regulation.hypothalamus", "下丘脑摄食调控", "经典教材将外侧和腹内侧区分别与摄食、饱感调控联系起来，实际摄食行为由弓状核等多区域神经网络共同形成。", 1, 2842, 2842, [202], ["metabolism.regulation.energy_balance"], none⟩,
  ⟨"metabolism.regulation.feeding_signals", "摄食行为的生理信号", "摄食调节整合胃肠充盈、激素、营养信号和高级神经输入；胃饥饿素等与摄食相关，瘦素连接长期储能反馈。", 1, 2842, 2844, [202], ["metabolism.regulation.hypothalamus"], some "metabolism.regulation.feeding_signals"⟩,
  ⟨"metabolism.regulation.meal_signals", "餐时饱感信号", "胃肠扩张经迷走传入改变中枢摄食状态，肠源性CCK参与餐时饱感调节。", 1, 2844, 2844, [202], ["metabolism.regulation.feeding_signals"], none⟩,
  ⟨"metabolism.regulation.leptin", "瘦素的长期反馈", "脂肪组织分泌瘦素，通过下丘脑神经网络等传达较长期的能量储存信息，而不是单纯的即时餐后饱感信号。", 1, 2844, 2844, [202], ["metabolism.regulation.feeding_signals"], none⟩,
  ⟨"metabolism.basal.definition", "基础代谢与基础代谢率", "基础代谢指排除主要短期干扰的基础状态中的能量代谢；基础代谢率是该状态的能量转化速率，与一般安静状态并不完全相同。", 1, 2845, 2846, [202, 203], ["metabolism.calorimetry.energy_rate"], none⟩,
  ⟨"metabolism.basal.conditions", "基础状态的实验标准", "教材定义的基础状态要求清醒放松、无明显近期活动及精神紧张等干扰，并尽量排除食物热效应与温度应激；仅描述测量条件，不是饮食或禁食建议。", 1, 2846, 2846, [202, 203], ["metabolism.basal.definition"], none⟩,
  ⟨"metabolism.basal.body_surface", "基础代谢率的面积标准化", "以单位体表面积、单位时间表达代谢率，有助于比较不同体型的测量结果，不能认为个人代谢仅由面积决定。", 1, 2846, 2848, [202, 203], ["metabolism.basal.definition"], none⟩,
  ⟨"metabolism.basal.surface_area", "Stevenson体表面积估算", "教材采用身高厘米和体重千克的线性估算式：面积平方米为0.0061乘身高加0.0128乘体重减0.1529；属于经验性模型。", 1, 2848, 2851, [203], ["metabolism.basal.body_surface"], some "metabolism.basal.surface_area"⟩,
  ⟨"metabolism.basal.age_sex", "基础代谢率的年龄与性别差异", "教材参考表按年龄和性别分组，基础代谢测量的平均值有组间差异；年龄、身体组成和测量条件需共同考虑。", 1, 2852, 2859, [203, 204], ["metabolism.basal.body_surface"], none⟩,
  ⟨"metabolism.basal.normalized_rate", "简化基础代谢测量算例", "教材基础状态例中用单位时间耗氧量乘20.20 kJ/L，再除以体表面积，得到单位面积的代谢率；不是每日摄入计算。", 1, 2860, 2864, [203], ["metabolism.basal.definition", "metabolism.calorimetry.simplified", "metabolism.basal.body_surface"], some "metabolism.basal.normalized_rate"⟩,
  ⟨"metabolism.basal.relative_rate", "基础代谢率相对参考值", "同单位实测代谢率减去参照均值，再除以该均值并乘100%，得到有符号的相对差异；不直接据此诊断。", 1, 2864, 2864, [203, 204], ["metabolism.basal.normalized_rate"], some "metabolism.basal.relative_rate"⟩,
  ⟨"metabolism.basal.hormonal", "激素与基础代谢", "甲状腺激素及其他体液调节因素影响组织代谢活动；基础代谢率变化并非任何单一疾病的充分证据。", 1, 2870, 2870, [204], ["metabolism.basal.definition"], none⟩,
  ⟨"metabolism.basal.ree", "静息能量消耗", "静息能量消耗描述安静状态下维持机体功能的能量支出，与严格基础状态的BMR有测量条件差别。", 1, 2871, 2871, [204], ["metabolism.basal.definition"], none⟩,
  ⟨"metabolism.temperature.concept", "体温及其稳态", "人体体温通过产热、散热及神经调节维持在相对稳定范围，生理学中的体温通常指核心温度平均水平。", 2, 2874, 2878, [204, 205], [], none⟩,
  ⟨"metabolism.temperature.core_shell", "体核和体表区域", "核心与表层并非固定解剖边界；寒冷时核心保温区域相对收缩、周边温差扩大，温热时核心区域相对扩大。", 2, 2876, 2882, [204, 205], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.temperature.core", "体核温度的特点", "核心器官产热不同但循环交换热量使其温度较接近，核心血液温度可作为整体核心温度的近似表征。", 2, 2882, 2882, [205], ["metabolism.temperature.core_shell"], none⟩,
  ⟨"metabolism.temperature.skin", "皮肤温度的部位差异", "皮肤温度受局部血流和环境影响明显，冷环境中手足等肢端变化通常比头部更加显著。", 2, 2880, 2882, [205], ["metabolism.temperature.core_shell"], none⟩,
  ⟨"metabolism.temperature.site_reference", "教材不同测量部位的体温参考值", "教材列出的直肠、口腔、腋窝温度参考区间不同；设备、测量方法与状态可能影响读数，不能把三个部位阈值直接互换。", 2, 2882, 2882, [205], ["metabolism.temperature.core"], some "metabolism.temperature.site_reference"⟩,
  ⟨"metabolism.temperature.other_sites", "其他体温测量部位", "食管部分温度、鼓膜温度可在适宜条件下反映深部温度，皮肤红外测温更易受表面环境影响；不同读数不完全等价。", 2, 2882, 2882, [205], ["metabolism.temperature.site_reference"], none⟩,
  ⟨"metabolism.temperature.circadian", "体温的昼夜节律", "体温具有内源性昼夜周期，教材描述凌晨相对较低、午后较高；视交叉上核参与节律调控。", 2, 2884, 2884, [205], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.temperature.menstrual", "月经周期的基础体温变化", "黄体期孕激素对体温调节产生影响，排卵后基础体温通常较卵泡期升高；单次体温变化不能确定排卵。", 2, 2884, 2885, [205, 206], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.temperature.age", "年龄对体温调节的影响", "新生儿温度调节系统发育尚不充分；年龄及基础代谢水平的变化也会影响测得体温和应对环境的能力。", 2, 2884, 2886, [205, 206], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.temperature.activity", "活动及应激对体温的影响", "活动产热和精神、餐后代谢可引起正常生理波动，应区分这些变化与病理性体温升高。", 2, 2887, 2888, [206], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.temperature.extremes", "过高或过低体温对功能的影响", "温度偏离适宜范围时会影响蛋白质结构、酶活性、神经和循环等功能；过度偏离可损伤组织。教材中的极限数据不用于自我处置。", 2, 2889, 2892, [206], ["metabolism.temperature.concept"], none⟩,
  ⟨"metabolism.heat.storage", "机体热量收支", "同一时段体热净储存由产热减去净向外散失的热给出；若两者相等则无净储热，不能仅由此预测具体核心温度。", 2, 2893, 2894, [206, 209], ["metabolism.temperature.concept"], some "metabolism.heat.storage"⟩,
  ⟨"metabolism.heat.organ_profile", "安静和活动时组织器官的产热分工", "教材示例中安静时内脏贡献最多，活动时骨骼肌成为主要产热组织；各组织份额随状态改变。", 2, 2895, 2904, [206, 207], ["metabolism.heat.storage"], some "metabolism.heat.organ_profile"⟩,
  ⟨"metabolism.heat.liver", "安静时肝脏的产热", "肝脏代谢较旺盛，在静息内脏产热中占重要位置，循环将生成的热带至其他部位。", 2, 2896, 2896, [206], ["metabolism.heat.organ_profile"], none⟩,
  ⟨"metabolism.heat.muscle", "活动时的骨骼肌产热", "肌肉张力和收缩增加ATP利用及产热；活动状态下骨骼肌的热贡献显著增加。", 2, 2896, 2905, [206, 207], ["metabolism.heat.organ_profile"], none⟩,
  ⟨"metabolism.heat.thermogenesis", "战栗与非战栗产热的机制", "战栗通过非随意骨骼肌收缩产生热；非战栗产热通过提高组织代谢，褐色脂肪的线粒体解偶联是重要机制。", 2, 2905, 2907, [207], ["metabolism.heat.storage"], some "metabolism.heat.thermogenesis"⟩,
  ⟨"metabolism.heat.shivering", "战栗前肌紧张和战栗", "冷刺激可先提高肌张力，继而诱发屈伸肌节律性非随意活动，外功很少而热释放增加。", 2, 2905, 2905, [207], ["metabolism.heat.thermogenesis"], none⟩,
  ⟨"metabolism.heat.brown_adipose", "褐色脂肪与非战栗产热", "褐色脂肪线粒体内膜的解偶联蛋白允许质子回流，将部分质子梯度的能量以热释放，而不耦联ATP合成。", 2, 2905, 2907, [207], ["metabolism.heat.thermogenesis"], none⟩,
  ⟨"metabolism.heat.neonatal", "新生儿非战栗产热", "新生儿战栗反应尚不完善，较丰富的褐色脂肪组织是寒冷环境中维持体热的重要效应器。", 2, 2896, 2896, [206, 207], ["metabolism.heat.brown_adipose"], none⟩,
  ⟨"metabolism.heat.neural_control", "产热活动的神经调控", "冷刺激可经中枢输出推动骨骼肌战栗，也可经交感神经及儿茶酚胺相关调节增强代谢性产热。", 2, 2907, 2909, [207], ["metabolism.heat.thermogenesis"], none⟩,
  ⟨"metabolism.heat.endocrine_control", "非战栗产热的体液调控", "下丘脑-垂体-甲状腺轴参与较长期的代谢性产热调节，甲状腺激素及儿茶酚胺影响线粒体和相关代谢蛋白。", 2, 2907, 2909, [207], ["metabolism.heat.brown_adipose"], none⟩,
  ⟨"metabolism.heat.loss_sites", "机体的主要散热部位", "皮肤是主要交换热量的界面，呼吸和排泄等也携带部分热；内部产热需经体内热转移到达散热界面。", 2, 2910, 2911, [207, 208], ["metabolism.heat.storage"], none⟩,
  ⟨"metabolism.heat.transfer_modes", "四种热交换方式", "辐射借热辐射交换，传导借物体接触， 对流借流体运动，蒸发通过水汽化吸热；它们可同时发生。", 2, 2911, 2913, [207, 208], ["metabolism.heat.loss_sites"], some "metabolism.heat.transfer_modes"⟩,
  ⟨"metabolism.heat.radiation", "辐射散热的原理", "辐射热交换的方向依赖皮肤与周围辐射环境的温度关系，交换量还受有效面积等影响。", 2, 2911, 2911, [207, 208], ["metabolism.heat.transfer_modes"], none⟩,
  ⟨"metabolism.heat.conduction", "传导热交换的原理", "直接接触的物体之间因温差发生热传递，接触面积及导热性能影响热流大小。", 2, 2911, 2912, [207, 208], ["metabolism.heat.transfer_modes"], none⟩,
  ⟨"metabolism.heat.convection", "对流热交换的原理", "流体的运动更换皮肤附近的流体层，对流交换受皮肤与流体温差、流速及有效面积等因素影响。", 2, 2912, 2912, [208], ["metabolism.heat.transfer_modes"], none⟩,
  ⟨"metabolism.heat.dry_direction", "非蒸发热交换的方向", "在正传热系数的简化模型中，适当的环境对应温度低于皮肤则向外传热，高于皮肤则向内，温度相同无该项净热流。", 2, 2911, 2913, [207, 208], ["metabolism.heat.transfer_modes"], some "metabolism.heat.dry_direction"⟩,
  ⟨"metabolism.heat.evaporation", "水蒸发的近似潜热换算", "教材以正常体温附近实际蒸发的水计算，约每克带走2.43千焦热；已分泌但未蒸发的汗不等于蒸发散热量。", 2, 2913, 2913, [208], ["metabolism.heat.transfer_modes"], some "metabolism.heat.evaporation"⟩,
  ⟨"metabolism.heat.hot_environment", "高温环境中蒸发的意义", "当各干性热交换对应的环境温度不低于皮肤温度时，这些方式不能净向外散热；水蒸发仍可带走热，能力受湿度等限制。", 2, 2913, 2913, [208, 209], ["metabolism.heat.evaporation", "metabolism.heat.dry_direction"], none⟩,
  ⟨"metabolism.heat.insensible", "不感蒸发", "水可持续由皮肤和呼吸道黏膜被动蒸发，与汗腺主动分泌不同；体表面积和生理状态等影响其通量。", 2, 2914, 2916, [208], ["metabolism.heat.evaporation"], none⟩,
  ⟨"metabolism.heat.sweating", "出汗的类型", "小汗腺温热性分泌参与体温稳态；情绪及口腔感觉刺激也可诱发局部出汗。被动的不感蒸发不是汗腺活动。", 2, 2914, 2919, [208], ["metabolism.heat.evaporation"], some "metabolism.heat.sweating"⟩,
  ⟨"metabolism.heat.glands", "大小汗腺的功能差异", "小汗腺广泛分布，是人体主动蒸发散热的关键效应器；大汗腺多在特定区域，与典型温热调节关系较小。", 2, 2917, 2917, [208], ["metabolism.heat.sweating"], none⟩,
  ⟨"metabolism.heat.sweat_duct", "汗液形成与导管重吸收", "分泌部形成近等渗的原汗，经过导管时NaCl重吸收，使最终汗液通常低渗；盐分重吸收受醛固酮等影响。", 2, 2918, 2918, [208], ["metabolism.heat.glands"], some "metabolism.heat.sweat_duct"⟩,
  ⟨"metabolism.heat.sweat_flow", "汗液流速与电解质浓度", "分泌速度增大时，导管重吸收NaCl的相对程度可下降，最终汗液的盐浓度因而可能升高，具体值取决于生理适应。", 2, 2918, 2918, [208], ["metabolism.heat.sweat_duct"], none⟩,
  ⟨"metabolism.heat.sweat_neural", "温热性出汗的神经调节", "人体温热性出汗通常由交感胆碱能纤维驱动，末梢ACh作用于汗腺M受体促进分泌。", 2, 2919, 2920, [208, 209], ["metabolism.heat.sweating"], none⟩,
  ⟨"metabolism.heat.skin_flow", "皮肤血流的热调节", "温热环境时皮肤血管张力通常降低、血流增加，将热带至体表；冷环境交感缩血管作用可减少核心热向表层转移。", 2, 2920, 2920, [209], ["metabolism.heat.loss_sites"], some "metabolism.heat.skin_flow"⟩,
  ⟨"metabolism.heat.countercurrent", "四肢的逆流热交换", "相邻反向流动的动静脉能够交换热量，冷环境中有助于减少核心热量经肢端丢失。", 2, 2920, 2920, [209], ["metabolism.heat.skin_flow"], none⟩,
  ⟨"metabolism.control.autonomic_behavior", "自主性与行为性体温调节", "自主性调节经神经及效应器改变产热和散热，行为性调节通过改变人与环境的接触条件参与热稳态，两类机制互补。", 2, 2922, 2925, [209, 211], ["metabolism.heat.storage"], none⟩,
  ⟨"metabolism.control.feedback", "体温负反馈与前馈", "外周和中枢感受温度变化，下丘脑整合后调节产热和散热；前馈信息可提前引发调节反应，减少扰动幅度。", 2, 2925, 2925, [209], ["metabolism.control.autonomic_behavior"], none⟩,
  ⟨"metabolism.control.peripheral_sensor", "外周温度感受器", "皮肤及部分组织存在冷热敏感神经末梢，各自有敏感温度范围，并对温度变动速度敏感，不能假设放电与温度全局线性。", 2, 2928, 2928, [210], ["metabolism.control.feedback"], none⟩,
  ⟨"metabolism.control.central_sensor", "中枢温敏神经元", "在各自适用的局部温度范围内，热敏神经元随温度升高放电增强，冷敏神经元随温度降低放电增强。", 2, 2929, 2929, [210], ["metabolism.control.feedback"], some "metabolism.control.central_sensor"⟩,
  ⟨"metabolism.control.molecular_sensor", "温度信号的分子感受", "部分TRP家族和双孔钾通道参与温度感受，但温度感受机制具有分子和组织特异性。", 2, 2930, 2930, [210], ["metabolism.control.peripheral_sensor"], none⟩,
  ⟨"metabolism.control.hypothalamus", "下丘脑体温调节中枢", "视前区-下丘脑前部是重要体温整合区域，接受局部和来自外周等部位的信息，并协调产热散热效应。", 2, 2931, 2931, [210], ["metabolism.control.central_sensor"], none⟩,
  ⟨"metabolism.control.setpoint", "体温调定点负反馈模型", "在简化完整的调定点模型中，核心温度低于设定参考值时增加产热、减少散热，反之降低产热并增加散热；无偏差时理想平衡。", 2, 2932, 2938, [210, 211], ["metabolism.control.feedback", "metabolism.control.hypothalamus"], some "metabolism.control.setpoint"⟩,
  ⟨"metabolism.control.resetting", "调定点重设的概念", "调温系统的参考值可发生变化；教材用热敏和冷敏神经元反应曲线交点的变化来解释调定点重设。", 2, 2933, 2938, [210, 211], ["metabolism.control.setpoint"], none⟩,
  ⟨"metabolism.control.temperature_elevation", "调节性与非调节性体温升高", "致热原相关体温调节参考值上移属于调节性升高；散热不足或调节功能障碍导致的升高不依赖这种上移。仅比较机制，不作为诊断。", 2, 2933, 2938, [210, 211], ["metabolism.control.resetting"], some "metabolism.control.temperature_elevation"⟩,
  ⟨"metabolism.control.fever_rise", "发热上升阶段的调温解释", "若参考值上移而实际温度仍低于新参考值，负反馈可产生抑制散热与增加产热的反应，即便实际温度并不低于原先水平。", 2, 2933, 2938, [210, 211], ["metabolism.control.setpoint", "metabolism.control.temperature_elevation"], none⟩,
  ⟨"metabolism.control.fever_fall", "调定点回落后的调温解释", "若参考值回落到实际温度之下，调温系统倾向加强散热及减少产热；这只说明机制，不涉及退热药或个人处置。", 2, 2933, 2938, [210, 211], ["metabolism.control.setpoint", "metabolism.control.temperature_elevation"], none⟩,
  ⟨"metabolism.control.behavioral", "行为性调节与热舒适", "热舒适是高级神经中枢整合温度信息后的主观感受，行为性调节与自主调节共同影响热平衡。", 2, 2939, 2940, [211], ["metabolism.control.autonomic_behavior"], none⟩,
  ⟨"metabolism.control.acclimatization", "热习服与冷习服", "长期环境变化可引起体温调节机制的适应性改变；热习服常涉及出汗阈值和汗液盐量，冷习服可能涉及代谢性产热与绝热适应。", 2, 2941, 2944, [211], ["metabolism.control.feedback"], some "metabolism.control.acclimatization"⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 30000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 30000 in
theorem everySectionCovered :
    ([1,2] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 30000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 2 ∧ 2756 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 2956) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (196 ≤ p ∧ p ≤ 212))) = true := by
  decide

set_option maxRecDepth 30000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 104 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 30 := by decide

end MetabolismCatalog
