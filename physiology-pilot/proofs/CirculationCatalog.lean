import Std

namespace CirculationCatalog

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
  ⟨"circulation.system.overview", "心血管系统与淋巴系统", "心脏驱动血液经动脉到组织交换网络，静脉回收血液；淋巴系统回流部分组织液和蛋白质。", 1, 1169, 1169, [79], [], none⟩,
  ⟨"circulation.pump.cycle_duration", "心动周期与心率", "规则节律时周期长为60/心率秒；75次/分对应0.8秒。心率增加主要缩短舒张期。", 1, 1174, 1174, [79], ["circulation.system.overview"], some "circulation.pump.cycle_duration"⟩,
  ⟨"circulation.pump.atrial_filling", "心房收缩与心室充盈", "全心舒张时完成大部分充盈，心房收缩补充舒张末期充盈；书中约75%及25%的比例是教学示例。", 1, 1177, 1178, [80], ["circulation.pump.cycle_duration"], none⟩,
  ⟨"circulation.pump.iso_contraction", "等容收缩期", "室压超过房压后房室瓣关闭，半月瓣尚闭，心室容积暂不变而室压迅速上升。", 1, 1179, 1180, [80], ["circulation.pump.cycle_duration"], none⟩,
  ⟨"circulation.pump.rapid_ejection", "快速射血期", "室压推动半月瓣开放，快速射血时心室容积减小，室压与动脉压可继续上升。", 1, 1184, 1187, [80], ["circulation.pump.iso_contraction"], none⟩,
  ⟨"circulation.pump.reduced_ejection", "减慢射血期", "后期室压略低于动脉压时，血液动量仍可维持前向射血；不可只凭瞬时压差判断瓣膜开闭。", 1, 1188, 1210, [80, 81], ["circulation.pump.rapid_ejection"], none⟩,
  ⟨"circulation.pump.iso_relaxation", "等容舒张期", "半月瓣已关闭而房室瓣尚未开启，心室容积暂不变，室压迅速下降。", 1, 1211, 1211, [81], ["circulation.pump.reduced_ejection"], none⟩,
  ⟨"circulation.pump.ventricular_filling", "快速和减慢充盈", "室压低于房压后房室瓣开放，血液先迅速流入随后减慢，心房收缩补充舒张末充盈。", 1, 1211, 1213, [81, 82], ["circulation.pump.iso_relaxation"], none⟩,
  ⟨"circulation.pump.phase", "心动周期七个时相", "等容收缩、快速及减慢射血、等容舒张、快速及减慢充盈、心房收缩，对应固定的教学瓣膜状态、容积方向及主要血流方向。", 1, 1190, 1210, [81], ["circulation.pump.iso_contraction", "circulation.pump.ventricular_filling"], some "circulation.pump.phase"⟩,
  ⟨"circulation.pump.atrial_pressure", "心房压力a、c、v波", "心房收缩、房室瓣运动及静脉充盈使心房压力曲线出现三个典型正向波。", 1, 1213, 1213, [81, 82], ["circulation.pump.atrial_filling"], none⟩,
  ⟨"circulation.pump.stroke_metrics", "搏出量与射血分数", "SV=EDV−ESV，EF=SV/EDV×100%。教材示例125、55 mL得到70 mL和56%，参考EF55–65%，不单凭数值诊断。", 1, 1216, 1217, [82], ["circulation.pump.phase"], some "circulation.pump.stroke_metrics"⟩,
  ⟨"circulation.pump.cardiac_output", "心输出量", "每分钟一侧心室射血量等于心率乘搏出量；70 mL×75次/分为5250 mL/min。稳定循环时左右室平均输出相同。", 1, 1218, 1218, [82], ["circulation.pump.stroke_metrics", "circulation.pump.cycle_duration"], some "circulation.pump.cardiac_output"⟩,
  ⟨"circulation.pump.cardiac_index", "心指数", "CO除以体表面积便于比较不同身材；教材静息心指数约3.0–3.5 L/(min·m²)。", 1, 1219, 1226, [82], ["circulation.pump.cardiac_output"], some "circulation.pump.cardiac_index"⟩,
  ⟨"circulation.pump.reserve", "心泵功能储备", "最大心输出量减静息输出量表示每分钟可以增加的射血量。", 1, 1228, 1228, [82, 83], ["circulation.pump.cardiac_output"], some "circulation.pump.reserve"⟩,
  ⟨"circulation.pump.preload", "心肌前负荷", "舒张末充盈量影响肌节初长度；舒张末压与其有关并受顺应性影响。", 1, 1231, 1232, [83, 84], ["circulation.pump.stroke_metrics"], none⟩,
  ⟨"circulation.pump.frank_starling", "Frank–Starling异长调节", "心室功能曲线上升支前负荷增大提高搏出量，使射血量适应静脉回流；不能无限外推。", 1, 1233, 1244, [84, 85], ["circulation.pump.preload"], none⟩,
  ⟨"circulation.pump.diastolic_filling_factors", "舒张充盈的决定因素", "回心血量、舒张时间、心室钙回收与主动舒张、顺应性及外部约束共同影响充盈。", 1, 1244, 1252, [85], ["circulation.pump.ventricular_filling", "circulation.pump.preload"], none⟩,
  ⟨"circulation.pump.afterload", "心室后负荷", "其他条件固定时大动脉压力上升增加射血后负荷、延长等容收缩、减少搏出量，整体调节可能改变结果。", 1, 1253, 1257, [85, 86], ["circulation.pump.iso_contraction", "circulation.pump.stroke_metrics"], none⟩,
  ⟨"circulation.pump.contractility", "心肌收缩能力与等长调节", "心肌内在收缩性能可独立于前后负荷改变；同等条件下收缩能力提高可增加搏出量。钙和横桥活动参与调节。", 1, 1259, 1276, [86], ["circulation.pump.stroke_metrics"], none⟩,
  ⟨"circulation.pump.load_effect", "单因素泵血变化推断", "控制其余因素且前负荷在上升支时，前负荷或收缩力上升令搏出量倾向增加，后负荷上升令其减少。", 1, 1232, 1276, [83, 84, 85, 86], ["circulation.pump.frank_starling", "circulation.pump.afterload", "circulation.pump.contractility"], some "circulation.pump.load_effect"⟩,
  ⟨"circulation.pump.heart_rate_effect", "心率与心输出量", "搏出量固定时心率增加使输出增加；过快心率过度缩短舒张充盈，整体输出未必增大。", 1, 1278, 1278, [86, 87], ["circulation.pump.cardiac_output", "circulation.pump.diastolic_filling_factors"], none⟩,
  ⟨"circulation.pump.dpdt", "心室压力变化率", "室压最大上升和下降速率反映收缩舒张动力学，但也受负荷和测量条件影响。", 1, 1281, 1286, [87, 88], ["circulation.pump.contractility", "circulation.pump.diastolic_filling_factors"], none⟩,
  ⟨"circulation.pump.imaging", "容积与充盈功能评价", "超声及磁共振等可评价心室容积和充盈时相，实际评估应结合多指标。", 1, 1287, 1291, [88], ["circulation.pump.stroke_metrics", "circulation.pump.diastolic_filling_factors"], none⟩,
  ⟨"circulation.pump.work", "每搏功与每分功", "外功包括压力容积功以及血流动能；搏出量乘平均动脉与心房压力差得到压力功近似，每分功为搏功乘心率。", 1, 1295, 1305, [88, 89], ["circulation.pump.cardiac_output"], some "circulation.pump.work"⟩,
  ⟨"circulation.pump.pv_loop", "心室压力–容积环", "心室充盈、等容收缩、射血及等容舒张构成环，其宽度是SV，环面积表示每搏机械外功；负荷、顺应性及收缩力使其变形。", 1, 1306, 1314, [89, 90], ["circulation.pump.phase", "circulation.pump.work"], none⟩,
  ⟨"circulation.pump.heart_sound", "四种心音", "S1关房室瓣与收缩开始，S2关半月瓣与舒张开始，S3快速充盈末振动，S4舒张末心房收缩相关振动。", 1, 1316, 1325, [90], ["circulation.pump.phase"], some "circulation.pump.heart_sound"⟩,
  ⟨"circulation.electric.cell_types", "心肌工作与自律细胞", "心肌具有兴奋、传导、自律、收缩等特性；快慢反应细胞按0期主要离子机制划分。", 2, 1328, 1332, [90, 91], ["circulation.system.overview"], none⟩,
  ⟨"circulation.electric.resting", "心室肌静息电位", "钾浓度梯度与内向整流钾电流构成稳定静息电位的主要机制，内向整流不等同电流方向永远向内。", 2, 1333, 1358, [91], ["circulation.electric.cell_types"], none⟩,
  ⟨"circulation.electric.ventricular_p0", "快反应心肌0期", "阈值激活快钠通道引起再生性内向钠电流，形成陡峭去极化。", 2, 1358, 1369, [91, 92], ["circulation.electric.resting"], none⟩,
  ⟨"circulation.electric.ventricular_p1", "心室肌1期", "快钠通道失活，瞬时外向电流以钾外流为主，形成早期复极。", 2, 1370, 1380, [92], ["circulation.electric.ventricular_p0"], none⟩,
  ⟨"circulation.electric.ventricular_p2", "心室肌2期平台", "慢钙内流与外向钾电流相互平衡，膜电位维持近零平台，延长动作电位。", 2, 1381, 1397, [92, 93], ["circulation.electric.ventricular_p1"], none⟩,
  ⟨"circulation.electric.ventricular_p3", "心室肌3期复极", "钙内向电流下降，钾外向电流占优；内向整流钾通道在后段恢复导电。", 2, 1397, 1406, [93], ["circulation.electric.ventricular_p2"], none⟩,
  ⟨"circulation.electric.ion_homeostasis", "心室肌4期与离子恢复", "稳定静息膜电位伴有离子转运，钠钾泵与钙转运帮助恢复离子稳态。", 2, 1407, 1415, [93], ["circulation.electric.resting"], none⟩,
  ⟨"circulation.electric.atrial_ap", "心房肌动作电位", "心房动作电位较心室短；乙酰胆碱可激活钾电流、增加外流而缩短时程。", 2, 1417, 1421, [93], ["circulation.electric.ventricular_p2"], none⟩,
  ⟨"circulation.electric.automaticity", "自律细胞4期自动去极化", "自律细胞无稳定静息期，复极后逐渐向阈电位移动，自发产生节律兴奋。", 2, 1423, 1424, [93, 94], ["circulation.electric.cell_types"], none⟩,
  ⟨"circulation.electric.sa_ap", "窦房结P细胞", "窦房结0期主要为L型钙内流，无明显1、2期，3期钾外流；4期外向钾电流衰减、If及钙电流共同参与。", 2, 1424, 1440, [94], ["circulation.electric.automaticity"], none⟩,
  ⟨"circulation.electric.purkinje_ap", "浦肯野细胞动作电位", "快反应自律细胞0–3期与心室肌类似，4期自动去极化主要涉及If增强和外向钾电流衰减。", 2, 1441, 1443, [95], ["circulation.electric.automaticity", "circulation.electric.ventricular_p0"], none⟩,
  ⟨"circulation.electric.phase_current", "三类心肌时相主要离子机制", "心室和浦肯野0期快钠内流，窦房结L型钙内流，窦房结无明显平台期；浦肯野与窦房结4期有自律活动。", 2, 1358, 1443, [91, 92, 93, 94, 95], ["circulation.electric.sa_ap", "circulation.electric.purkinje_ap", "circulation.electric.ventricular_p2"], some "circulation.electric.phase_current"⟩,
  ⟨"circulation.electric.refractory", "心肌兴奋性周期", "有效不应期不能产生传播兴奋，相对不应期需更强刺激，超常期阈值较低；绝对及局部反应时期构成ERP。", 2, 1447, 1460, [95, 96], ["circulation.electric.ventricular_p0", "circulation.electric.ventricular_p3"], some "circulation.electric.refractory"⟩,
  ⟨"circulation.electric.erp_apd", "有效不应期和动作电位时程", "ERP反映可传播兴奋的恢复，APD反映电位历时；二者有关但并非相同量。", 2, 1461, 1461, [96], ["circulation.electric.refractory"], none⟩,
  ⟨"circulation.electric.excitability", "影响心肌兴奋性的因素", "静息或最大复极电位与阈值距离、通道状态共同决定兴奋性。", 2, 1462, 1475, [96, 97], ["circulation.electric.refractory"], none⟩,
  ⟨"circulation.electric.potassium", "胞外钾与兴奋性", "钾变化影响膜电位；轻度去极化可接近阈值，而明显持续去极化使快钠通道失活，兴奋、传导可降低。", 2, 1463, 1469, [96], ["circulation.electric.excitability"], none⟩,
  ⟨"circulation.electric.channel_states", "心肌快钠通道状态", "可激活、开放及失活状态随电压和时间变化；复极并经过恢复时间可重新利用。", 2, 1475, 1481, [97], ["circulation.electric.excitability"], none⟩,
  ⟨"circulation.electric.extrasystole", "期前收缩与代偿间歇", "有效不应期外的额外激动可引起期前收缩，下一节律激动可能落在新增不应期而不传播，形成间歇；不一定完全代偿。", 2, 1481, 1482, [97], ["circulation.electric.refractory"], none⟩,
  ⟨"circulation.electric.refractory_dispersion", "不应期离散度", "不同区域的恢复时程差异影响传播及折返条件，不能单独诊断。", 2, 1483, 1491, [97, 98], ["circulation.electric.refractory"], none⟩,
  ⟨"circulation.electric.conduction_path", "正常心内激动传导顺序", "窦房结经心房及房室交界到希氏束、左右束支、浦肯野网和心室肌，表示简化正常激动顺序。", 2, 1494, 1498, [98], ["circulation.electric.automaticity"], some "circulation.electric.conduction_path"⟩,
  ⟨"circulation.electric.av_delay", "房室延搁与浦肯野传导", "房室交界传导慢，使心室收缩在心房收缩之后；浦肯野传导迅速，有利于同步兴奋。", 2, 1496, 1498, [98], ["circulation.electric.conduction_path"], none⟩,
  ⟨"circulation.electric.conduction_factors", "影响心肌传导速度的因素", "细胞直径、内阻、缝隙连接及0期上升幅度速度影响传导，快钠通道失活可减慢传导。", 2, 1500, 1508, [98, 99], ["circulation.electric.conduction_path", "circulation.electric.channel_states"], none⟩,
  ⟨"circulation.electric.pacemaker_hierarchy", "正常与潜在起搏点", "通常窦房结自律性最高，房室交界及浦肯野具较低潜在自律性，主导节律抑制后者。", 2, 1510, 1514, [99, 100], ["circulation.electric.automaticity"], none⟩,
  ⟨"circulation.electric.overdrive", "超速驱动阻抑", "较高频率激动可暂时抑制潜在起搏点；生电性钠泵活动参与，停止后存在恢复时间。", 2, 1510, 1514, [99, 100], ["circulation.electric.pacemaker_hierarchy"], none⟩,
  ⟨"circulation.electric.phase4_ramp", "4期去极化与阈值距离", "阈值与最大复极电位固定时，更快4期坡度缩短达到阈值时间；线性坡度是教学近似，非完整起搏周期。", 2, 1515, 1528, [100], ["circulation.electric.automaticity"], some "circulation.electric.phase4_ramp"⟩,
  ⟨"circulation.electric.sync", "功能合胞体与同步收缩", "缝隙连接促进心肌电耦联和同步收缩，纤维环分隔心房与心室，依正常传导系统协调。", 2, 1530, 1531, [101], ["circulation.electric.conduction_path"], none⟩,
  ⟨"circulation.electric.no_tetanus", "心肌不发生强直收缩", "有效不应期与机械收缩大部分重叠，正常心肌难以发生强直收缩，保障舒张充盈。", 2, 1531, 1545, [101], ["circulation.electric.refractory"], none⟩,
  ⟨"circulation.electric.cicr", "心肌钙致钙释放", "L型钙内流触发肌质网钙释放，钙结合肌钙蛋白促收缩；钙回收及膜转运促舒张。", 2, 1531, 1545, [101], ["circulation.electric.ventricular_p2"], none⟩,
  ⟨"circulation.electric.ecg_origin", "体表心电图的形成", "身体作为容积导体反映心肌群综合电位差，并非直接记录单细胞跨膜电位。", 2, 1549, 1554, [101, 102], ["circulation.electric.conduction_path"], none⟩,
  ⟨"circulation.electric.leads", "心电图导联", "导联记录不同方向和参考电极的电位差，同一心脏事件可呈不同波形。", 2, 1556, 1557, [102], ["circulation.electric.ecg_origin"], none⟩,
  ⟨"circulation.electric.ecg", "心电图各波和间期", "P心房去极，QRS心室去极，T心室复极；PR间期至心室去极开始，QT为心室去极至复极完成，ST对应心室总体去极，U波成因不明。", 2, 1558, 1561, [102, 103, 104], ["circulation.electric.leads"], some "circulation.electric.ecg"⟩,
  ⟨"circulation.electric.ecg_vs_ap", "心电图与细胞动作电位", "细胞兴奋时序、方向和导联位置共同决定体表波形，单个细胞平台不等于体表ST的直接记录。", 2, 1563, 1563, [104], ["circulation.electric.ecg", "circulation.electric.phase_current"], none⟩,
  ⟨"circulation.vascular.wall", "血管壁结构", "动静脉壁的内皮提供屏障及信号，平滑肌和弹性组织影响管径、顺应性；毛细血管薄壁利于交换。", 3, 1566, 1572, [104, 105], ["circulation.system.overview"], none⟩,
  ⟨"circulation.vascular.function", "功能血管分类", "弹性动脉储能，中动脉分配血流，小和微动脉主要调阻，括约肌控制交换入口，毛细血管交换，微静脉调节压力，静脉储血及回流，短路绕过交换床。", 3, 1574, 1582, [106], ["circulation.vascular.wall"], some "circulation.vascular.function"⟩,
  ⟨"circulation.vascular.elastic", "弹性储器功能", "收缩期大动脉扩张储能，舒张期回缩维持较连续血流并减弱压力波动。", 3, 1575, 1575, [106], ["circulation.vascular.function"], none⟩,
  ⟨"circulation.vascular.capacity", "静脉容量血管", "静脉薄壁且易扩张，容纳大部分循环血量，容量与张力变化影响回流。", 3, 1581, 1581, [106], ["circulation.vascular.function"], none⟩,
  ⟨"circulation.vascular.endocrine", "血管壁局部分泌", "内皮、平滑肌和其他壁细胞释放活性信号，经旁分泌或自分泌调控血管张力和结构。", 3, 1584, 1587, [106, 107], ["circulation.vascular.wall"], none⟩,
  ⟨"circulation.flow.velocity", "血流量与平均线速度", "平均线速度为容积流量除总横截面积，区域并联血管面积应合计。", 3, 1591, 1591, [107], ["circulation.vascular.function"], some "circulation.flow.velocity"⟩,
  ⟨"circulation.flow.radius_ratio", "泊肃叶定律半径四次方", "理想刚性圆管稳定层流Q=πΔP r⁴/(8ηL)；其他量固定半径加倍，流量为16倍、阻力为1/16。真实血管不总满足假设。", 3, 1591, 1601, [107, 108], ["circulation.flow.velocity"], some "circulation.flow.radius_ratio"⟩,
  ⟨"circulation.flow.laminar", "层流与湍流", "稳定圆管层流呈抛物线速度剖面，湍流流线紊乱、能量损失增大，泊肃叶关系不适用。", 3, 1591, 1596, [107, 108], ["circulation.flow.radius_ratio"], none⟩,
  ⟨"circulation.flow.reynolds", "雷诺数", "Re=ρvD/η，无量纲；速度、直径、密度增大使其提高，黏度增加使其降低，转捩阈值并非临床通用判据。", 3, 1592, 1596, [108], ["circulation.flow.laminar"], some "circulation.flow.reynolds"⟩,
  ⟨"circulation.flow.resistance", "压差、流量与血流阻力", "给定正阻力的线性简化模型中Q=(P上游−P下游)/R；真实脉动、惯性及管径变化需更复杂描述。", 3, 1598, 1601, [108], ["circulation.flow.radius_ratio"], some "circulation.flow.resistance"⟩,
  ⟨"circulation.flow.viscosity", "血液黏度影响因素", "红细胞比容、切率与血管口径影响黏度，较小血管内细胞分布与轴向流动产生法–林效应。", 3, 1602, 1605, [108, 109], ["circulation.flow.laminar"], none⟩,
  ⟨"circulation.pressure.distribution", "血管床压力分布", "沿前向血流路径压力随能量损失降低，主要压降在高阻力小动脉与微动脉。", 3, 1607, 1609, [109], ["circulation.flow.resistance"], none⟩,
  ⟨"circulation.pressure.formation", "动脉血压形成条件", "血管充盈、心室射血和外周阻力形成压力，弹性储器减少压力周期波动。", 3, 1612, 1614, [109, 110], ["circulation.vascular.elastic", "circulation.flow.resistance"], none⟩,
  ⟨"circulation.pressure.measurement", "血压测量概念", "直接方法测腔内压，间接袖带听诊等估计动脉压；测量条件影响结果。", 3, 1615, 1619, [110], ["circulation.pressure.formation"], none⟩,
  ⟨"circulation.pressure.metrics", "脉压与平均动脉压", "PP=SBP−DBP；MAP为心动周期时间平均值，常规近似DBP+PP/3，不替代波形积分。", 3, 1618, 1620, [110, 111], ["circulation.pressure.formation"], some "circulation.pressure.metrics"⟩,
  ⟨"circulation.pressure.reference", "血压参考与测量条件", "血压随年龄、体位、性别与测量情境变化，教材分类仅作学习，不用于个体诊断。", 3, 1622, 1633, [111, 112], ["circulation.pressure.metrics"], none⟩,
  ⟨"circulation.pressure.stroke_effect", "搏出量对动脉压", "其他条件固定时搏出量改变主要影响收缩压和脉压。", 3, 1635, 1636, [112], ["circulation.pressure.formation"], none⟩,
  ⟨"circulation.pressure.rate_effect", "心率对动脉压", "其他条件不变且心率变化适度时，心率增快缩短舒张外流时间，舒张压倾向升高更明显。", 3, 1637, 1637, [112], ["circulation.pressure.formation"], none⟩,
  ⟨"circulation.pressure.resistance_effect", "外周阻力对动脉压", "控制其他因素时阻力增大减慢舒张外流，舒张压往往更明显增高。", 3, 1638, 1638, [112], ["circulation.pressure.formation"], none⟩,
  ⟨"circulation.pressure.compliance_effect", "动脉顺应性与脉压", "大动脉弹性下降，同等射血引起较大压力波动，常使收缩压与脉压增大。", 3, 1639, 1639, [112], ["circulation.vascular.elastic", "circulation.pressure.metrics"], none⟩,
  ⟨"circulation.pressure.volume_effect", "循环血量与容量匹配", "有效循环充盈依赖血量与血管容量匹配，血量相同而容量变化也可影响血压。", 3, 1640, 1641, [112], ["circulation.vascular.capacity", "circulation.pressure.formation"], none⟩,
  ⟨"circulation.pressure.pulse_wave", "动脉脉搏波", "射血与弹性壁引起压力容积波，下降支含主动脉瓣关闭相关改变；传播速度高于血液质点速度。", 3, 1643, 1647, [112, 113], ["circulation.vascular.elastic"], none⟩,
  ⟨"circulation.vein.central_pressure", "中心静脉压及外周静脉压", "中心静脉压关联右心房附近的压力、心泵与容量状态；不能用单一压力确定容量状态。", 3, 1649, 1653, [113, 114], ["circulation.vascular.capacity"], none⟩,
  ⟨"circulation.vein.gravity", "体位与静水压", "站立时低位血管静水压上升，较高部位下降，静脉扩张及血流重分布影响心脏回流。", 3, 1653, 1656, [113, 114], ["circulation.vein.central_pressure"], none⟩,
  ⟨"circulation.vein.return", "静脉回流决定因素", "稳定状态回流与心输出匹配；压力差和静脉阻力决定回流，平均充盈压与心泵功能参与影响。", 3, 1657, 1659, [114], ["circulation.vein.central_pressure", "circulation.pump.cardiac_output"], none⟩,
  ⟨"circulation.vein.pumps", "肌肉泵与呼吸泵", "骨骼肌挤压、静脉瓣及胸腹压力变化共同辅助回流。", 3, 1660, 1661, [114, 115], ["circulation.vein.return"], none⟩,
  ⟨"circulation.vein.pulse", "静脉脉搏", "近心端静脉压力波可由右心房压力周期变化逆向传播形成。", 3, 1663, 1663, [115], ["circulation.vein.central_pressure"], none⟩,
  ⟨"circulation.microcirculation.structure", "微循环结构", "微动脉、后微动脉、括约肌、真毛细血管、通血毛细血管、吻合支及微静脉构成典型教学网络。", 3, 1665, 1671, [115], ["circulation.vascular.function"], none⟩,
  ⟨"circulation.microcirculation.routes", "微循环三条通路", "迂回通路主要交换；直捷通路利于快速通流；吻合支绕开交换床并参与皮肤热调节。", 3, 1673, 1675, [115, 116], ["circulation.microcirculation.structure"], none⟩,
  ⟨"circulation.microcirculation.local_flow", "微循环血流调节", "前阻力血管及括约肌舒缩调节毛细血管通流数量和交换，压力差与阻力影响流量。", 3, 1677, 1678, [116], ["circulation.microcirculation.routes", "circulation.flow.resistance"], none⟩,
  ⟨"circulation.microcirculation.exchange", "毛细血管物质交换", "溶质扩散依浓度差、通透性和面积；水通量涉及压力差，大分子亦可通过跨细胞等途径。", 3, 1680, 1683, [116, 117], ["circulation.microcirculation.structure"], none⟩,
  ⟨"circulation.microcirculation.filtration", "经典四压力有效滤过压", "EFP=毛细血管静水压+组织胶体渗透压−组织静水压−血浆胶体渗透压；正值向外，负值是经典简化模型内向内压力倾向。", 3, 1687, 1690, [117, 118], ["circulation.microcirculation.exchange"], some "circulation.microcirculation.filtration"⟩,
  ⟨"circulation.microcirculation.kf", "滤过系数", "经典液体滤过通量为EFP乘Kf，Kf由滤过面积和水通透性决定，并随组织变化。", 3, 1690, 1690, [118], ["circulation.microcirculation.filtration"], none⟩,
  ⟨"circulation.microcirculation.edema", "组织液积聚机制", "毛细血管压升高、血浆胶体渗透压降低、屏障通透性变化或淋巴回流受阻可造成组织液积聚。", 3, 1692, 1696, [118], ["circulation.microcirculation.filtration"], none⟩,
  ⟨"circulation.lymph.function", "淋巴回流的功能", "淋巴回收组织液、蛋白质，参与营养运输与免疫，并维持组织液平衡。", 3, 1698, 1698, [118], ["circulation.microcirculation.edema"], none⟩,
  ⟨"circulation.lymph.formation", "淋巴液形成与回流", "毛细淋巴管内皮入口与活瓣使组织液进入及向心运输，组织压和管壁运动影响流量。", 3, 1700, 1702, [118, 119], ["circulation.lymph.function"], none⟩,
  ⟨"circulation.regulation.sympathetic", "心交感神经作用", "心脏β1信号促进心率、房室传导、收缩及舒张动力学，涉及钙通道、If、钙回收。", 4, 1707, 1722, [119, 120], ["circulation.electric.phase4_ramp", "circulation.pump.contractility"], none⟩,
  ⟨"circulation.regulation.vagal", "心迷走神经作用", "乙酰胆碱降低cAMP并激活相关钾通道，减慢起搏和房室传导并减弱心房收缩。", 4, 1723, 1732, [120], ["circulation.electric.sa_ap", "circulation.electric.conduction_path"], none⟩,
  ⟨"circulation.regulation.tonus", "交感与迷走紧张", "二者具有基础神经活动，互相协调；典型静息迷走影响较显著。", 4, 1734, 1734, [120], ["circulation.regulation.sympathetic", "circulation.regulation.vagal"], none⟩,
  ⟨"circulation.regulation.vascular_nerves", "血管运动神经", "多数血管受交感缩血管支配；实际效应取决于受体、组织及局部调节。", 4, 1735, 1736, [120, 121], ["circulation.vascular.function"], none⟩,
  ⟨"circulation.regulation.center", "心血管中枢", "孤束核整合传入，腹外侧延髓区域及迷走运动核调控传出，脊髓与高级中枢参与整合。", 4, 1738, 1741, [121, 122], ["circulation.regulation.tonus"], none⟩,
  ⟨"circulation.regulation.baroreceptor", "动脉压力感受器与传入", "感受血管壁牵张，颈动脉窦经舌咽神经、主动脉弓经迷走神经传向孤束核。", 4, 1744, 1749, [122, 123], ["circulation.regulation.center"], none⟩,
  ⟨"circulation.regulation.baroreflex", "急性压力感受性反射", "急性血压上升使传入放电及迷走活动加强、交感减弱，心率与外周阻力下降，倾向抵消扰动；下降时相反。", 4, 1749, 1751, [123], ["circulation.regulation.baroreceptor", "circulation.regulation.tonus"], some "circulation.regulation.baroreflex"⟩,
  ⟨"circulation.regulation.baroreflex_reset", "压力反射重调定", "较敏感地缓冲快速血压变化，慢性变化时工作点可重调，并非长期稳态唯一机制。", 4, 1751, 1751, [123], ["circulation.regulation.baroreflex"], none⟩,
  ⟨"circulation.regulation.chemoreflex", "外周化学感受性反射", "低氧、CO₂或H⁺升高加强传入并改变呼吸及心血管活动，整体心率效应还依呼吸状态。", 4, 1753, 1755, [123], ["circulation.regulation.center"], none⟩,
  ⟨"circulation.regulation.volume_reflex", "心肺容量感受器反射", "低压感受器反映心肺充盈，通过神经体液影响循环血量及肾排钠排水。", 4, 1756, 1756, [124], ["circulation.regulation.center"], none⟩,
  ⟨"circulation.regulation.cardiac_afferent", "心交感传入反射", "心室机械或化学刺激经交感传入可提高交感活动，形成促进性反馈。", 4, 1757, 1757, [124], ["circulation.regulation.center"], none⟩,
  ⟨"circulation.regulation.central_ischemia", "脑缺血反应", "脑灌注明显不足可触发强交感活动；颅内压升高压迫血管也可能诱发相应反应。", 4, 1758, 1758, [124], ["circulation.regulation.center"], none⟩,
  ⟨"circulation.regulation.integration", "心血管反射整合", "运动、防御、睡眠等状态下中枢协调心泵、血管分区及其他系统，净效应不能仅从单一反射推出。", 4, 1760, 1761, [124], ["circulation.regulation.baroreflex", "circulation.regulation.chemoreflex"], none⟩,
  ⟨"circulation.regulation.ras_step", "肾素–血管紧张素经典转换", "肾素将血管紧张素原切成Ang I，ACE将Ang I转为Ang II；另有局部系统及肽链转换。", 4, 1765, 1767, [124], ["circulation.regulation.volume_reflex"], some "circulation.regulation.ras_step"⟩,
  ⟨"circulation.regulation.angii", "Ang II主要效应", "AT1信号促进血管收缩、醛固酮、水盐潴留等，参与压力与体液调节。", 4, 1768, 1774, [125], ["circulation.regulation.ras_step"], none⟩,
  ⟨"circulation.regulation.catecholamines", "肾上腺素与去甲肾上腺素", "心血管净效应取决于不同受体亲和性、浓度及组织分布，不能泛化为固定方向。", 4, 1775, 1778, [126], ["circulation.regulation.sympathetic", "circulation.regulation.vascular_nerves"], none⟩,
  ⟨"circulation.regulation.vasopressin", "血管升压素与抗利尿", "下丘脑合成、神经垂体释放，V1介导血管收缩，V2促进集合管水重吸收。", 4, 1780, 1781, [126], ["circulation.regulation.volume_reflex"], none⟩,
  ⟨"circulation.regulation.receptor", "常见受体的直接效应", "心脏β1增强心率、传导及收缩，心脏M反向；血管α1、V1促缩，β2促舒，肾V2促水重吸收。", 4, 1707, 1736, [119, 120, 121, 126], ["circulation.regulation.sympathetic", "circulation.regulation.vagal", "circulation.regulation.vascular_nerves", "circulation.regulation.vasopressin"], some "circulation.regulation.receptor"⟩,
  ⟨"circulation.regulation.no", "一氧化氮与血管舒张", "内皮NO进入血管平滑肌，激活sGC产生cGMP并降低收缩驱动。", 4, 1783, 1787, [126], ["circulation.vascular.endocrine"], none⟩,
  ⟨"circulation.regulation.pgi2_edhf", "PGI2与内皮超极化因子", "前列环素促舒张并抑制血小板聚集，内皮超极化信号可经钾通道促舒张。", 4, 1788, 1790, [126], ["circulation.vascular.endocrine"], none⟩,
  ⟨"circulation.regulation.endothelin", "内皮素作用", "内皮素通过特定受体产生缩血管等效应，组织及受体背景决定净效应。", 4, 1791, 1791, [126, 127], ["circulation.vascular.endocrine"], none⟩,
  ⟨"circulation.regulation.kinin", "激肽系统", "激肽释放酶水解激肽原产生激肽，参与局部血管舒张与通透性调节。", 4, 1792, 1793, [127], ["circulation.vascular.endocrine"], none⟩,
  ⟨"circulation.regulation.natriuretic", "利尿钠肽", "心脏等来源利尿钠肽促进排钠排水并调节血管张力。", 4, 1795, 1795, [127], ["circulation.regulation.volume_reflex"], none⟩,
  ⟨"circulation.regulation.other_mediators", "其他血管活性信号", "气体信号、前列腺素、细胞因子和生长因子参与局部血管功能或重塑，效应随组织和分子不同。", 4, 1797, 1807, [128], ["circulation.vascular.endocrine"], none⟩,
  ⟨"circulation.regulation.metabolic", "局部代谢性自身调节", "许多体循环组织代谢增强时局部缺氧及代谢物增加引起阻力血管舒张，改善氧供与代谢物清除。", 4, 1810, 1813, [128], ["circulation.microcirculation.local_flow"], none⟩,
  ⟨"circulation.regulation.myogenic", "肌源性自身调节", "某些器官灌注压增加使血管受牵张而收缩、阻力增加，有助于稳定流量。", 4, 1814, 1815, [128], ["circulation.microcirculation.local_flow"], none⟩,
  ⟨"circulation.regulation.long_term", "肾–体液长期血压调节", "血压与体液平衡相互制约，肾排钠排水及神经体液信号调节更长时间尺度循环容量及压力。", 4, 1816, 1821, [128, 129], ["circulation.regulation.ras_step", "circulation.regulation.natriuretic", "circulation.regulation.baroreflex_reset"], none⟩,
  ⟨"circulation.organ.coronary_structure", "冠脉循环解剖", "冠脉从主动脉根部供应心肌；肌内血管受心肌机械活动影响。", 5, 1825, 1826, [129], ["circulation.system.overview"], none⟩,
  ⟨"circulation.organ.coronary_oxygen", "冠脉氧摄取与代谢", "心肌静息氧摄取已经较高，代谢增强时增加供氧主要依赖冠脉血流增加。", 5, 1828, 1829, [129, 130], ["circulation.organ.coronary_structure"], none⟩,
  ⟨"circulation.organ.coronary_phase", "左右冠脉血流时相", "左室收缩压迫肌内血管显著，左冠脉血流主要在舒张期；右室收缩舒张血流差别较小。", 5, 1829, 1831, [130], ["circulation.organ.coronary_structure", "circulation.pump.phase"], some "circulation.organ.coronary_phase"⟩,
  ⟨"circulation.organ.coronary_pressure", "冠脉有效灌注压", "冠脉血流受供血压、心肌内压和血管阻力影响；左冠脉灌注常与主动脉舒张压和左室舒张末压差关联。", 5, 1831, 1831, [130], ["circulation.organ.coronary_phase", "circulation.flow.resistance"], none⟩,
  ⟨"circulation.organ.coronary_regulation", "冠脉血流调节", "心肌耗氧增加时腺苷等局部代谢物舒张阻力血管，神经体液净作用受代谢需求调节。", 5, 1833, 1838, [130, 131], ["circulation.organ.coronary_oxygen", "circulation.regulation.metabolic"], none⟩,
  ⟨"circulation.organ.pulmonary_structure", "肺循环及支气管循环", "右室经肺动脉、毛细血管到肺静脉和左房参与气体交换，支气管循环属体循环。", 5, 1840, 1840, [131], ["circulation.system.overview"], none⟩,
  ⟨"circulation.organ.pulmonary_traits", "肺循环低阻低压", "肺循环阻力较低且可扩张性好，血流增加可募集及扩张血管以限制阻力变化。", 5, 1842, 1842, [131], ["circulation.organ.pulmonary_structure"], none⟩,
  ⟨"circulation.organ.local_hypoxia", "体循环与肺循环局部低氧", "典型体循环组织氧不足促舒张；局部肺泡氧分压降低促邻近肺小血管收缩而重新分配血流。不推出全身反应。", 5, 1843, 1844, [128, 131, 132], ["circulation.organ.pulmonary_traits", "circulation.regulation.metabolic"], some "circulation.organ.local_hypoxia"⟩,
  ⟨"circulation.organ.pulmonary_regulation", "肺血管神经体液调节", "肺泡氧分压、压力、血管募集及神经体液调节共同影响肺灌注分布。", 5, 1844, 1847, [131, 132], ["circulation.organ.local_hypoxia"], none⟩,
  ⟨"circulation.organ.brain_traits", "脑循环特征", "脑代谢旺盛、血供相对大，颅腔容积限制血管舒缩，脑血流稳定依赖自身调节。", 5, 1849, 1853, [132], ["circulation.system.overview"], none⟩,
  ⟨"circulation.organ.cerebral_perfusion", "脑灌注压", "简化教学CPP=MAP−ICP；颅内压升高降低灌注压，但CPP不等于脑血流量。", 5, 1855, 1855, [132], ["circulation.organ.brain_traits", "circulation.pressure.metrics"], some "circulation.organ.cerebral_perfusion"⟩,
  ⟨"circulation.organ.brain_autoregulation", "脑血流自身调节", "一定范围内脑血管阻力变化维持相对稳定血流，范围会因个体状态而异。", 5, 1855, 1855, [132], ["circulation.organ.cerebral_perfusion", "circulation.regulation.myogenic"], none⟩,
  ⟨"circulation.organ.brain_gases", "气体分压影响脑血流", "CO₂升高和明显低氧可使脑血管舒张，整体净效应依灌注压、代谢与反射。", 5, 1856, 1857, [132, 133], ["circulation.organ.brain_autoregulation"], none⟩,
  ⟨"circulation.organ.csf", "脑脊液生成及成分", "脉络丛分泌转运为主要来源，脑脊液成分与血浆不同，其生成、流动和吸收参与颅内容量。", 5, 1858, 1863, [133], ["circulation.organ.brain_traits"], none⟩,
  ⟨"circulation.organ.brain_barriers", "血脑屏障与血–脑脊液屏障", "脑毛细血管内皮紧密连接与特定转运体组成血脑屏障，脉络丛上皮是血脑脊液屏障的重要部位。", 5, 1863, 1865, [133], ["circulation.organ.csf"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 30000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 30000 in
theorem everySectionCovered :
    ([1,2,3,4,5] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 30000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 5 ∧ 1167 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 1880) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (79 ≤ p ∧ p ≤ 134))) = true := by
  decide

set_option maxRecDepth 30000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 136 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 27 := by decide

end CirculationCatalog
