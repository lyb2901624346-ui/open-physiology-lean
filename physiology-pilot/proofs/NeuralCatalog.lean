import Std

namespace NeuralCatalog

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
  ⟨"neural.neuron.region", "神经元的功能分区", "树突和胞体整合输入，轴突始段常是动作电位起始区，轴突传导信号，末梢向下一级细胞传递。", 1, 4004, 4011, [280, 281, 282], [], some "neural.neuron.region"⟩,
  ⟨"neural.neuron.fiber_profile", "周围神经纤维分类", "表10-1的常见纤维类型、功能和速度范围具有重叠，不能仅凭速度反推纤维类型。", 1, 4012, 4025, [282], [], some "neural.neuron.fiber_profile"⟩,
  ⟨"neural.neuron.conduction_factor", "传导速度的因素", "其他条件相同时，较粗轴突及正常髓鞘通常有利于快速传导；髓鞘使跨结跳跃式传播成为可能。", 1, 4026, 4028, [282], [], some "neural.neuron.conduction_factor"⟩,
  ⟨"neural.neuron.transit_time", "轴突理想传导时间", "恒定速度且不计突触延搁时，传导时间为长度除以速度；毫米与毫米每秒配对，换算为毫秒。", 1, 4026, 4028, [282, 300], [], some "neural.neuron.transit_time"⟩,
  ⟨"neural.neuron.axonal_transport", "轴浆运输方向及马达", "典型快速顺向运输由驱动蛋白沿微管向末梢运送囊泡等货物，逆向由动力蛋白向胞体回输信号和物质。", 1, 4029, 4035, [282, 283], [], some "neural.neuron.axonal_transport"⟩,
  ⟨"neural.glia.cell_type", "神经胶质细胞的分工", "星形胶质维护外环境并支持神经元，少突胶质在中枢成髓鞘，施万细胞在外周成髓鞘并支持再生，小胶质执行免疫监视。", 1, 4041, 4057, [284, 285], [], some "neural.glia.cell_type"⟩,
  ⟨"neural.glia.astrocyte", "星形胶质的内环境功能", "星形胶质参与细胞外钾缓冲、递质摄取及谷氨酰胺循环，还以终足支持血脑屏障功能。", 1, 4042, 4057, [284, 285], ["neural.glia.cell_type"], some "neural.glia.astrocyte"⟩,
  ⟨"neural.synapse.kind", "电突触和化学突触", "电突触经缝隙连接传递电流，常快速双向；典型化学突触经递质和受体传递，主要由前向后并有传递延搁。", 1, 4058, 4065, [285, 286], [], some "neural.synapse.kind"⟩,
  ⟨"neural.synapse.delivery", "定向与非定向传递", "定向传递具特化前后结构；非定向传递中递质从曲张体等释放并在局部扩散，作用取决于靶细胞受体分布。", 1, 4064, 4069, [286, 287, 288], ["neural.synapse.kind"], some "neural.synapse.delivery"⟩,
  ⟨"neural.synapse.release_stage", "化学突触的基本释放过程", "动作电位使末梢去极化，电压门控钙通道开放，钙触发已准备好的囊泡融合，递质扩散后结合受体。", 1, 4070, 4095, [287, 288], ["neural.synapse.kind"], some "neural.synapse.release_stage"⟩,
  ⟨"neural.synapse.vesicle_proteins", "囊泡释放相关蛋白", "囊泡储备与动员涉及synapsin；Rab参与定位，SNARE参与融合，突触结合蛋白synaptotagmin参与感受钙信号。", 1, 4074, 4094, [287, 288], ["neural.synapse.release_stage"], some "neural.synapse.vesicle_proteins"⟩,
  ⟨"neural.synapse.calcium_effect", "突触前钙与递质释放", "在释放装置完整且其他因素不变时，末梢胞质钙升高通常增强递质释放，降低钙进入通常减弱释放。", 1, 4077, 4083, [288, 289], ["neural.synapse.release_stage"], some "neural.synapse.calcium_effect"⟩,
  ⟨"neural.synapse.clearance", "递质终止机制", "递质作用可因重摄取、酶解或扩散而终止；乙酰胆碱的典型快速终止依赖胆碱酯酶，部分单胺和氨基酸递质依赖转运。", 1, 4095, 4095, [288, 289, 293, 295, 296], [], some "neural.synapse.clearance"⟩,
  ⟨"neural.synapse.psp", "突触后电位类型", "经典快EPSP由阳离子通透性增加产生；经典快IPSP常由阴离子电导增加产生，但功能性抑制可包含分流而非必然超极化。", 1, 4110, 4128, [289, 290, 303], ["neural.synapse.kind"], some "neural.synapse.psp"⟩,
  ⟨"neural.synapse.trigger_sum", "线性化突触输入总和", "给定已换算到触发区的基线电压、两个带符号电位增量及阈值，在线性叠加简化模型中计算净电位及是否达阈。不能把远端局部电位直接相加。", 1, 4123, 4129, [289, 290, 301], ["neural.synapse.psp"], some "neural.synapse.trigger_sum"⟩,
  ⟨"neural.synapse.chloride_direction", "氯电导与平衡电位", "假定单一被动氯通道，膜电位趋向氯平衡电位。ECl高于Vm则趋向去极化并有氯外流，低于Vm则趋向超极化并有氯内流；不能仅凭去极化断定兴奋。", 1, 4315, 4339, [303], ["neural.synapse.psp"], some "neural.synapse.chloride_direction"⟩,
  ⟨"neural.synapse.nmda", "NMDA受体的电压与配体依赖", "典型NMDA受体要有激动剂和共激动剂，且去极化使镁阻塞减轻，才有明显通道电流；条件不等于固定电流值。", 1, 4146, 4152, [291, 292, 298], ["neural.synapse.psp"], some "neural.synapse.nmda"⟩,
  ⟨"neural.plasticity.kind", "短时程和长时程可塑性", "突触效能可增强或减弱，短时程改变常与释放概率有关；LTP和LTD为持续相对较久的效能变化。", 1, 4130, 4156, [290, 291, 292], [], some "neural.plasticity.kind"⟩,
  ⟨"neural.plasticity.ca1", "海马CA1区LTP与LTD", "典型Schaffer侧支CA1模型中，较强钙信号可激活CaMKII并增加AMPA受体功能；较温和持久钙信号可偏向磷酸酶途径并减少AMPA功能。", 1, 4146, 4156, [291, 292], ["neural.plasticity.kind", "neural.synapse.nmda"], some "neural.plasticity.ca1"⟩,
  ⟨"neural.plasticity.habituation", "简单学习中的突触改变", "在教材代表性实验模型中，习惯化可对应传入突触效能下降，敏感化可由调质作用增强传入突触。", 1, 4132, 4138, [290, 291], ["neural.plasticity.kind"], some "neural.plasticity.habituation"⟩,
  ⟨"neural.transmitter.family", "神经递质化学类别", "按化学组成可将递质及调质分为胆碱、单胺、氨基酸、肽、嘌呤、气体、脂质等；分类不等于统一兴奋或抑制作用。", 1, 4159, 4174, [292, 293], [], some "neural.transmitter.family"⟩,
  ⟨"neural.transmitter.receptor_kind", "促离子型与代谢型受体", "促离子受体本身形成配体门控通道，代谢型受体通过G蛋白等信号间接改变细胞功能。", 1, 4180, 4238, [293, 294, 295], [], some "neural.transmitter.receptor_kind"⟩,
  ⟨"neural.transmitter.signaling", "常见递质受体信号机制", "以表10-3及正文为依据整理代表性受体机制；同一递质不同受体可以产生相反效应，结果依细胞及离子梯度而异。", 1, 4181, 4238, [294, 298], ["neural.transmitter.receptor_kind"], some "neural.transmitter.signaling"⟩,
  ⟨"neural.transmitter.catecholamine", "儿茶酚胺合成顺序", "儿茶酚胺典型合成链为酪氨酸经L-DOPA到多巴胺，再经DBH生成NE，具有PNMT的细胞可进一步生成肾上腺素。", 1, 4250, 4252, [296, 297], [], some "neural.transmitter.catecholamine"⟩,
  ⟨"neural.transmitter.presynaptic", "自身受体与异源受体", "自身受体响应该末梢自身释放的递质，部分参与负反馈；异源受体响应其他输入的调质或递质，作用取决于亚型。", 1, 4239, 4244, [294, 295], [], some "neural.transmitter.presynaptic"⟩,
  ⟨"neural.reflex.circuit", "中枢神经元联系形式", "单线接替、辐散、聚合和环式联系构成中枢网络的基本示意形式，可组合出现。", 1, 4287, 4291, [299, 300], [], some "neural.reflex.circuit"⟩,
  ⟨"neural.reflex.central_delay", "反射中枢延搁的简化分解", "反应总时间扣除给定外周传入、传出及效应器传递时间，得到模型中归于中枢的剩余时间；不能仅据此确诊或倒推出实际突触数。", 1, 4299, 4299, [300], [], some "neural.reflex.central_delay"⟩,
  ⟨"neural.reflex.inhibition", "突触后抑制的典型联系", "侧支性抑制使相关通路被抑制，回返性抑制通过输出轴突侧支激活抑制性神经元再反馈到原来或相关运动神经元。", 1, 4307, 4310, [301, 302], [], some "neural.reflex.inhibition"⟩,
  ⟨"neural.reflex.presynaptic_modulation", "突触前调节的方向", "轴轴突触等可改变靶末梢动作电位、钙进入或释放装置，导致递质释放减少或增加；直接调节部位在突触前。", 1, 4311, 4341, [302, 303], ["neural.synapse.calcium_effect"], some "neural.reflex.presynaptic_modulation"⟩,
  ⟨"neural.sensory.ascending_route", "躯体感觉主要上行通路", "精细触觉和有意识本体感觉主要经同侧后索至延髓换元后交叉，痛温觉主要在脊髓换元后交叉沿前外侧系统上行。", 2, 4345, 4351, [303, 304], [], some "neural.sensory.ascending_route"⟩,
  ⟨"neural.sensory.hypothetical_hemicord", "理想半侧脊髓通路中断", "仅在理想单侧脊髓相关长束完全中断的教学模型中，病灶以下同侧精细触觉/本体感觉通路受影响，对侧痛温觉通路受影响；节段和交叉距离需另考虑。", 2, 4347, 4351, [304], ["neural.sensory.ascending_route"], some "neural.sensory.hypothetical_hemicord"⟩,
  ⟨"neural.sensory.cortex_map", "第一躯体感觉区的代表规律", "S1具有大致对侧体部投射和躯体定位，代表面积与感觉精细程度相关而非躯体实际大小。", 2, 4353, 4356, [305, 306], [], some "neural.sensory.cortex_map"⟩,
  ⟨"neural.sensory.thalamic_projection", "丘脑特异与非特异投射", "特异性感觉投射到相应局限皮层并传递感觉属性，非特异性网络更广泛联系皮层并参与觉醒状态。", 2, 4352, 4352, [305, 330], [], some "neural.sensory.thalamic_projection"⟩,
  ⟨"neural.motor.movement_type", "三类运动形式", "反射运动由特定刺激触发，随意运动具有目标性，节律运动依赖可产生重复模式的网络并受感觉和高级中枢调节。", 3, 4376, 4380, [308], [], some "neural.motor.movement_type"⟩,
  ⟨"neural.motor.control_level", "运动调控的层次", "教材分层将皮层联络区、基底神经节和皮层小脑作为策划有关网络，将皮层及脑干运动区作为协调组织网络，脑干与脊髓执行。各级彼此联系并非简单串联。", 3, 4381, 4385, [308, 309], [], some "neural.motor.control_level"⟩,
  ⟨"neural.motor.motor_neuron", "α与γ运动神经元", "α运动神经元支配梭外肌产生骨骼肌力，γ运动神经元支配梭内肌两端调节肌梭敏感度。", 3, 4389, 4390, [309, 310, 311], [], some "neural.motor.motor_neuron"⟩,
  ⟨"neural.motor.spindle_response", "肌梭放电的典型变化", "被动拉长肌肉增加肌梭传入，固定肌长时γ兴奋也可提高传入；仅α兴奋造成肌肉缩短且肌梭松弛时传入减少。", 3, 4394, 4401, [310, 311], ["neural.motor.motor_neuron"], some "neural.motor.spindle_response"⟩,
  ⟨"neural.motor.stretch_reflex", "牵张反射效应", "快速短时机械牵张引起明显短暂收缩的腱反射；持续缓慢牵张产生以肌紧张为代表的持续反射性收缩。", 3, 4394, 4401, [310, 311], ["neural.motor.spindle_response"], some "neural.motor.stretch_reflex"⟩,
  ⟨"neural.motor.crossed_extensor", "屈肌与对侧伸肌反射", "理想强伤害性单侧输入中，受刺激侧屈曲而对侧伸展，为撤离和支撑提供协调。", 3, 4392, 4393, [309, 310], [], some "neural.motor.crossed_extensor"⟩,
  ⟨"neural.motor.reciprocal", "牵张反射的交互抑制", "典型肌梭Ia纤维兴奋同名肌α运动神经元，并经抑制性中间神经元使拮抗肌相对放松。", 3, 4394, 4401, [290, 310, 311], ["neural.motor.spindle_response"], some "neural.motor.reciprocal"⟩,
  ⟨"neural.motor.spinal_shock", "脊休克的阶段", "经典完全失去高位调控后的实验情境中，脊髓反射一度减弱或消失，此后可逐步恢复；不能由时间预测某人的转归。", 3, 4387, 4388, [309], [], some "neural.motor.spinal_shock"⟩,
  ⟨"neural.motor.rigidity", "α与γ僵直属性", "教材区分高位易化直接加强α运动神经元通路的α僵直，以及借γ运动神经元—肌梭—Ia环路加强α输出的γ僵直。", 3, 4409, 4420, [312, 313], ["neural.motor.motor_neuron", "neural.motor.spindle_response"], some "neural.motor.rigidity"⟩,
  ⟨"neural.motor.basal_pathway", "基底神经节直接与间接通路", "直接通路抑制GPi/SNr输出而解除对丘脑的抑制；间接通路经GPe、STN增加GPi/SNr输出抑制，经典模型分别偏向运动易化和抑制。", 3, 4425, 4433, [314, 315], ["neural.motor.control_level"], some "neural.motor.basal_pathway"⟩,
  ⟨"neural.motor.basal_dopamine", "黑质多巴胺两类受体调节", "经典黑质纹状体模型中，DA促进D1直接通路并抑制D2间接通路，两者均总体有利于运动启动。", 3, 4427, 4433, [314, 315], ["neural.motor.basal_pathway"], some "neural.motor.basal_dopamine"⟩,
  ⟨"neural.motor.cerebellar_zone", "小脑三个功能分区", "前庭小脑与平衡眼运动有关，脊髓小脑调节姿势和正在执行的运动，皮层小脑参与运动策划及技巧性协调。", 3, 4438, 4452, [316, 317], ["neural.motor.control_level"], some "neural.motor.cerebellar_zone"⟩,
  ⟨"neural.motor.cortical_region", "运动皮层主要区域", "M1对运动调控具有重要作用；前运动区与辅助运动区参与较复杂动作策划和组织，辅助运动区与双侧协调有关。", 3, 4455, 4460, [317, 318], [], some "neural.motor.cortical_region"⟩,
  ⟨"neural.motor.corticospinal", "皮层脊髓前束与外侧束", "教材以选择性损害实验说明皮层脊髓侧束对远端精细动作尤其重要，前束与近端肌群及姿势调节关系较密切。", 3, 4461, 4464, [318], [], some "neural.motor.corticospinal"⟩,
  ⟨"neural.motor.ideal_lesion", "上下运动神经元理想损害对照", "经典恢复期上运动神经元通路损害可见反射增强及肌张力增高；下运动神经元损害通常使受支配肌反射降低和无力。急性期与混合损害例外。", 3, 4387, 4390, [309, 318], ["neural.motor.spinal_shock"], some "neural.motor.ideal_lesion"⟩,
  ⟨"neural.autonomic.branch", "自主神经节前节后布局", "交感起自胸腰髓，节多近脊柱，节前相对短、节后相对长；副交感起自脑干和骶髓，节多靠近或位于效应器，相对相反。", 4, 4473, 4477, [319, 320], [], some "neural.autonomic.branch"⟩,
  ⟨"neural.autonomic.transmitter", "自主神经递质配对", "两支节前末梢主要释放ACh作用于神经节烟碱受体；副交感节后通常ACh，交感节后多数NE，汗腺交感胆碱能是常见例外；髓质作为特化节接收节前ACh。", 4, 4474, 4477, [319, 320, 321], ["neural.autonomic.branch"], some "neural.autonomic.transmitter"⟩,
  ⟨"neural.autonomic.cardiac", "心脏自主神经靶效应", "心脏典型胆碱能受体激活使窦房结频率、房室传导减慢，肾上腺素能β1受体激活使频率、传导及收缩作用增加；收缩效应有组织差异。", 4, 4484, 4488, [320], ["neural.autonomic.transmitter"], some "neural.autonomic.cardiac"⟩,
  ⟨"neural.autonomic.smooth_muscle", "自主受体与代表平滑肌反应", "不同平滑肌受体介导不同收缩方向；以指定效应器及受体为输入，避免将交感等同于全部收缩。", 4, 4489, 4509, [320, 321], ["neural.autonomic.transmitter"], some "neural.autonomic.smooth_muscle"⟩,
  ⟨"neural.autonomic.gland", "代表性分泌效应", "副交感胆碱能通常促进消化腺分泌；体温性出汗主要由交感胆碱能控制，肾上腺髓质受交感节前兴奋后释放儿茶酚胺。", 4, 4500, 4508, [320, 321], ["neural.autonomic.transmitter"], some "neural.autonomic.gland"⟩,
  ⟨"neural.autonomic.pupil", "虹膜肌和瞳孔效应", "副交感使虹膜括约肌收缩而缩瞳，交感使虹膜辐射肌收缩而扩瞳。", 4, 4521, 4524, [321], ["neural.autonomic.smooth_muscle"], some "neural.autonomic.pupil"⟩,
  ⟨"neural.autonomic.control_level", "内脏活动各级中枢", "脊髓含若干内脏反射中枢，脑干协调心血管、呼吸等，下丘脑整合内环境及内分泌，皮层和边缘系统参与情绪与内脏联动。", 4, 4552, 4567, [322, 323, 324], [], some "neural.autonomic.control_level"⟩,
  ⟨"neural.autonomic.thirst", "渴觉的两类生理刺激", "有效循环容量降低可通过容量信号及AngII等相关回路促进渴觉；血浆渗透压升高通过渗透感受系统促进渴觉和升压素分泌。", 4, 4575, 4580, [324, 325], [], some "neural.autonomic.thirst"⟩,
  ⟨"neural.eeg.band_reference", "教材脑电波频率参考", "本版教材给出α 8–13 Hz，β 14–30 Hz，θ 4–7 Hz，δ 0.5–3 Hz的近似参考分段；范围受定义和记录状态影响。", 5, 4596, 4599, [326, 327], [], some "neural.eeg.band_reference"⟩,
  ⟨"neural.eeg.band_at_frequency", "教材频段的保守匹配", "在给定教材参考分段内匹配频率；位于分段间隙或范围之外时返回未列出，而不是硬分类。", 5, 4597, 4599, [326, 327], ["neural.eeg.band_reference"], some "neural.eeg.band_at_frequency"⟩,
  ⟨"neural.eeg.alpha_block", "α阻断现象", "放松清醒闭眼时枕部α波较明显；睁眼或注意外部刺激常使α减弱并呈较快低幅活动。", 5, 4597, 4599, [326, 327], ["neural.eeg.band_reference"], some "neural.eeg.alpha_block"⟩,
  ⟨"neural.sleep.stage", "NREM三期与REM的典型脑电", "N1为浅睡过渡，N2有纺锤和K复合波，N3慢波显著，REM脑电较接近觉醒但骨骼肌张力显著降低。", 5, 4613, 4617, [328, 329], ["neural.eeg.band_reference"], some "neural.sleep.stage"⟩,
  ⟨"neural.sleep.nrem_rem", "NREM与REM状态对照", "NREM深睡时同步化慢波增加，REM呈去同步化脑电、快速眼球运动和显著骨骼肌失张力；自主活动可波动。", 5, 4615, 4617, [328, 329], ["neural.sleep.stage"], some "neural.sleep.nrem_rem"⟩,
  ⟨"neural.sleep.wake_controller", "睡眠觉醒网络主要节点", "脑干与下丘脑等促醒网络维持觉醒，腹外侧视前区抑制促醒系统促进NREM，视交叉上核向相关网络提供昼夜节律时间信号。", 5, 4618, 4626, [329, 330, 331], ["neural.sensory.thalamic_projection"], some "neural.sleep.wake_controller"⟩,
  ⟨"neural.learning.type", "联合型与非联合型学习", "非联合型学习改变对单一刺激的反应；经典条件学习形成刺激与刺激关联；操作性条件学习形成行为与结果之间的关联。", 6, 4630, 4633, [332], ["neural.plasticity.habituation"], some "neural.learning.type"⟩,
  ⟨"neural.memory.type", "陈述性和非陈述性记忆", "陈述性记忆包括事实与事件，早期形成依赖内侧颞叶海马系统；非陈述性技能与习惯涉及纹状体、小脑等多回路。", 6, 4634, 4638, [332, 333, 334], [], some "neural.memory.type"⟩,
  ⟨"neural.memory.time_scale", "短时与长时记忆", "工作记忆暂时保持和操作信息，长时记忆经编码巩固可持久保存；短时保持不保证长时形成。", 6, 4639, 4644, [333, 334], ["neural.memory.type"], some "neural.memory.time_scale"⟩,
  ⟨"neural.language.region", "优势半球经典语言区", "经典语言网络中Broca区偏向言语表达组织，后颞上回Wernicke区参与语言理解，角回及额中回后部参与阅读和书写。", 6, 4654, 4661, [334, 335], [], some "neural.language.region"⟩,
  ⟨"neural.language.ideal_profile", "经典语言功能受损示意", "理想孤立区损害教学中，Broca区偏言语表达障碍，Wernicke区偏理解障碍，角回偏阅读障碍，额中回后部偏书写障碍。真实失语常呈组合表现。", 6, 4658, 4661, [335], ["neural.language.region"], some "neural.language.ideal_profile"⟩,
  ⟨"neural.neuron.polarity", "神经元的结构极性", "神经元通常有一个轴突及一个或多个树突，突起在结构和功能上分化，形成输入、整合和输出的空间组织。", 1, 4004, 4011, [280, 281], ["neural.neuron.region"], none⟩,
  ⟨"neural.neuron.spines", "树突棘与突触联系", "树突棘是许多兴奋性突触的受体部位，其形态与数量可随发育和活动改变。", 1, 4006, 4010, [280, 281], ["neural.neuron.region"], none⟩,
  ⟨"neural.neuron.fiber_integrity", "神经纤维传导完整性", "神经纤维有效传导依赖结构及功能完整，不同轴突的局部电活动通常相互隔离。", 1, 4011, 4011, [281, 282], ["neural.neuron.conduction_factor"], none⟩,
  ⟨"neural.neuron.bidirectional", "离体双向传导与在体方向", "离体轴突中部兴奋可向两端传播；生理通路中冲动通常由触发区走向末梢，方向还受突触组织约束。", 1, 4026, 4026, [282], ["neural.neuron.region"], none⟩,
  ⟨"neural.neuron.nonfatigue", "神经纤维相对不疲劳", "与多级突触传递相比，正常轴突传播可在持续活动下保持较稳定；不意味着能量供应不足时永不失败。", 1, 4026, 4026, [282], ["neural.neuron.fiber_integrity"], none⟩,
  ⟨"neural.neuron.fiber_diameter", "轴径和髓鞘的区别", "有髓纤维速度与轴径及髓鞘几何有关，无髓纤维也随轴径而改变；两类不能用单一比例覆盖。", 1, 4027, 4028, [282], ["neural.neuron.conduction_factor"], none⟩,
  ⟨"neural.neuron.slow_transport", "慢速轴浆运输", "顺向慢速运输参与轴突细胞骨架和胞质成分的更新；与运输膜性细胞器的快速系统区分。", 1, 4029, 4035, [282, 283], ["neural.neuron.axonal_transport"], none⟩,
  ⟨"neural.neuron.retrograde_signal", "逆向营养信号", "末梢获得的某些营养信号经逆向运输到胞体，参与轴突修复和细胞存活调节。", 1, 4035, 4036, [283, 284], ["neural.neuron.axonal_transport"], none⟩,
  ⟨"neural.neuron.trophic", "神经营养因子", "神经营养信号参与神经元存活、生长、分化及轴突与突触维持，其作用与细胞受体及信号条件相关。", 1, 4036, 4036, [284], ["neural.neuron.retrograde_signal"], none⟩,
  ⟨"neural.glia.electrical", "胶质细胞电生理特征", "胶质维持跨膜电位及离子转运，但典型胶质不以神经元样动作电位作为主要远距离信息输出。", 1, 4037, 4040, [284], ["neural.glia.cell_type"], none⟩,
  ⟨"neural.glia.barrier", "星形胶质与血脑屏障", "星形胶质终足环绕血管并支持屏障稳态，血脑屏障的主要物理封闭结构为血管内皮紧密连接。", 1, 4042, 4044, [284], ["neural.glia.astrocyte"], none⟩,
  ⟨"neural.glia.migration_repair", "胶质的发育与修复作用", "星形胶质参与神经元迁移引导及损伤反应，局部胶质增生有保护和限制再生等不同效应。", 1, 4045, 4047, [284], ["neural.glia.cell_type"], none⟩,
  ⟨"neural.glia.potassium", "细胞外钾缓冲", "神经元活动释放的钾可由胶质摄取和重新分布，减小细胞外钾浓度的过度变化。", 1, 4048, 4057, [284, 285], ["neural.glia.astrocyte"], none⟩,
  ⟨"neural.glia.glutamine", "谷氨酸—谷氨酰胺循环", "胶质摄取突触外谷氨酸并可转成谷氨酰胺，后者供应神经元合成递质的前体。", 1, 4057, 4057, [285], ["neural.glia.astrocyte"], none⟩,
  ⟨"neural.glia.regeneration", "中枢与外周神经再生环境", "损伤后施万细胞可提供支持性结构及营养信号；中枢髓鞘和胶质损伤环境常限制长距离再生。", 1, 4057, 4057, [285], ["neural.glia.cell_type"], none⟩,
  ⟨"neural.synapse.contact", "经典突触接触类型", "轴突末梢可与树突、胞体或另一轴突形成突触，接触位置影响其在信号整合中的作用。", 1, 4065, 4068, [286], ["neural.synapse.delivery"], none⟩,
  ⟨"neural.synapse.active_zone", "突触前活化区", "化学突触前膜活化区富含释放相关蛋白和钙通道，邻近膜下储存或准备融合的囊泡。", 1, 4066, 4074, [286, 287], ["neural.synapse.release_stage"], none⟩,
  ⟨"neural.synapse.cleft", "突触间隙及后膜", "递质在间隙中扩散，与突触后膜相应受体结合；受体亚型决定直接电导或信号转导。", 1, 4066, 4069, [286, 287, 288], ["neural.synapse.release_stage"], none⟩,
  ⟨"neural.synapse.quantal", "量子式递质释放", "经典囊泡释放以离散囊泡事件为单位；多个事件可形成更大突触反应。", 1, 4077, 4083, [288], ["neural.synapse.release_stage"], none⟩,
  ⟨"neural.synapse.docking", "囊泡动员停靠与融合", "储备囊泡可被动员、运输并停靠于活化区，释放装置将钙信号转换为膜融合事件。", 1, 4084, 4094, [288], ["neural.synapse.vesicle_proteins"], none⟩,
  ⟨"neural.synapse.recycling", "突触囊泡膜循环", "囊泡释放后膜成分可回收和重新形成可用囊泡，保障持续突触通信。", 1, 4090, 4094, [288], ["neural.synapse.release_stage"], none⟩,
  ⟨"neural.synapse.nondirected", "非定向神经传递范围", "递质从神经纤维曲张体释放，扩散距离和反应取决于局部清除条件与受体表达，而非固定一对一连接。", 1, 4096, 4099, [288], ["neural.synapse.delivery"], none⟩,
  ⟨"neural.synapse.release_probability", "释放概率及可塑性", "突触前冲动波形、钙电导、自身受体和可用囊泡共同影响递质释放概率。", 1, 4100, 4110, [289], ["neural.synapse.calcium_effect"], none⟩,
  ⟨"neural.synapse.receptor_sensitivity", "突触后反应性", "相同递质量可因突触后受体密度、功能或耦联效率不同而引起不同大小的反应。", 1, 4110, 4110, [289], ["neural.synapse.psp"], none⟩,
  ⟨"neural.synapse.temporal_sum", "时间总和", "同一输入连续产生的突触后电位在时间上重叠时，可形成总和；与单个动作电位全或无性质不同。", 1, 4123, 4129, [289, 290, 301], ["neural.synapse.trigger_sum"], none⟩,
  ⟨"neural.synapse.spatial_sum", "空间总和", "不同位点产生的电位经树突和胞体传播到共同整合区，可在同一时间汇合或相互抵消。", 1, 4123, 4129, [289, 290, 301], ["neural.synapse.trigger_sum"], none⟩,
  ⟨"neural.synapse.initial_segment", "始段触发动作电位", "轴突始段电压门控钠通道丰富，局部整合信号达到阈值可触发传播性动作电位。", 1, 4123, 4129, [290], ["neural.synapse.trigger_sum"], none⟩,
  ⟨"neural.synapse.shunt", "分流性抑制", "抑制性通道电导增加可降低对其他输入的电位响应；即便通道产生去极化倾向，也不必然促进放电。", 1, 4315, 4339, [303], ["neural.synapse.chloride_direction"], none⟩,
  ⟨"neural.plasticity.residual_calcium", "残余钙和短时易化", "前一次活动后残余胞质钙可能使后续冲动的释放效能增高，参与某些短时易化现象。", 1, 4131, 4134, [290, 291], ["neural.plasticity.kind"], none⟩,
  ⟨"neural.plasticity.vesicle_depletion", "活动相关突触压抑", "随持续活动，囊泡可用性和钙信号等变化可降低某些突触对后续刺激的反应。", 1, 4131, 4138, [290, 291], ["neural.plasticity.kind"], none⟩,
  ⟨"neural.plasticity.hippocampus", "海马经典三突触回路", "经典通路由内嗅皮层至齿状回、经苔藓纤维至CA3，再经Schaffer侧支至CA1。", 1, 4139, 4146, [291, 292], ["neural.plasticity.ca1"], none⟩,
  ⟨"neural.plasticity.mossy", "苔藓纤维和CA1增强区别", "海马不同通路的LTP机制并不完全相同，苔藓纤维常涉及突触前机制，Schaffer侧支到CA1经典机制常涉及突触后。", 1, 4146, 4152, [292], ["neural.plasticity.ca1"], none⟩,
  ⟨"neural.plasticity.ampa_insertion", "AMPA受体功能变化", "典型CA1长时程增强涉及AMPA受体磷酸化及膜表达改变，反向机制可参与LTD。", 1, 4150, 4155, [291, 292], ["neural.plasticity.ca1"], none⟩,
  ⟨"neural.transmitter.criteria", "递质的生理定义", "递质是神经元产生并释放、作用于靶细胞相应受体的化学信号；识别还需释放与受体效应等证据。", 1, 4158, 4159, [292], ["neural.synapse.kind"], none⟩,
  ⟨"neural.transmitter.modulator", "神经调质", "调质可通过改变释放或靶细胞反应调整另一递质的传递效率，递质与调质并非完全互斥化学类别。", 1, 4174, 4178, [292, 293], ["neural.transmitter.family"], none⟩,
  ⟨"neural.transmitter.cotransmission", "递质共存", "一个神经元可含多种化学信号，其释放及作用的时程和条件可能不同。", 1, 4174, 4178, [292, 293], ["neural.transmitter.modulator"], none⟩,
  ⟨"neural.transmitter.turnover", "递质代谢过程", "递质供应建立于合成及储存，活动导致释放，随后清除与再利用共同维持突触传递能力。", 1, 4178, 4178, [293], ["neural.synapse.clearance"], none⟩,
  ⟨"neural.transmitter.nicotinic", "两类N型胆碱受体", "神经节N型受体与骨骼肌终板N型受体均属配体门控阳离子通道，但亚型及组织分布不同。", 1, 4184, 4184, [294, 295, 296], ["neural.transmitter.signaling"], none⟩,
  ⟨"neural.transmitter.muscarinic", "M型胆碱受体", "M1/M3/M5代表磷脂信号途径，M2/M4代表抑制腺苷酸环化酶信号；具体效应受细胞环境影响。", 1, 4186, 4188, [294, 296], ["neural.transmitter.signaling"], none⟩,
  ⟨"neural.transmitter.glutamate", "谷氨酸受体家族", "谷氨酸可经AMPA、海人酸及NMDA等促离子受体，也可经多种代谢型受体产生调节。", 1, 4221, 4227, [294, 298], ["neural.transmitter.signaling"], none⟩,
  ⟨"neural.transmitter.gaba", "GABA受体对比", "GABA-A属促离子型阴离子通道，GABA-B经G蛋白调节钾钙通道及第二信使；效应不能仅按递质名称确定。", 1, 4229, 4233, [294, 298, 303], ["neural.transmitter.signaling", "neural.synapse.chloride_direction"], none⟩,
  ⟨"neural.transmitter.glycine", "甘氨酸抑制性信号", "甘氨酸是脊髓和脑干的重要抑制性递质，其经典受体介导阴离子电导。", 1, 4272, 4274, [298], ["neural.transmitter.signaling"], none⟩,
  ⟨"neural.transmitter.adenosine", "腺苷与ATP受体", "腺苷受体主要为代谢型，ATP相关P2受体包含直接离子通道和代谢型亚型。", 1, 4213, 4219, [294, 298], ["neural.transmitter.signaling"], none⟩,
  ⟨"neural.transmitter.gas", "气体调质的特点", "某些气体信号可由细胞按需合成并跨膜扩散，与典型预先储存在小突触囊泡的递质不同。", 1, 4281, 4281, [299], ["neural.transmitter.family"], none⟩,
  ⟨"neural.reflex.definition", "反射及其整合", "刺激经传入、中央整合、传出和效应器形成有组织反应；反射中枢整合决定响应形式。", 1, 4283, 4286, [299], ["neural.reflex.circuit"], none⟩,
  ⟨"neural.reflex.conditioning", "条件与非条件反射", "非条件反射属于先天性代表反应；条件反射基于学习形成，随经历可改变。", 1, 4283, 4284, [299, 332], ["neural.reflex.definition"], none⟩,
  ⟨"neural.reflex.local", "局部回路神经元", "局部神经元的联系多限于一定范围，可通过兴奋、抑制和特殊突触组织调制投射神经元。", 1, 4292, 4295, [300, 301], ["neural.reflex.circuit"], none⟩,
  ⟨"neural.reflex.direction", "中枢兴奋的单向传播", "典型反射线路的方向性主要取决于化学突触前后结构和连接，而非轴突本身只能单向传导。", 1, 4297, 4298, [300], ["neural.synapse.kind", "neural.reflex.circuit"], none⟩,
  ⟨"neural.reflex.delay_example", "膝反射中枢延搁参考", "教材示例膝反射反应时间约19–24 ms，推算中枢延搁约0.6–0.9 ms，用于说明主要单突触联系而非诊断标准。", 1, 4299, 4299, [300], ["neural.reflex.central_delay"], none⟩,
  ⟨"neural.reflex.rhythm", "反射中放电节律改变", "因神经元阈值、整合和网络活动不同，传入与传出的冲动频率不一定一一对应。", 1, 4306, 4306, [301], ["neural.synapse.trigger_sum"], none⟩,
  ⟨"neural.reflex.afterdischarge", "后发放与反馈", "某些环式连接与反馈网络允许外部刺激停止后输出仍短暂持续，不意味着神经元可无条件永久放电。", 1, 4306, 4306, [301], ["neural.reflex.circuit"], none⟩,
  ⟨"neural.reflex.fatigue", "中枢传递易受疲劳影响", "多突触反射的响应受递质供应、突触效能及中枢状态影响，相对轴突传导更易被改变。", 1, 4306, 4306, [301], ["neural.reflex.rhythm"], none⟩,
  ⟨"neural.reflex.renshaw", "回返性运动抑制", "α运动神经元轴突侧支驱动闰绍抑制性细胞，反馈限制运动神经元群兴奋持续和扩散。", 1, 4310, 4310, [302], ["neural.reflex.inhibition"], none⟩,
  ⟨"neural.reflex.presyn_location", "突触前抑制定位", "调控神经元可与靶投射末梢形成联系；它改变靶末梢递质输出而非直接造成其后细胞IPSP。", 1, 4311, 4327, [302, 303], ["neural.reflex.presynaptic_modulation"], none⟩,
  ⟨"neural.reflex.postsyn_facilitation", "突触后易化", "多输入产生的EPSP叠加可使整合区更接近阈值；这一过程与突触前递质释放概率增加有区别。", 1, 4341, 4341, [303], ["neural.synapse.trigger_sum", "neural.reflex.presynaptic_modulation"], none⟩,
  ⟨"neural.sensory.three_neurons", "典型三级感觉接替", "躯体意识感觉经典路线中，第一级位于感觉神经节，第二级在脊髓或脑干换元，第三级多经丘脑投射皮层。", 2, 4345, 4347, [303, 304], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.dorsal_column", "后索体部走行", "后索内由不同身体部位来的纤维具有拓扑排列，延髓薄束核和楔束核接替后进入内侧丘系。", 2, 4347, 4351, [304], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.anterolateral", "前外侧系统", "痛温觉及部分粗触觉传入在脊髓换元后，多经前白连合交叉形成上行前外侧系统。", 2, 4347, 4351, [304], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.trigeminal", "头面部感觉传入", "头面部一般感觉多经三叉相关神经节及脑干核团接替，再投射丘脑等中枢；不完全沿脊髓后索线路。", 2, 4352, 4352, [305], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.thalamus.relay", "丘脑感觉接替", "多数意识感觉信号经相应丘脑核接替再投射皮层，丘脑还参与信息整合及网络调制。", 2, 4352, 4352, [305], ["neural.sensory.thalamic_projection"], none⟩,
  ⟨"neural.sensory.s1_area", "第一感觉区的面积规律", "皮肤与身体各区域的感觉皮层代表大小与感受器密度和精细分辨需求相关，而非身体占据的物理面积。", 2, 4353, 4356, [305, 306], ["neural.sensory.cortex_map"], none⟩,
  ⟨"neural.sensory.plasticity", "躯体感觉皮层可塑性", "感觉传入及活动经历变化可改变皮层神经元之间的功能联系和代表区组织。", 2, 4355, 4356, [306], ["neural.sensory.cortex_map"], none⟩,
  ⟨"neural.sensory.s2", "第二躯体感觉区", "第二感觉区位于外侧沟附近并参与较复杂体感整合，双侧输入相对显著，与S1拓扑组织不同。", 2, 4357, 4359, [306], ["neural.sensory.cortex_map"], none⟩,
  ⟨"neural.sensory.proprioception", "本体感觉的皮层和小脑处理", "有意识本体信息通过上行线路到感觉皮层；相关感觉信息也进入运动调控网络和小脑。", 2, 4360, 4361, [306], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.pain_processing", "痛觉多维中枢处理", "痛觉定位和强度辨别、情绪及自主反应依赖不同而相互联结的中枢网络。", 2, 4362, 4362, [306], ["neural.sensory.ascending_route"], none⟩,
  ⟨"neural.sensory.visceral_afferent", "内脏传入神经走行", "内脏感觉纤维可与自主神经束伴行，但它们本身是感觉传入，不应将其分类为传出交感或副交感神经元。", 2, 4364, 4369, [307], [], none⟩,
  ⟨"neural.sensory.visceral_central", "内脏感觉中枢分析", "内脏传入经脑干和脊髓等接替，可参与内脏反射、情绪和感觉皮层活动，内脏痛处理分散。", 2, 4365, 4371, [307], ["neural.sensory.visceral_afferent"], none⟩,
  ⟨"neural.motor.cpg", "节律运动与中枢模式发生", "呼吸、行走等重复动作依赖能够组织节律性输出的神经网络，并受感觉反馈和高级控制。", 3, 4380, 4380, [308], ["neural.motor.movement_type"], none⟩,
  ⟨"neural.motor.posture", "姿势与随意运动协调", "身体姿势为有目的运动提供稳定基础，反射调节、前馈及反馈共同维持平衡。", 3, 4384, 4385, [308, 309, 310], ["neural.motor.control_level"], none⟩,
  ⟨"neural.motor.final_common_path", "运动神经元最终共同通路", "不同高级运动命令和感觉反射在脊髓运动神经元整合，其输出最终驱动相应骨骼肌。", 3, 4389, 4390, [309], ["neural.motor.motor_neuron"], none⟩,
  ⟨"neural.motor.motor_unit", "运动单位与精细控制", "一个α运动神经元及其所支配的全部梭外肌纤维构成一个运动单位；精细运动通常使用较小单位。", 3, 4390, 4390, [309], ["neural.motor.motor_neuron"], none⟩,
  ⟨"neural.motor.spindle.structure", "肌梭的并联结构", "肌梭与梭外肌大致并联，中间感受装置监测长度，两端梭内肌收缩调整感受区张力。", 3, 4394, 4396, [310], ["neural.motor.spindle_response"], none⟩,
  ⟨"neural.motor.ia_ii", "肌梭传入类型", "肌梭Ia传入对肌长及变化速度敏感，II类传入相对偏向肌长相关信息，均用于本体感觉。", 3, 4394, 4401, [310, 311], ["neural.motor.spindle_response"], none⟩,
  ⟨"neural.motor.gamma_loop", "γ环路的力学反馈", "γ兴奋使梭内肌两端收缩，可能加强Ia输入；Ia再兴奋α运动神经元，反射性影响梭外肌张力。", 3, 4396, 4401, [310, 311], ["neural.motor.motor_neuron", "neural.motor.spindle_response"], none⟩,
  ⟨"neural.motor.alpha_gamma", "α-γ共同激活意义", "随意收缩中同步调节α和γ输出，可避免肌肉缩短时肌梭过度松弛，保留本体反馈。", 3, 4398, 4401, [310, 311], ["neural.motor.spindle_response"], none⟩,
  ⟨"neural.motor.tendon_reflex", "腱反射主要线路", "快速牵张激活肌梭Ia，直接兴奋同名肌α运动神经元形成短暂收缩；不是腱器官引起的主要反射。", 3, 4394, 4401, [310, 311], ["neural.motor.reciprocal", "neural.motor.stretch_reflex"], none⟩,
  ⟨"neural.motor.tone", "肌紧张的反射性成分", "肌紧张包含抗重力姿势维持中的持续反射性收缩，也受非反射性机械性质及高级中枢调节。", 3, 4401, 4401, [311], ["neural.motor.stretch_reflex"], none⟩,
  ⟨"neural.motor.brainstem.reticular", "网状结构对肌张力的调节", "脑干网状结构的不同下行系统可促进或限制脊髓运动神经元兴奋，受更高中枢输入调节。", 3, 4403, 4408, [311, 312], ["neural.motor.control_level"], none⟩,
  ⟨"neural.motor.decerebrate", "去大脑僵直的实验解释", "经典生理实验显示失去部分高级抑制影响后，脑干易化相对占优势可使抗重力肌张力增强。仅作历史机制解释。", 3, 4409, 4420, [312, 313], ["neural.motor.rigidity"], none⟩,
  ⟨"neural.motor.postural_reflex", "状态反射与翻正反射", "脑干整合前庭和本体等输入调整身体各部肌张力，帮助维持正常头位和身体姿势。", 3, 4421, 4423, [313], ["neural.motor.control_level"], none⟩,
  ⟨"neural.motor.basal_components", "基底神经节主要节点", "经典运动环包含纹状体、苍白球内外部、丘脑底核、黑质等相互连接的节点，并与丘脑皮层环相联。", 3, 4424, 4433, [314, 315], ["neural.motor.basal_pathway"], none⟩,
  ⟨"neural.motor.basal_disinhibition", "直接通路去抑制原理", "直接通路抑制本来抑制丘脑的输出核，使丘脑输出在简化条件下增强；两次抑制不等于任一真实网络总输出。", 3, 4427, 4433, [314, 315], ["neural.motor.basal_pathway"], none⟩,
  ⟨"neural.motor.basal_indirect", "间接通路的中继机制", "纹状体间接通路抑制GPe，减弱对STN抑制，STN兴奋输出核，增强对丘脑抑制。", 3, 4427, 4433, [314, 315], ["neural.motor.basal_pathway"], none⟩,
  ⟨"neural.motor.basal_role", "基底神经节的运动选择", "基底神经节与皮层构成回路，帮助选择及启动适宜运动、限制竞争性运动模式，并参与习惯学习。", 3, 4434, 4437, [315], ["neural.motor.basal_pathway"], none⟩,
  ⟨"neural.motor.basal_disorder_contrast", "低运动与过度运动机制对照", "经典教学把不同基底核线路失衡与运动过少或过多联系；真实疾病涉及多个神经系统与非运动表现。", 3, 4436, 4437, [315], ["neural.motor.basal_dopamine", "neural.motor.basal_pathway"], none⟩,
  ⟨"neural.motor.cerebellar_feedback", "小脑运动误差修正", "小脑比较运动命令及感觉反馈并参与误差校正，帮助运动平稳、协调、精确。", 3, 4438, 4452, [316, 317], ["neural.motor.cerebellar_zone"], none⟩,
  ⟨"neural.motor.cerebellar_balance", "前庭小脑联系", "前庭小脑接收前庭相关输入并经相应输出网络调节姿势、平衡和眼球运动。", 3, 4446, 4448, [316], ["neural.motor.cerebellar_zone"], none⟩,
  ⟨"neural.motor.cerebellar_spinal", "脊髓小脑联系", "脊髓小脑接收本体和皮层运动相关信息，用于调节正在发生的运动和肌张力。", 3, 4449, 4450, [317], ["neural.motor.cerebellar_zone"], none⟩,
  ⟨"neural.motor.cerebellar_cortical", "皮层小脑联系", "皮层小脑与大脑皮层经脑桥和丘脑等建立回路，参与运动计划和技巧性运动协调。", 3, 4451, 4452, [317], ["neural.motor.cerebellar_zone"], none⟩,
  ⟨"neural.motor.cerebellar_ataxia", "小脑失调的生理含义", "小脑协调机制受损可使运动误差、时序和方向控制异常；这种机制解释不能单独诊断患者。", 3, 4450, 4452, [317], ["neural.motor.cerebellar_feedback"], none⟩,
  ⟨"neural.motor.m1_map", "初级运动区定位与映射", "初级运动区具有大致体部拓扑排列，对侧远端精细动作代表突出；多个区域共同参与动作。", 3, 4455, 4457, [317, 318], ["neural.motor.cortical_region"], none⟩,
  ⟨"neural.motor.premotor", "皮层高级运动区域", "前运动区及辅助运动区参与动作准备、动作序列和感觉线索相关运动选择。", 3, 4458, 4460, [318], ["neural.motor.cortical_region"], none⟩,
  ⟨"neural.motor.corticobulbar", "皮层脑干束", "皮层经内囊等发出的下行投射到脑干运动系统，参与头面部等随意运动。", 3, 4461, 4463, [318], ["neural.motor.control_level"], none⟩,
  ⟨"neural.motor.descending_posture", "高级皮层姿势控制", "皮层还通过脑干等下行通路影响姿势、平衡和肌张力，实现运动与姿势协同。", 3, 4466, 4467, [319], ["neural.motor.postural_reflex"], none⟩,
  ⟨"neural.autonomic.ganglion", "自主神经两级输出", "一般自主传出由中枢节前神经元及外周节后神经元组成，神经节内存在整合和特定递质连接。", 4, 4473, 4477, [319, 320], ["neural.autonomic.branch"], none⟩,
  ⟨"neural.autonomic.medulla", "肾上腺髓质作为特化节", "髓质嗜铬细胞接收交感节前胆碱能输入，经血液释放儿茶酚胺，区别于直接支配器官的节后轴突。", 4, 4477, 4477, [319, 320, 321], ["neural.autonomic.transmitter"], none⟩,
  ⟨"neural.autonomic.dual", "双重支配与非双重支配", "许多器官接受两支神经调节，但多数血管和汗腺等存在主要由交感控制的情形；不能假设每个器官都有成对拮抗输入。", 4, 4478, 4479, [320, 321, 322], ["neural.autonomic.branch"], none⟩,
  ⟨"neural.autonomic.tone", "自主神经紧张性活动", "静息时自主神经仍可有持续基础放电，输出可通过增强或减弱原有活动而调整效应。", 4, 4547, 4548, [321], ["neural.autonomic.branch"], none⟩,
  ⟨"neural.autonomic.opposition", "相互拮抗与协同", "两支神经可对同一受体组织产生相反倾向，也可能相互协作；器官的净效应取决于具体状态。", 4, 4547, 4551, [321, 322], ["neural.autonomic.cardiac"], none⟩,
  ⟨"neural.autonomic.context", "效应器状态影响效应", "自主输出效应依赖受体分布和效应器功能状态，不能只从神经名称推断所有组织收缩或舒张方向。", 4, 4549, 4549, [322], ["neural.autonomic.smooth_muscle"], none⟩,
  ⟨"neural.autonomic.sympathetic_scope", "交感调节作用范围", "交感系统常参与应激时全身资源重新分配，也可进行区域性精细调节，并非每次反应都全身一致。", 4, 4550, 4551, [322], ["neural.autonomic.branch"], none⟩,
  ⟨"neural.autonomic.parasympathetic_scope", "副交感调节作用范围", "副交感调节相对局部，常支持消化、排泄及稳态恢复，但不是简单与交感全部效应对立。", 4, 4551, 4551, [322], ["neural.autonomic.branch"], none⟩,
  ⟨"neural.autonomic.spinal", "脊髓内脏反射", "脊髓提供内脏反射基础回路，高位中枢仍可调节其阈值、时序和协调。", 4, 4554, 4555, [322], ["neural.autonomic.control_level"], none⟩,
  ⟨"neural.autonomic.brainstem", "脑干内脏整合", "脑干协调多种反射和基本生命活动，并接受来自外周与更高中枢的信号。", 4, 4556, 4557, [322], ["neural.autonomic.control_level"], none⟩,
  ⟨"neural.autonomic.hypothalamus", "下丘脑内稳态整合", "下丘脑整合温度、渗透压及神经内分泌等信号，经自主与内分泌输出调节机体稳态。", 4, 4558, 4561, [322, 323], ["neural.autonomic.control_level"], none⟩,
  ⟨"neural.autonomic.limbic", "边缘系统与内脏反应", "边缘系统与下丘脑、脑干和新皮层联系，使情绪体验、记忆和内脏反应相互关联。", 4, 4562, 4567, [323, 324], ["neural.autonomic.control_level"], none⟩,
  ⟨"neural.behavior.instinct", "本能行为", "本能行为是具有进化基础的生存相关活动，也可受经验、感知和环境调制。", 4, 4568, 4570, [324], [], none⟩,
  ⟨"neural.behavior.feeding", "摄食调节网络", "摄食行为受下丘脑和其他脑区整合外周生理状态、感觉输入及奖赏信号的影响；非单一开关模型。", 4, 4571, 4574, [324], [], none⟩,
  ⟨"neural.behavior.angii_thirst", "容量性口渴", "容量降低时肾素-血管紧张素系统及压力容量感受信息参与渴觉和保水反馈。", 4, 4575, 4579, [324], ["neural.autonomic.thirst"], none⟩,
  ⟨"neural.behavior.osmotic_thirst", "渗透性口渴", "血浆有效渗透压变化通过终板周围相关渗透感受系统，引起渴觉及升压素调节。", 4, 4580, 4580, [325], ["neural.autonomic.thirst"], none⟩,
  ⟨"neural.behavior.emotion", "情绪的神经调控", "情绪体验及表现由皮层、边缘系统、下丘脑和脑干等网络共同产生，伴随认知和生理成分。", 4, 4581, 4583, [325], [], none⟩,
  ⟨"neural.behavior.autonomic_reaction", "情绪的自主反应", "情绪相关神经活动可影响心血管、呼吸、汗腺及消化调节，反应形式依情境而异。", 4, 4583, 4585, [326], ["neural.behavior.emotion"], none⟩,
  ⟨"neural.behavior.endocrine_reaction", "情绪与内分泌反馈", "情绪与应激通过中枢和内分泌网络产生激素变化，后者可反馈影响中枢状态。", 4, 4586, 4586, [326], ["neural.behavior.emotion"], none⟩,
  ⟨"neural.behavior.motivation", "动机的神经基础", "动机使心理与生理状态、预期结果和环境线索影响行为选择及持续。", 4, 4587, 4588, [326], [], none⟩,
  ⟨"neural.behavior.addiction", "成瘾的神经机制概述", "成瘾涉及强化、动机和控制网络的长期适应，包括多巴胺相关调节；不能化约为单一递质含量。该条仅解释概念。", 4, 4589, 4589, [326], ["neural.behavior.motivation"], none⟩,
  ⟨"neural.eeg.origin", "头皮脑电信号的来源", "头皮EEG反映大量皮层神经元电活动的空间和时间总和，主要与同步突触后电流相关，而非单个动作电位记录。", 5, 4593, 4596, [326], [], none⟩,
  ⟨"neural.eeg.sync", "脑电同步化与去同步化", "较同步群体活动常形成较大慢波，去同步化时脑电常呈低幅较快活动，但频率和幅度均受到脑区及状态影响。", 5, 4597, 4599, [326, 327], ["neural.eeg.band_reference"], none⟩,
  ⟨"neural.eeg.evoked", "皮层诱发电位", "刺激相关神经网络可产生时间锁定的电位变化，体感、听觉、视觉诱发电位反映各自通路的群体反应。", 5, 4600, 4610, [328], [], none⟩,
  ⟨"neural.eeg.averaging", "诱发电位叠加平均", "重复提取与刺激同步的记录片段并作平均，可突出重复的时间锁定成分而削弱非相干噪声。", 5, 4602, 4608, [328], ["neural.eeg.evoked"], none⟩,
  ⟨"neural.sleep.physiology", "睡眠的主动生理过程", "睡眠是具有节律及可逆性的脑功能状态，由促眠和促醒网络主动调节，参与恢复及认知功能。", 5, 4612, 4614, [328, 329, 330], ["neural.sleep.wake_controller"], none⟩,
  ⟨"neural.sleep.n3", "N3深睡慢波", "NREM第三期慢波比例突出，神经活动趋向同步；教材给出幅度与比例等参考，不由单个数字作个体分期。", 5, 4615, 4617, [328, 329], ["neural.sleep.stage"], none⟩,
  ⟨"neural.sleep.rem_atonia", "REM骨骼肌失张力", "REM典型快速眼动和大部分骨骼肌活动受抑，与去同步化脑电并存；部分肌肉活动仍保留。", 5, 4617, 4617, [329], ["neural.sleep.nrem_rem"], none⟩,
  ⟨"neural.sleep.cycle", "整夜睡眠时相交替", "夜间通常有多轮NREM与REM交替，早夜较多深睡，后半夜REM相对增多；各周期长度并非恒定。", 5, 4617, 4620, [329, 330], ["neural.sleep.stage"], none⟩,
  ⟨"neural.sleep.aras", "网状结构上行激动系统", "脑干网状结构及其上行投射参与皮层活动水平和觉醒维持，与特异性感觉信息传递不同。", 5, 4621, 4625, [330], ["neural.sleep.wake_controller"], none⟩,
  ⟨"neural.sleep.vlpo", "VLPO促眠网络", "腹外侧视前区神经元通过抑制若干促醒核团活动，参与从觉醒向NREM转变。", 5, 4626, 4626, [331], ["neural.sleep.wake_controller"], none⟩,
  ⟨"neural.sleep.circadian", "昼夜节律对睡眠调节", "视交叉上核通过间接联系协调促醒和促眠网络的时相，不等同于单纯睡眠深度调节。", 5, 4626, 4626, [331], ["neural.sleep.wake_controller"], none⟩,
  ⟨"neural.sleep.rem_network", "REM相关网络", "脑桥相关神经网络参与REM期快波、眼动及肌张力减弱，完整机制涉及多个神经元群。", 5, 4626, 4626, [331], ["neural.sleep.nrem_rem"], none⟩,
  ⟨"neural.learning.extinction", "条件反射消退", "条件刺激反复出现而预期的无条件刺激未出现时，已形成的条件反应可能减弱；消退不一定等于痕迹彻底删除。", 6, 4633, 4633, [332], ["neural.learning.type"], none⟩,
  ⟨"neural.learning.habituation_vs_fatigue", "习惯化与疲劳区别", "习惯化体现对重复无重要意义输入的反应下降，是学习现象，不能仅由感受器适应或效应器疲劳解释。", 6, 4632, 4632, [332], ["neural.learning.type"], none⟩,
  ⟨"neural.memory.episodic", "情景记忆", "情景记忆涉及特定经历及其时空背景，属于可进入意识的陈述性记忆。", 6, 4636, 4636, [332], ["neural.memory.type"], none⟩,
  ⟨"neural.memory.semantic", "语义记忆", "语义记忆支持词义、事实与一般知识，可与亲历情景相互联系而不完全依赖其细节。", 6, 4636, 4636, [332], ["neural.memory.type"], none⟩,
  ⟨"neural.memory.procedural", "程序性记忆", "多次练习形成的技巧及习惯可表现为行为能力，不一定需要语言陈述每个动作步骤。", 6, 4637, 4638, [332], ["neural.memory.type"], none⟩,
  ⟨"neural.memory.working", "工作记忆功能", "工作记忆在任务中暂时维持并组织信息，容量有限且易受干扰。", 6, 4639, 4639, [333], ["neural.memory.time_scale"], none⟩,
  ⟨"neural.memory.consolidation", "记忆巩固", "新信息经过多层次加工与巩固过程可形成更持久记忆，早期陈述性记忆的巩固涉及海马。", 6, 4640, 4643, [333, 334], ["neural.memory.time_scale"], none⟩,
  ⟨"neural.memory.hippocampal_role", "海马对陈述性记忆形成的作用", "海马与皮层联络网络参与新陈述性记忆形成；并非所有长时记忆都永久储存在海马。", 6, 4643, 4643, [333, 334], ["neural.memory.consolidation"], none⟩,
  ⟨"neural.memory.synaptic_basis", "记忆与突触可塑性关联", "突触结构与效能改变是学习记忆候选细胞机制，可塑性证据不等同于已完整解释全部记忆。", 6, 4644, 4650, [334], ["neural.plasticity.ca1", "neural.memory.consolidation"], none⟩,
  ⟨"neural.memory.protein", "长时程变化与蛋白合成", "某些长期可塑性与蛋白合成、受体及突触结构改变有关，短期和长期机制并不完全一致。", 6, 4651, 4651, [334], ["neural.memory.synaptic_basis"], none⟩,
  ⟨"neural.language.lateralization", "语言功能半球优势", "多数人语言处理表现出左半球优势，但个体侧化存在差异，不能以利手确定所有人的语言定位。", 6, 4654, 4656, [334], ["neural.language.region"], none⟩,
  ⟨"neural.language.network", "视觉词汇转换的经典示意", "看见文字或物体并组织语言表达涉及视觉分析、语义和语言网络、运动规划及输出协作。", 6, 4659, 4661, [335], ["neural.language.region"], none⟩,
  ⟨"neural.language.connectivity", "语言功能区间信息交流", "不同语言功能相关区经联合纤维相联；改变区间传递也可影响语言功能，不能简单归为一个孤立中枢。", 6, 4658, 4661, [335], ["neural.language.region"], none⟩,
  ⟨"neural.cognition.other", "大脑皮层其他认知功能", "认知涉及感觉整合、注意、空间处理、计划及执行等分布式神经网络，而非单一皮层点。", 6, 4662, 4663, [335, 336], [], none⟩,
  ⟨"neural.cognition.hemispheres", "两半球功能互补", "半球具有相对专业化但通过胼胝体等联系进行整合；常见侧化规律不意味着两半球完全独立。", 6, 4664, 4665, [336], [], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 90000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 90000 in
theorem everySectionCovered :
    ([1,2,3,4,5,6] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 90000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 6 ∧ 3993 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 4677) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (280 ≤ p ∧ p ≤ 336))) = true := by
  decide

set_option maxRecDepth 90000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 209 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 67 := by decide

end NeuralCatalog
