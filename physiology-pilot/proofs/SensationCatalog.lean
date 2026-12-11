import Std

namespace SensationCatalog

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
  ⟨"sensation.general.receptor_stimulus", "感受器与适宜刺激", "不同感受器对于特定的能量形式最敏感；光、机械、化学和温度刺激分别由相应感受器优先转导。伤害感受器可以对多种潜在损伤刺激起反应。", 1, 3562, 3568, [242, 243], [], some "sensation.general.receptor_stimulus"⟩,
  ⟨"sensation.general.transduction", "感觉换能与动作电位发生部位", "感觉末梢、毛细胞和感光细胞均可产生等级性电位，但动作电位的发生部位不同：典型感觉末梢在同一传入神经的触发区发放，毛细胞经突触驱动传入纤维，视网膜直接通路经双极细胞到神经节细胞输出。", 1, 3569, 3582, [243], ["sensation.general.receptor_stimulus"], some "sensation.general.transduction"⟩,
  ⟨"sensation.general.encoding", "刺激的四类编码", "感觉性质依赖特异传入线路，部位依赖感受野与拓扑；强度依赖放电频率及被募集的感受单位数，时间依赖放电的时程和模式。", 1, 3583, 3587, [243, 244, 245], ["sensation.general.transduction"], some "sensation.general.encoding"⟩,
  ⟨"sensation.general.adaptation", "快慢适应感受器", "刺激持续不变时，感觉传入放电可能逐步减弱。快适应系统突出变化，慢适应系统保留持续刺激信息；适应不等价于病理性失能。", 1, 3588, 3601, [244, 245], ["sensation.general.encoding"], some "sensation.general.adaptation"⟩,
  ⟨"sensation.general.threshold", "触发区阈值模型", "在指定的理想触发区比较局部膜电位和阈电位；达到阈值可以触发动作电位。不能把远端感受器电位直接代替触发区膜电位。", 1, 3573, 3582, [243, 244, 245], ["sensation.general.transduction"], some "sensation.general.threshold"⟩,
  ⟨"sensation.general.receptor_definition", "感受器与感觉器官", "感受器是能感知内外环境变化的特化神经末梢或细胞；感觉器官还包括服务于刺激收集和传递的附属结构。", 1, 3560, 3565, [242], [], none⟩,
  ⟨"sensation.general.graded", "等级性电位和全或无放电", "换能部位的电位变化幅度随刺激变化，可以随距离衰减；典型传入神经动作电位则属全或无且能传播。", 1, 3573, 3582, [243], ["sensation.general.transduction"], none⟩,
  ⟨"sensation.general.receptive_field", "感觉单位与感受野", "一个传入神经元及其联系的外周感受器构成感觉单位，其能够响应刺激的空间区域构成感受野。", 1, 3586, 3587, [244], [], none⟩,
  ⟨"sensation.general.labeled_line", "特异传入线路", "同一传入线路即便被非适宜刺激激活，所引起的感觉也与该线路的中枢联系有关；感觉性质不是由动作电位波形单独表示。", 1, 3603, 3604, [245], ["sensation.general.encoding"], none⟩,
  ⟨"sensation.general.central_field", "中枢感受野", "中枢感觉细胞接收多个外周感受器输入，能改变其活动的这些输入对应的区域构成其中枢感受野。", 1, 3605, 3606, [245], ["sensation.general.receptive_field"], none⟩,
  ⟨"sensation.general.lateral_inhibition", "侧向抑制与对比", "强烈兴奋的感觉通路抑制相邻通路，可突出刺激边缘并增加空间对比。", 1, 3609, 3611, [245], ["sensation.general.central_field"], none⟩,
  ⟨"sensation.general.pathway", "感觉产生的层次", "感受器换能、传入神经传导、中枢接替与整合共同形成感觉，外周放电本身不是主观体验。", 1, 3612, 3614, [245, 246], ["sensation.general.transduction"], none⟩,
  ⟨"sensation.somatic.touch_receptor", "四种皮肤机械感受器", "小感受野中麦斯纳快适应、默克尔慢适应；大感受野中环层小体快适应、鲁菲尼慢适应，分别突出动态触碰、静态精细形态、高频振动及皮肤牵拉。", 2, 3620, 3630, [246, 247], ["sensation.general.adaptation", "sensation.general.receptive_field"], some "sensation.somatic.touch_receptor"⟩,
  ⟨"sensation.somatic.proprioceptor", "本体感觉感受器", "肌梭主要报告肌长及其改变，腱器官主要报告张力，关节感受器参与报告关节运动和位置。", 2, 3645, 3646, [249], [], some "sensation.somatic.proprioceptor"⟩,
  ⟨"sensation.somatic.thermal_sensor", "温度觉代表通道", "TRPV1可被热与辣椒素激活，TRPM8可被冷却与薄荷醇激活；温度感知还涉及多种其他通道。", 2, 3634, 3644, [248, 249], [], some "sensation.somatic.thermal_sensor"⟩,
  ⟨"sensation.somatic.pain_fiber", "快痛和慢痛", "经典快痛多由有髓Aδ纤维传入，尖锐且较容易定位；慢痛多由无髓C纤维传入，呈持续性钝痛或灼痛且定位较差。", 2, 3647, 3653, [249, 250], [], some "sensation.somatic.pain_fiber"⟩,
  ⟨"sensation.somatic.gate", "脊髓背角痛觉闸门", "简化闸门中，非伤害性Aβ输入兴奋抑制性中间神经元，减弱投射神经元活动；伤害性C/Aδ输入既兴奋传递细胞，又可解除其抑制。", 2, 3654, 3655, [250], ["sensation.somatic.pain_fiber"], some "sensation.somatic.gate"⟩,
  ⟨"sensation.somatic.descending", "RVM下行调制", "脑干下行系统既能抑制痛觉传递，也能促进传递；RVM中的on细胞代表促进作用，off细胞代表抑制作用。", 2, 3656, 3656, [250, 251], ["sensation.somatic.gate"], some "sensation.somatic.descending"⟩,
  ⟨"sensation.visceral.pain_type", "内脏痛和壁层痛", "典型真性内脏痛定位较弥散；壁层浆膜等由躯体感觉传入支配的疼痛更易局限。", 2, 3671, 3673, [252, 253], [], some "sensation.visceral.pain_type"⟩,
  ⟨"sensation.visceral.referred_pain", "牵涉痛机制", "内脏与躯体传入可在同一中枢投射神经元会聚，或由内脏输入易化躯体感觉通路；二者均为解释牵涉痛的机制模型，并非诊断规则。", 2, 3673, 3675, [253], ["sensation.visceral.pain_type"], some "sensation.visceral.referred_pain"⟩,
  ⟨"sensation.somatic.piezo", "机械门控Piezo通道", "膜受机械变形可激活机械敏感阳离子通道，产生去极化换能电流；Piezo家族是代表性通道。", 2, 3620, 3622, [246, 247], ["sensation.general.transduction"], none⟩,
  ⟨"sensation.somatic.touch_threshold", "触觉阈", "产生可觉察触感的最小点状机械刺激受感受野、皮肤性质与感受器分布影响。", 2, 3623, 3633, [246, 247, 248], ["sensation.somatic.touch_receptor"], none⟩,
  ⟨"sensation.somatic.two_point", "两点辨别阈", "两个彼此邻近的刺激能被分辨为两点的最小间距，是触觉空间分辨的指标；手指等高密度小感受野区域辨别能力通常较强。", 2, 3633, 3633, [248], ["sensation.general.lateral_inhibition", "sensation.somatic.touch_receptor"], none⟩,
  ⟨"sensation.somatic.thermal_fibers", "冷热觉的传入", "冷热信号具有相对独立的感受系统，温度感受涉及不同类型传入纤维和多种温敏离子通道。", 2, 3635, 3644, [248, 249], ["sensation.somatic.thermal_sensor"], none⟩,
  ⟨"sensation.somatic.proprioception_role", "本体感觉与运动调节", "深部组织传入提供躯体部位的位置和运动信息，参与姿势及运动控制。", 2, 3645, 3646, [249], ["sensation.somatic.proprioceptor"], none⟩,
  ⟨"sensation.somatic.nociception", "伤害感受与疼痛", "伤害感受是对潜在或实际组织损伤的神经处理，疼痛则还包含主观感觉和情绪体验。", 2, 3647, 3648, [249], [], none⟩,
  ⟨"sensation.somatic.inflammatory_mediators", "内源性致痛介质", "组织损伤和炎症可释放或生成多种致痛与敏化介质，使伤害感受器更易兴奋；不同介质作用不完全相同。", 2, 3648, 3652, [249], ["sensation.somatic.nociception"], none⟩,
  ⟨"sensation.somatic.central_pain", "痛觉中枢整合", "痛觉不仅包含刺激部位与强弱，还包含情感和认知成分；丘脑及多个皮层区共同参与。", 2, 3653, 3653, [250], ["sensation.somatic.nociception"], none⟩,
  ⟨"sensation.somatic.itch", "痒觉的性质与传入", "痒是伴有搔抓倾向的感觉，存在组胺相关与非组胺相关换能途径，不宜把所有痒归因于一种受体。", 2, 3657, 3658, [251], [], none⟩,
  ⟨"sensation.somatic.itch_central", "痒觉的中枢处理", "多类脊髓神经元接替痒觉信号，包括表达GRPR的细胞；脊髓丘脑和脊髓臂旁核等通路参与传递，并受下行调制。", 2, 3659, 3661, [252], ["sensation.somatic.itch"], none⟩,
  ⟨"sensation.visceral.receptors", "内脏感受器形态和刺激", "内脏感觉末梢可呈游离末梢、缠络等形态，感受器响应内脏牵张、压力及化学环境变化。", 2, 3663, 3667, [252], [], none⟩,
  ⟨"sensation.visceral.reflex", "内脏感觉与内稳态", "许多内脏传入不形成清楚的主观感受，而用于调节自主神经及内环境。", 2, 3663, 3670, [252], ["sensation.visceral.receptors"], none⟩,
  ⟨"sensation.visceral.projection", "内脏感觉中枢投射", "内脏传入经脊髓或脑干等中枢换元，与躯体感觉、自主调节及情绪相关区域联系。", 2, 3668, 3670, [252], ["sensation.visceral.receptors"], none⟩,
  ⟨"sensation.visceral.noxious_stimulus", "内脏伤害刺激", "中空脏器的牵张、过度扩张、痉挛、缺血及炎症是典型内脏伤害刺激，不能简单套用皮肤针刺的敏感性。", 2, 3672, 3673, [252, 253], ["sensation.visceral.pain_type"], none⟩,
  ⟨"sensation.vision.optics.image_size", "简化眼成像大小", "取节点至视网膜距离15 mm，像高的绝对值等于物高乘以15再除以自节点量起的物距；单位配对后可精确计算。", 3, 3681, 3687, [254], [], some "sensation.vision.optics.image_size"⟩,
  ⟨"sensation.vision.optics.accommodation", "远近调节的力学改变", "看近时睫状肌收缩使悬韧带张力下降，晶状体更凸，折光能力增强；看远时相对相反。", 3, 3688, 3697, [255], [], some "sensation.vision.optics.accommodation"⟩,
  ⟨"sensation.vision.optics.refraction", "常见屈光状态原理", "未调节的正视眼平行光聚焦于视网膜；近视焦点靠前、远视靠后，散光各主经线折光不同。老视主要为调节能力下降，非等同远视。", 3, 3697, 3706, [255, 256], ["sensation.vision.optics.accommodation"], some "sensation.vision.optics.refraction"⟩,
  ⟨"sensation.vision.pupil.light_reflex", "瞳孔直接和间接对光反射", "双侧传入和传出正常时，单眼光照增强可引起两侧瞳孔缩小。该规律不等同于临床瞳孔检查诊断。", 3, 3698, 3698, [256], [], some "sensation.vision.pupil.light_reflex"⟩,
  ⟨"sensation.vision.aqueous.flow", "房水循环主通路", "睫状突生成房水，经后房、瞳孔、前房、小梁网、Schlemm管流向静脉；另有其他排出途径。", 3, 3707, 3716, [256, 257], [], some "sensation.vision.aqueous.flow"⟩,
  ⟨"sensation.vision.retina.cell", "视觉细胞与基本功能", "感光细胞、双极和神经节细胞构成主要直接信号链，水平与无长突细胞调节侧向及局部信号，色素上皮支持感光功能。", 3, 3719, 3729, [257, 258, 259, 263], [], some "sensation.vision.retina.cell"⟩,
  ⟨"sensation.vision.retina.rod_cone", "视杆与视锥系统比较", "视杆系统对弱光敏感而精细分辨较差，不负责颜色辨别；视锥系统适于较亮条件下的细节和颜色视觉。", 3, 3730, 3734, [259, 260], ["sensation.vision.retina.cell"], some "sensation.vision.retina.rod_cone"⟩,
  ⟨"sensation.vision.retina.region", "感光细胞的区域分布", "中央凹中心以视锥为主且无视杆，周边视网膜富含视杆；视神经乳头无感光细胞，形成生理盲点。", 3, 3730, 3732, [259, 260], ["sensation.vision.retina.rod_cone"], some "sensation.vision.retina.region"⟩,
  ⟨"sensation.vision.phototransduction.state", "光照与黑暗的电位和递质", "黑暗中cGMP较高、CNG通道开放维持暗电流，视杆相对去极化并持续递质释放；光使cGMP降低、通道关闭，细胞超极化、释放减少。", 3, 3742, 3756, [261], ["sensation.vision.retina.rod_cone"], some "sensation.vision.phototransduction.state"⟩,
  ⟨"sensation.vision.phototransduction.step", "视杆光电换能级联", "光诱发视黄醛异构和视紫红质激活，转导蛋白激活PDE，降低cGMP并关闭阳离子通道，产生超极化和递质释放下降。", 3, 3735, 3737, [260, 261, 262], ["sensation.vision.phototransduction.state"], some "sensation.vision.phototransduction.step"⟩,
  ⟨"sensation.vision.color.cone_peak", "三种视锥的参考吸收峰", "本版教材三类视锥色素吸收峰近似报告为564、534、420 nm；各类光谱响应存在重叠，不能把某类视锥看成单一颜色的专属检测器。", 3, 3768, 3774, [262, 263], ["sensation.vision.retina.rod_cone"], some "sensation.vision.color.cone_peak"⟩,
  ⟨"sensation.vision.color.encoding", "三色与对立色编码", "三类视锥响应比例在感光层提供颜色信息，后续神经元对信号作对立通道比较，两种理论对应不同处理层次。", 3, 3770, 3777, [262, 263], ["sensation.vision.color.cone_peak"], some "sensation.vision.color.encoding"⟩,
  ⟨"sensation.vision.retina.center_surround", "ON/OFF中心周边拮抗", "经典中心周边感受野内，ON中心受光增强放电而周边受光减弱，OFF中心的方向相反；用于突出空间对比。", 3, 3780, 3780, [263], ["sensation.general.lateral_inhibition", "sensation.vision.retina.cell"], some "sensation.vision.retina.center_surround"⟩,
  ⟨"sensation.vision.pathway.retinal_projection", "鼻侧交叉颞侧不交叉", "鼻侧视网膜神经节细胞轴突在视交叉跨越中线；颞侧纤维留在同侧，与对眼鼻侧纤维组成视束。", 3, 3782, 3789, [264], ["sensation.vision.retina.cell"], some "sensation.vision.pathway.retinal_projection"⟩,
  ⟨"sensation.vision.pathway.field_projection", "左右半视野的对侧投射", "左侧半视野信息由双眼相应半视网膜汇入右视束并到达右侧初级视觉皮层；右半视野反向。区分眼别与半视野。", 3, 3782, 3789, [264], ["sensation.vision.pathway.retinal_projection"], some "sensation.vision.pathway.field_projection"⟩,
  ⟨"sensation.vision.pathway.lesion", "理想横断位置与视野缺损", "理想化完全单侧视神经中断导致同侧单眼缺失；交叉中线中断影响双颞侧视野；视束中断造成对侧同向偏盲。", 3, 3782, 3786, [264], ["sensation.vision.pathway.field_projection"], some "sensation.vision.pathway.lesion"⟩,
  ⟨"sensation.vision.optics.acuity", "视敏度与最小视角", "十进制视力是最小可分辨视角（以角分计）的倒数，1角分对应1.0；几何分辨模型不是个体眼科评定。", 3, 3792, 3797, [265], ["sensation.vision.optics.image_size"], some "sensation.vision.optics.acuity"⟩,
  ⟨"sensation.vision.adaptation", "暗适应与明适应", "从亮到暗需恢复光敏感性，早期视锥起作用而长期由视杆主导；从暗到亮适应一般更快，涉及色素光解和神经调节。", 3, 3798, 3801, [265], ["sensation.vision.phototransduction.state"], some "sensation.vision.adaptation"⟩,
  ⟨"sensation.vision.stereopsis", "立体视觉的线索", "双眼视觉利用两眼观察位置略有不同形成的视网膜图像差异获取深度；单眼也可借助透视等线索感知空间。", 3, 3806, 3808, [266], ["sensation.vision.pathway.field_projection"], some "sensation.vision.stereopsis"⟩,
  ⟨"sensation.vision.optics.media", "眼的折光媒质", "角膜、房水、晶状体和玻璃体构成透光折射系统，角膜贡献较大的固定折光能力，晶状体承担重要的可调部分。", 3, 3680, 3681, [254], [], none⟩,
  ⟨"sensation.vision.optics.reduced_eye", "简化眼的几何假设", "以单一等效折光界面、眼轴20 mm及等效曲率半径5 mm描述标准化简化眼，节点至视网膜约15 mm。", 3, 3681, 3686, [254], ["sensation.vision.optics.media"], none⟩,
  ⟨"sensation.vision.optics.image_inversion", "倒像与视野空间", "物体经过眼折光系统形成倒立的实像；视野上下与视网膜上下相反，左右亦作反向映射。", 3, 3682, 3686, [254, 264], ["sensation.vision.optics.image_size", "sensation.vision.pathway.field_projection"], none⟩,
  ⟨"sensation.vision.optics.near_triad", "近反应三联", "看近物时同时发生晶状体调节、双眼集合和瞳孔相对缩小，有利于近物成像和双眼融合。", 3, 3688, 3697, [255], ["sensation.vision.optics.accommodation"], none⟩,
  ⟨"sensation.vision.optics.near_point", "近点与调节能力", "能清楚成像的最近物距反映调节储备；晶状体弹性随年龄减弱可使近点远移。", 3, 3697, 3697, [255], ["sensation.vision.optics.accommodation"], none⟩,
  ⟨"sensation.vision.pupil.pathway", "对光反射神经线路", "典型缩瞳线路从视网膜经视神经至顶盖前区，投射双侧动眼神经副核，再经动眼神经副交感纤维及睫状神经节至瞳孔括约肌。", 3, 3698, 3698, [256], ["sensation.vision.pupil.light_reflex"], none⟩,
  ⟨"sensation.vision.pupil.aperture", "瞳孔光阑效应", "瞳孔口径影响入眼光通量及景深；缩小光阑可以减少部分离轴光造成的像差，但过小也受衍射等因素限制。", 3, 3697, 3698, [255, 256], ["sensation.vision.optics.near_triad"], none⟩,
  ⟨"sensation.vision.aqueous.function", "眼内房水生理作用", "房水支持无血管结构的营养和一定眼球形态，生成与外流的动态平衡参与维持眼压。", 3, 3708, 3709, [256, 257], ["sensation.vision.aqueous.flow"], none⟩,
  ⟨"sensation.vision.aqueous.outflow_resistance", "房水外流阻力与眼压", "若生成及其他条件不变，外流阻力升高可使眼内压上升；青光眼并不由单个眼压数字定义，不能据此诊断。", 3, 3709, 3716, [257], ["sensation.vision.aqueous.flow"], none⟩,
  ⟨"sensation.vision.retina.rpe", "视网膜色素上皮", "色素上皮吸收散射光、支持感光细胞代谢并参与外段膜盘处理与视觉色素再生。", 3, 3720, 3720, [257, 260, 261], ["sensation.vision.retina.cell"], none⟩,
  ⟨"sensation.vision.retina.outer_segment", "感光细胞外段", "外段携带感光色素及信号转导结构；视杆膜盘提供丰富的膜面积用于光响应。", 3, 3725, 3730, [258, 259], ["sensation.vision.retina.cell"], none⟩,
  ⟨"sensation.vision.retina.convergence", "视网膜会聚与分辨", "多感光细胞会聚可提高弱光信号灵敏度却牺牲空间定位；中央凹的较低会聚支持高分辨。", 3, 3730, 3734, [259, 260], ["sensation.vision.retina.region"], none⟩,
  ⟨"sensation.vision.phototransduction.rhodopsin", "视紫红质组成与光异构", "视紫红质由视蛋白与11-顺型视黄醛结合；吸收光子促使视黄醛转为全反型，引发蛋白构象和信号转导变化。", 3, 3735, 3741, [260, 261], ["sensation.vision.phototransduction.step"], none⟩,
  ⟨"sensation.vision.phototransduction.visual_cycle", "视觉色素再生", "光反应后的视黄醛经代谢和异构过程恢复11-顺型，并与视蛋白结合；色素上皮参与该循环。", 3, 3736, 3741, [260, 261], ["sensation.vision.retina.rpe", "sensation.vision.phototransduction.rhodopsin"], none⟩,
  ⟨"sensation.vision.phototransduction.dark_current", "暗电流的离子基础", "暗处外段CNG通道允许阳离子内流，内段仍有钾外流，两者共同决定较去极化的膜电位。", 3, 3742, 3753, [261], ["sensation.vision.phototransduction.state"], none⟩,
  ⟨"sensation.vision.phototransduction.amplification", "光信号级联放大", "一个活化的视紫红质可启动多个下游分子，PDE水解多分子cGMP，使少量光子产生较明显的受体电位变化。", 3, 3754, 3759, [261, 262], ["sensation.vision.phototransduction.step"], none⟩,
  ⟨"sensation.vision.phototransduction.calcium_feedback", "Ca²⁺负反馈", "光照关闭CNG通道减少Ca²⁺内流，胞内钙降低后削弱对cGMP合成的抑制，参与恢复感光敏感性。", 3, 3760, 3767, [262], ["sensation.vision.phototransduction.state"], none⟩,
  ⟨"sensation.vision.color.spectral_overlap", "视锥光谱重叠", "视锥响应取决于波长与刺激强度；多类视锥响应的相对比例比单一视锥的放电更适合编码颜色。", 3, 3768, 3774, [262, 263], ["sensation.vision.color.cone_peak"], none⟩,
  ⟨"sensation.vision.color.opponent", "对立色通道", "后续视觉神经元可对不同波段信号表现相反极性的响应，从而形成对立色信息。", 3, 3772, 3777, [263], ["sensation.vision.color.encoding"], none⟩,
  ⟨"sensation.vision.retina.output", "视网膜神经节输出", "主要视觉输出通过神经节细胞的轴突及其动作电位传离视网膜；感光细胞和双极细胞通常以等级性电位传递。", 3, 3780, 3782, [263, 264], ["sensation.vision.retina.cell"], none⟩,
  ⟨"sensation.vision.pathway.lgn", "外侧膝状体与视辐射", "主要有意识视觉通路依次经过视神经、视交叉、视束、外侧膝状体和视辐射，最后到枕叶初级视皮层。", 3, 3782, 3789, [264], ["sensation.vision.pathway.retinal_projection"], none⟩,
  ⟨"sensation.vision.pathway.retinotopy", "视皮层距状沟投射规律", "视网膜上半对应距状沟上缘，下半对应下缘；中央凹投射偏后、周边投射偏前，视野投射则因光学倒像而反向。", 3, 3782, 3789, [264], ["sensation.vision.pathway.lgn"], none⟩,
  ⟨"sensation.vision.pathway.feature_processing", "视觉特征的中枢处理", "初级视皮层神经元可选择性响应方向、运动及空间频率等特征，后续脑区进一步形成物体、空间与运动知觉。", 3, 3790, 3790, [264, 265], ["sensation.vision.pathway.lgn"], none⟩,
  ⟨"sensation.vision.optics.log_scale", "对数视力表级差", "相邻级别的视标线性尺寸比为10^0.1，约1.2589；对数尺度保持相邻行级差一致。", 3, 3793, 3797, [265], ["sensation.vision.optics.acuity"], none⟩,
  ⟨"sensation.vision.adaptation.dark_curve", "暗适应的双相性", "进入暗环境后，较早阶段的敏感性恢复主要体现视锥，随后视杆系统继续提高弱光敏感性。", 3, 3798, 3800, [265], ["sensation.vision.adaptation"], none⟩,
  ⟨"sensation.vision.field.definition", "视野与视盘盲点", "单眼保持注视位置不变时能够观察的空间范围称视野；视盘无感光细胞对应生理盲点。", 3, 3802, 3803, [265], ["sensation.vision.retina.region"], none⟩,
  ⟨"sensation.vision.afterimage", "视觉后像", "刺激撤除后仍可能短暂保留视觉体验；后像的亮暗或色彩关系可与原刺激同向或相反。", 3, 3804, 3805, [266], [], none⟩,
  ⟨"sensation.vision.fusion", "闪烁融合概念", "间歇视觉信号在较高重复频率下可被感知为连续，临界频率依赖刺激亮度及观察条件，非固定常量。", 3, 3804, 3805, [266], [], none⟩,
  ⟨"sensation.vision.binocular_overlap", "双眼视野重合", "两眼共同覆盖的空间允许整合两路视网膜信号，为深度判断提供双眼视差线索。", 3, 3806, 3808, [266], ["sensation.vision.stereopsis"], none⟩,
  ⟨"sensation.hearing.outer.resonance", "理想外耳道四分之一波长模型", "把外耳道近似为一端封闭管，基频波长为管长4倍，频率为声速除以4倍管长；真实耳道共振受几何等因素影响。", 4, 3818, 3822, [267], [], some "sensation.hearing.outer.resonance"⟩,
  ⟨"sensation.hearing.middle.gain", "中耳理想增压比", "在理想力传递模型中，压力比等于鼓膜有效面积与前庭窗面积之比再乘听骨链力杠杆比；它不是能量放大倍数。", 4, 3823, 3831, [267, 268], [], some "sensation.hearing.middle.gain"⟩,
  ⟨"sensation.hearing.middle.structure", "中耳及相关结构作用", "鼓膜接受声振动，听骨链传递振动并匹配阻抗；咽鼓管协助平衡压强，蜗窗允许耳蜗液体位移。", 4, 3823, 3833, [267, 268, 269, 270], [], some "sensation.hearing.middle.structure"⟩,
  ⟨"sensation.hearing.conduction.path", "气传导和骨传导", "气导沿耳道、鼓膜、听骨链至前庭窗；骨导由颅骨振动影响耳蜗，正常听声以气导为主。", 4, 3834, 3837, [268], [], some "sensation.hearing.conduction.path"⟩,
  ⟨"sensation.hearing.conduction.impairment", "听力障碍的理想机制分类", "在理想孤立障碍模型中，外/中耳机械传递异常归为传音性；毛细胞或听神经信号异常归为感音神经性。实际障碍可混合，需专业评估。", 4, 3834, 3837, [268, 272], ["sensation.hearing.conduction.path"], some "sensation.hearing.conduction.impairment"⟩,
  ⟨"sensation.hearing.cochlea.chamber", "耳蜗三阶的液体", "前庭阶与鼓阶充满外淋巴，蜗管即中阶充满内淋巴。", 4, 3840, 3844, [269, 271, 272], [], some "sensation.hearing.cochlea.chamber"⟩,
  ⟨"sensation.hearing.cochlea.fluid", "内外淋巴离子组成对比", "内淋巴相对高钾低钠，外淋巴相对高钠低钾，为毛细胞顶部与基底侧不同的离子环境提供基础。", 4, 3874, 3877, [271, 272], ["sensation.hearing.cochlea.chamber"], some "sensation.hearing.cochlea.fluid"⟩,
  ⟨"sensation.hearing.cochlea.tonotopy", "基底膜行波的频率定位", "频率越高，行波最大振幅位置越靠近蜗底；低频的峰位置更靠近蜗顶。", 4, 3845, 3855, [269, 270], [], some "sensation.hearing.cochlea.tonotopy"⟩,
  ⟨"sensation.hearing.cochlea.hair_deflection", "毛细胞纤毛偏转换能", "纤毛束向较高纤毛方向偏转时机械门控通道开放增加，钾内流使细胞去极化，内毛细胞释放递质增加；反向则相反。", 4, 3856, 3873, [271], ["sensation.hearing.cochlea.fluid"], some "sensation.hearing.cochlea.hair_deflection"⟩,
  ⟨"sensation.hearing.cochlea.hair_type", "内外毛细胞分工", "内毛细胞承担听觉传入信号的主要编码，外毛细胞借助电动性提高耳蜗机械振动灵敏度和频率选择性。", 4, 3869, 3873, [271], ["sensation.hearing.cochlea.hair_deflection"], some "sensation.hearing.cochlea.hair_type"⟩,
  ⟨"sensation.hearing.cochlea.ohc_voltage", "外毛细胞电动性", "外毛细胞经prestin介导的电动性在去极化时缩短，超极化时伸长，从而影响基底膜位移。", 4, 3869, 3873, [271], ["sensation.hearing.cochlea.hair_type"], some "sensation.hearing.cochlea.ohc_voltage"⟩,
  ⟨"sensation.hearing.cochlea.apical_voltage", "毛细胞顶部跨膜电压", "在外淋巴为共同电位参考时，毛细胞顶部内外电位差等于胞内电位减内淋巴电位；例如-70减+80得到-150 mV。", 4, 3874, 3877, [271, 272], ["sensation.hearing.cochlea.fluid"], some "sensation.hearing.cochlea.apical_voltage"⟩,
  ⟨"sensation.hearing.electric.signal", "微音器电位与复合动作电位", "微音器电位主要表现为毛细胞感受器电位的复合，与声音相位相关；复合动作电位来自听神经纤维动作电位的总和。", 4, 3886, 3897, [272], [], some "sensation.hearing.electric.signal"⟩,
  ⟨"sensation.hearing.pathway.relay", "听觉上行通路", "听神经先在同侧蜗核换元，随后经双侧脑干听觉线路、下丘和内侧膝状体等到达听皮层。", 4, 3900, 3901, [273], [], some "sensation.hearing.pathway.relay"⟩,
  ⟨"sensation.hearing.sound.stimulus", "声波作为听觉适宜刺激", "听觉由机械声波激发。教材以20–20000 Hz为通常年轻人可听频率范围的参考，而非对任何人固定的听域或安全界限。", 4, 3811, 3816, [266, 267], [], none⟩,
  ⟨"sensation.hearing.outer.pinna", "耳郭的集音与定位", "耳郭收集声波，耳郭与头部形状造成的频谱及空间差异参与声源定位。", 4, 3819, 3822, [267], [], none⟩,
  ⟨"sensation.hearing.middle.impedance", "中耳阻抗匹配", "空气与耳蜗液体声阻抗差异大，中耳通过有效面积差与听骨链杠杆提高前庭窗压力，使声能更有效传入液体。", 4, 3828, 3831, [268], ["sensation.hearing.middle.gain"], none⟩,
  ⟨"sensation.hearing.middle.acoustic_reflex", "中耳肌反射", "较强声刺激可引起中耳肌反射性收缩，改变机械传递；反射有延迟与局限，不能作为实际听力保护保证。", 4, 3832, 3832, [268], ["sensation.hearing.middle.structure"], none⟩,
  ⟨"sensation.hearing.middle.eustachian", "咽鼓管的压力平衡", "咽鼓管沟通鼓室与鼻咽，在某些生理动作时开放并促进鼓膜两侧气压平衡。", 4, 3833, 3833, [268], ["sensation.hearing.middle.structure"], none⟩,
  ⟨"sensation.hearing.cochlea.membranes", "耳蜗管分隔结构", "前庭膜与基底膜把骨蜗管内的空间分隔成前庭阶、中阶和鼓阶。", 4, 3840, 3844, [269], ["sensation.hearing.cochlea.chamber"], none⟩,
  ⟨"sensation.hearing.cochlea.corti", "柯蒂器结构", "位于基底膜上的柯蒂器包含毛细胞及支持结构；基底膜和盖膜的相对位移参与毛细胞换能。", 4, 3841, 3846, [269, 270, 271], ["sensation.hearing.cochlea.membranes"], none⟩,
  ⟨"sensation.hearing.cochlea.windows", "前庭窗和蜗窗耦合", "镫骨推动前庭窗形成液体压力变化，蜗窗的相应位移使液体能在近乎不可压缩条件下运动。", 4, 3846, 3850, [269, 270], ["sensation.hearing.middle.structure"], none⟩,
  ⟨"sensation.hearing.cochlea.traveling_wave", "行波峰的物理基础", "基底膜沿耳蜗的位置具有不同机械特性，声振动形成沿膜传播、在特定区域达到最大振幅的行波。", 4, 3846, 3855, [269, 270], ["sensation.hearing.cochlea.tonotopy"], none⟩,
  ⟨"sensation.hearing.cochlea.tip_link", "顶连与机械门控", "相邻静纤毛由顶连等结构耦合，偏转改变其张力与通道开放概率，把机械位移转换为电流。", 4, 3856, 3868, [271], ["sensation.hearing.cochlea.hair_deflection"], none⟩,
  ⟨"sensation.hearing.cochlea.calcium_release", "内毛细胞突触释放", "内毛细胞去极化激活基底侧钙通道，钙进入促进递质释放并驱动听神经纤维动作电位。", 4, 3865, 3873, [271], ["sensation.hearing.cochlea.hair_deflection"], none⟩,
  ⟨"sensation.hearing.cochlea.endocochlear_potential", "耳蜗内正电位", "耳蜗内淋巴相对外淋巴典型正电位约+80 mV，与毛细胞静息负电位共同构成顶部较大的跨膜电压。", 4, 3874, 3877, [271, 272], ["sensation.hearing.cochlea.apical_voltage"], none⟩,
  ⟨"sensation.hearing.cochlea.stria", "血管纹维持内淋巴环境", "血管纹的细胞转运和钾分泌有助于维持内淋巴高钾以及耳蜗内正电位。影响转运的因素可改变换能环境。", 4, 3878, 3884, [272], ["sensation.hearing.cochlea.endocochlear_potential"], none⟩,
  ⟨"sensation.hearing.cochlea.ep_disturbance", "血管纹转运受扰的机制", "缺氧或影响离子转运的因素可能扰乱血管纹建立的电位及毛细胞换能；这仅构成生理机制而非用药建议。", 4, 3878, 3885, [272], ["sensation.hearing.cochlea.stria"], none⟩,
  ⟨"sensation.hearing.electric.single_fiber", "单根听神经纤维编码", "单根听神经动作电位全或无；声音信息通过纤维频率选择性及放电模式表达，而非单个动作电位幅度。", 4, 3894, 3899, [272, 273], ["sensation.hearing.electric.signal"], none⟩,
  ⟨"sensation.hearing.electric.cochlear_implant", "人工耳蜗的生理原理", "人工耳蜗将声信号转化为电信号以刺激适当的听觉神经结构，利用剩余神经通路传递信息。", 4, 3891, 3895, [272], ["sensation.hearing.electric.signal"], none⟩,
  ⟨"sensation.hearing.pathway.bilateral", "听觉通路双侧投射", "蜗核以后的听觉上行通路具有广泛双侧联系，双耳信息差可参与定位；不同于单纯视觉半视野交叉规律。", 4, 3900, 3901, [273], ["sensation.hearing.pathway.relay"], none⟩,
  ⟨"sensation.balance.sensor", "三类前庭感受装置", "半规管主要感受角加速度；椭圆囊与球囊感受直线加速度及重力方向，在直立时分别偏重水平和垂直信息。", 5, 3903, 3906, [273, 274, 275], [], some "sensation.balance.sensor"⟩,
  ⟨"sensation.balance.hair_direction", "前庭毛细胞极性", "静纤毛向动纤毛偏转使毛细胞去极化、前庭神经放电增加；反向偏转使超极化、放电减少。", 5, 3905, 3911, [273, 274], [], some "sensation.balance.hair_direction"⟩,
  ⟨"sensation.balance.angular_phase", "半规管旋转阶段的响应", "角速度开始改变时内淋巴惯性使壶腹嵴偏移；匀速足够久后偏移趋于基线，停止产生与开始相反的短暂偏移。", 5, 3912, 3915, [274, 275, 276], [], some "sensation.balance.angular_phase"⟩,
  ⟨"sensation.balance.nystagmus", "水平旋转的理想眼震方向", "理想水平旋转开始时眼震快相与旋转方向一致，充分适应后停止时快相反转，慢相与快相相反；不用于自行诱发或诊断眼震。", 5, 3934, 3939, [275, 276], [], some "sensation.balance.nystagmus"⟩,
  ⟨"sensation.balance.cilia", "前庭感受细胞和壶腹嵴", "前庭毛细胞具有动纤毛和多根静纤毛，壶腹嵴的胶质顶帽使内淋巴流动能改变纤毛束偏转。", 5, 3905, 3912, [273, 274], ["sensation.balance.hair_direction"], none⟩,
  ⟨"sensation.balance.otolith", "耳石器的机械换能", "耳石膜因惯性及重力产生相对位移，弯曲囊斑毛细胞纤毛，由不同极性细胞组合反映运动或头位。", 5, 3916, 3928, [274, 275], ["sensation.balance.sensor"], none⟩,
  ⟨"sensation.balance.three_planes", "三对半规管", "每侧的上、后、外半规管在近似不同的空间平面中响应旋转，合并提供三维角加速度信息。", 5, 3912, 3915, [274], ["sensation.balance.sensor"], none⟩,
  ⟨"sensation.balance.postural_reflex", "前庭姿势调节", "前庭传入通过中枢线路调节颈、躯干和肢体肌张力，帮助抵消姿势和运动扰动。", 5, 3929, 3931, [275], ["sensation.balance.sensor"], none⟩,
  ⟨"sensation.balance.autonomic", "前庭自主神经反应", "较强或持久前庭冲动可经脑干联系影响自主神经活动，引起眩晕伴随的多种自主反应；不是诊断规则。", 5, 3932, 3933, [275], ["sensation.balance.sensor"], none⟩,
  ⟨"sensation.balance.integration", "平衡感觉的多感觉整合", "中枢把前庭位置与运动信息和视觉、本体感觉结合，综合估计身体空间状态。", 5, 3936, 3939, [275, 276], ["sensation.balance.sensor", "sensation.somatic.proprioception_role"], none⟩,
  ⟨"sensation.chemical.olfaction_coding", "嗅觉组合编码", "典型嗅感受神经元主要表达一种嗅受体类型，但可响应多种气味；不同细胞群的组合活动区分气味。", 6, 3949, 3955, [276, 277], [], some "sensation.chemical.olfaction_coding"⟩,
  ⟨"sensation.chemical.taste_modalities", "五类基本味觉换能", "咸味涉及钠相关传导，酸味为质子相关换能；甜味T1R2/T1R3、鲜味T1R1/T1R3、苦味T2R家族代表受体机制。酸味模型不指定唯一通道。", 6, 3962, 3971, [278], [], some "sensation.chemical.taste_modalities"⟩,
  ⟨"sensation.chemical.taste_gpcr", "甜苦鲜共同级联", "甜苦鲜相关G蛋白耦联受体可经PLC、IP3和胞内钙释放激活TRPM5，促进去极化。", 6, 3969, 3971, [278], ["sensation.chemical.taste_modalities"], some "sensation.chemical.taste_gpcr"⟩,
  ⟨"sensation.chemical.central_path", "嗅觉味觉主要中枢通路", "嗅觉可由嗅球投射初级嗅皮层，味觉经孤束核、丘脑等接替至味觉有关皮层，两类信息还在其他区域整合。", 6, 3978, 3980, [276, 278], [], some "sensation.chemical.central_path"⟩,
  ⟨"sensation.chemical.olfaction.epithelium", "嗅上皮组成", "嗅上皮包括感受神经元、支持和基底细胞等，腺体分泌参与维持嗅纤毛所处的液体环境。", 6, 3943, 3945, [276], [], none⟩,
  ⟨"sensation.chemical.olfaction.stimulus", "嗅觉的气味刺激", "空气中的气味分子进入嗅上皮区域并与嗅纤毛膜相关受体作用，将化学刺激转换成神经信号。", 6, 3946, 3948, [276], ["sensation.chemical.olfaction.epithelium"], none⟩,
  ⟨"sensation.chemical.olfaction.transduction", "嗅觉信号转导", "代表性嗅受体激活G蛋白和cAMP信号，促使CNG阳离子通道开放并产生去极化，进而激发嗅神经元放电。", 6, 3946, 3948, [276], ["sensation.chemical.olfaction.stimulus"], none⟩,
  ⟨"sensation.chemical.olfaction.sensitivity", "嗅敏度与嗅觉适应", "嗅觉阈值依赖气味物质与个体状态；持续气味刺激时感觉强度可快速减弱，不代表刺激物已消失。", 6, 3955, 3957, [277], ["sensation.chemical.olfaction_coding"], none⟩,
  ⟨"sensation.chemical.taste.bud", "味蕾作为味觉感受结构", "味蕾分布在舌及部分口咽黏膜，味细胞接触溶于液体的化学刺激并产生受体电位。", 6, 3958, 3961, [277, 278], [], none⟩,
  ⟨"sensation.chemical.taste.salty_sour", "咸酸与离子机制", "咸和酸的代表性换能涉及离子效应；与甜苦鲜的典型GPCR级联区分，不把单一钠或质子通道机制绝对化。", 6, 3965, 3969, [278], ["sensation.chemical.taste_modalities"], none⟩,
  ⟨"sensation.chemical.taste.regional", "舌的味觉分布", "不同舌部位可能存在敏感性差异，不能由此推导任一基本味只能由某一固定区域感受。", 6, 3972, 3972, [278], ["sensation.chemical.taste.bud"], none⟩,
  ⟨"sensation.chemical.taste.intensity", "味觉强度与唾液", "味物质浓度、唾液产生和局部环境可影响味觉强度；所需阈值还可能随年龄及状态变化。", 6, 3975, 3976, [278], ["sensation.chemical.taste.bud"], none⟩,
  ⟨"sensation.chemical.taste.adaptation", "味觉适应", "持续同一种味觉刺激，感觉强度随时间可减弱；个体的味觉阈值也存在差异。", 6, 3976, 3977, [278], ["sensation.general.adaptation"], none⟩,
  ⟨"sensation.chemical.olfaction.emotion", "嗅觉与边缘系统", "嗅觉向梨状皮层和杏仁等相关区域传递，与情绪和记忆联系密切；初级嗅觉投射并不依赖典型的必经丘脑接替。", 6, 3978, 3979, [278], ["sensation.chemical.central_path"], none⟩,
  ⟨"sensation.chemical.taste.integration", "味觉的中枢整合", "味觉信息在孤束核、丘脑、皮层等层次逐级处理，可与嗅觉及其他感觉信息整合形成进食相关体验。", 6, 3978, 3980, [278], ["sensation.chemical.central_path"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 60000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 60000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 60000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 6 ∧ 3556 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 3992) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (242 ≤ p ∧ p ≤ 279))) = true := by
  decide

set_option maxRecDepth 60000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 138 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 54 := by decide

end SensationCatalog
