import Std

namespace RespirationCatalog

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
  ⟨"respiration.overview.process", "呼吸的三个环节", "呼吸包括外呼吸（肺通气及肺换气）、血液运气及组织换气；组织利用氧并生成二氧化碳，肺与肾共同参与酸碱稳态。", 1, 1883, 1884, [135], [], none⟩,
  ⟨"respiration.ventilation.definition", "肺通气", "外界与肺泡间气体进出称肺通气，胸廓和呼吸肌驱动肺容积变化，气道是气体通道。", 1, 1886, 1888, [135, 136], ["respiration.overview.process"], none⟩,
  ⟨"respiration.ventilation.pressure_flow", "肺通气直接动力", "气道通畅而忽略惯性时，大气压高于肺泡压则气体进入，反之流出，两者相等无净流动。呼吸运动是建立压差的原动力。", 1, 1890, 1892, [136, 137, 138], ["respiration.ventilation.definition"], some "respiration.ventilation.pressure_flow"⟩,
  ⟨"respiration.ventilation.muscle_phase", "平静与用力呼吸的肌肉机制", "平静吸气由膈肌和肋间外肌主动收缩；平静呼气主要靠弹性回缩。用力吸气募集辅助吸气肌，用力呼气由腹肌、肋间内肌等主动参与。", 1, 1891, 1905, [136, 137], ["respiration.ventilation.pressure_flow"], some "respiration.ventilation.muscle_phase"⟩,
  ⟨"respiration.ventilation.patterns", "腹式与胸式呼吸", "膈肌主导的运动为腹式呼吸，肋间肌相对主导为胸式呼吸；实际呼吸常由两种机制共同参与。", 1, 1893, 1895, [136], ["respiration.ventilation.muscle_phase"], none⟩,
  ⟨"respiration.ventilation.alveolar_pressure", "肺内压的周期波动", "吸气时肺内压低于大气压，呼气时高于大气压；通畅的气道中吸气末及呼气末气流停止时两者相等。", 1, 1905, 1908, [137, 138], ["respiration.ventilation.pressure_flow"], none⟩,
  ⟨"respiration.ventilation.artificial_concept", "正压与负压人工通气概念", "人工通气可通过改变气道或胸腔周围压力建立气体流动梯度；此条仅描述物理原理，不提供呼吸支持设置。", 1, 1908, 1908, [138], ["respiration.ventilation.pressure_flow"], none⟩,
  ⟨"respiration.ventilation.pleura", "胸膜腔与胸膜腔内压", "胸膜腔为壁层和脏层胸膜间潜在密闭腔隙，薄液层润滑并使肺随胸廓运动；相对大气压通常为负。", 1, 1909, 1911, [138], ["respiration.ventilation.definition"], none⟩,
  ⟨"respiration.ventilation.transpulmonary", "跨肺压", "跨肺压=肺泡内压−胸膜腔内压；两者须用同一参考压和单位。平静呼吸末无气流时胸膜负压反映肺回缩。", 1, 1912, 1915, [139, 140], ["respiration.ventilation.pleura"], some "respiration.ventilation.transpulmonary"⟩,
  ⟨"respiration.ventilation.negative_pressure", "胸膜负压形成及意义", "肺向内回缩与胸廓外向弹性牵引形成负压；有助肺保持扩张及静脉、淋巴回流。胸膜密闭性破坏可影响此状态。", 1, 1912, 1912, [138, 139], ["respiration.ventilation.pleura"], none⟩,
  ⟨"respiration.mechanics.resistance_types", "弹性与非弹性阻力", "弹性阻力在无气流时仍存在，非弹性阻力主要在运动和气流中产生，含惯性、黏滞及气道阻力。", 1, 1914, 1915, [139, 140, 143], ["respiration.ventilation.definition"], none⟩,
  ⟨"respiration.mechanics.compliance", "顺应性与肺顺应性", "顺应性为容积变化与相应跨壁压变化之比；肺顺应性用跨肺压改变计算，顺应性低意味着同一扩张量需要更大的压力变化。", 1, 1914, 1917, [139, 140], ["respiration.ventilation.transpulmonary"], some "respiration.mechanics.compliance"⟩,
  ⟨"respiration.mechanics.static_dynamic", "静态和动态肺顺应性", "无气流条件下的容积–跨肺压关系给出静态顺应性，动态测量还受通气过程影响；顺应性随肺容量变化，不是普适固定常数。", 1, 1917, 1923, [140], ["respiration.mechanics.compliance"], none⟩,
  ⟨"respiration.mechanics.specific_compliance", "肺的比顺应性", "教材以平静呼吸顺应性除以功能余气量，减少不同肺大小对比较的影响；不是除以肺总量。", 1, 1924, 1924, [140], ["respiration.mechanics.compliance"], some "respiration.mechanics.specific_compliance"⟩,
  ⟨"respiration.mechanics.elastic_sources", "肺回缩力来源", "肺自身弹性纤维及胶原和肺泡气液界面张力共同产生回缩力；扩张使弹性成分受牵拉。", 1, 1926, 1928, [140, 141], ["respiration.mechanics.compliance"], none⟩,
  ⟨"respiration.mechanics.hysteresis", "肺压力–容积滞后", "充气和放气的压力–容积路径不同，表面张力是滞后主要因素；液体充盈消除气液界面会显著减小滞后。", 1, 1928, 1939, [140, 141], ["respiration.mechanics.elastic_sources"], none⟩,
  ⟨"respiration.mechanics.laplace", "肺泡Laplace定律", "在单一球形气液界面模型中，回缩压差P=2T/r；相同表面张力时较小半径需要较大维持压。真实肺泡并非孤立球泡。", 1, 1931, 1945, [141], ["respiration.mechanics.elastic_sources"], some "respiration.mechanics.laplace"⟩,
  ⟨"respiration.mechanics.surfactant", "肺表面活性物质", "肺泡Ⅱ型上皮细胞合成分泌富磷脂的表面活性物质，降低液体表面张力，减少肺回缩与吸气阻力。", 1, 1946, 1947, [141, 142], ["respiration.mechanics.laplace"], none⟩,
  ⟨"respiration.mechanics.surfactant_stability", "表面活性物质的稳定作用", "表面活性物质在缩小肺泡的气液界面更集中，张力降低较明显，有助不同大小肺泡稳定，亦减少向肺泡的液体滤出。", 1, 1947, 1947, [142], ["respiration.mechanics.surfactant"], none⟩,
  ⟨"respiration.mechanics.elastic_changes", "顺应性变化的生理影响", "肺纤维化或表面活性物质不足常降低顺应性；肺气肿可增加顺应性但削弱弹性回缩，使呼气不利。", 1, 1948, 1948, [142], ["respiration.mechanics.compliance"], none⟩,
  ⟨"respiration.mechanics.chest_wall", "胸廓弹性与跨胸壁压", "胸廓弹性力随容量与自然位置的相对关系改变，可向内或向外；跨胸壁压为胸膜腔内压减胸廓外压。", 1, 1949, 1949, [142], ["respiration.mechanics.compliance"], none⟩,
  ⟨"respiration.mechanics.combined_compliance", "肺与胸廓总顺应性", "肺与胸廓串联弹性阻力相加，1/Ctotal=1/CL+1/Cchest；两者均200 mL/cmH₂O时总顺应性100。", 1, 1950, 1951, [142], ["respiration.mechanics.chest_wall", "respiration.mechanics.compliance"], some "respiration.mechanics.combined_compliance"⟩,
  ⟨"respiration.mechanics.airway_resistance", "气道阻力的计算", "气道阻力是为维持给定流量所需压力差的比值；压差cmH₂O、流量L/s时单位为cmH₂O·s/L。", 1, 1952, 1952, [142, 143], ["respiration.mechanics.resistance_types"], some "respiration.mechanics.airway_resistance"⟩,
  ⟨"respiration.mechanics.airway_factors", "气道阻力决定因素", "气流速度、层流或湍流以及气道口径影响阻力；支气管平滑肌及肺容量等影响口径。单根小气道细，但许多并联使总阻力不等于单管阻力。", 1, 1952, 1952, [143, 146], ["respiration.mechanics.airway_resistance"], none⟩,
  ⟨"respiration.mechanics.airway_control", "气道平滑肌与自主调节", "气道平滑肌的舒缩受到神经体液及局部刺激影响，典型迷走胆碱能信号促收缩，β2受体信号促进舒张。", 1, 1952, 1954, [143], ["respiration.mechanics.airway_factors"], none⟩,
  ⟨"respiration.mechanics.ventilatory_disorders", "肺通气受限的机制", "呼吸肌动力降低、肺胸廓弹性异常或气道阻力上升均可妨碍通气，限制性和阻塞性机制需区分，不能只凭一项教学数值诊断。", 1, 1954, 1954, [143], ["respiration.mechanics.resistance_types"], none⟩,
  ⟨"respiration.volume.basic", "四种互不重叠肺容积", "潮气量、补吸气量、补呼气量和余气量构成四个基本容量段，总和为肺总量。", 1, 1956, 1961, [143, 144], ["respiration.ventilation.definition"], none⟩,
  ⟨"respiration.volume.tv", "潮气量", "单次吸气或呼气所移动的容积，教材平静成人约400–600 mL；并非所有状态固定量。", 1, 1958, 1958, [144], ["respiration.volume.basic"], none⟩,
  ⟨"respiration.volume.reserves", "补吸气量与补呼气量", "平静吸气末继续尽力吸气所增加的量为IRV，平静呼气末继续尽力呼气可排出的量为ERV。", 1, 1959, 1960, [144], ["respiration.volume.basic"], none⟩,
  ⟨"respiration.volume.rv", "余气量", "最大呼气末仍留在肺内而不能再呼出的气体量；有助避免肺完全排空。", 1, 1961, 1961, [144], ["respiration.volume.basic"], none⟩,
  ⟨"respiration.volume.capacities", "肺容量组合", "IC=TV+IRV；FRC=ERV+RV；VC=TV+IRV+ERV；TLC=VC+RV=IC+FRC。各基本容积需来自同一测量背景。", 1, 1962, 1971, [144, 145], ["respiration.volume.basic"], some "respiration.volume.capacities"⟩,
  ⟨"respiration.volume.frc_function", "功能余气量的意义", "平静呼气末留下的气体缓冲呼吸周期中肺泡气氧与二氧化碳分压波动。", 1, 1964, 1964, [144], ["respiration.volume.capacities"], none⟩,
  ⟨"respiration.volume.spirometry", "肺容量测量边界", "肺量计记录进出肺气体，含余气量的容量不能仅通过普通肺量计直接完整测得。", 1, 1956, 1971, [143, 144, 145], ["respiration.volume.capacities"], none⟩,
  ⟨"respiration.volume.fev_ratio", "用力呼气量及FEV1/FVC", "FVC为尽力吸气后尽快呼出的总容积，FEV1为第一秒呼出容积；比值为百分数。模型只计算比值，不据固定阈值诊断。", 1, 1965, 1971, [144, 145], ["respiration.volume.capacities"], some "respiration.volume.fev_ratio"⟩,
  ⟨"respiration.volume.patterns", "阻塞性与限制性通气的教学区别", "典型阻塞时FEV1降低相对更明显，比值倾向降低；限制性可使FEV1与FVC同时降低而比值相对保留。实际诊断需完整检查。", 1, 1966, 1971, [144, 145], ["respiration.volume.fev_ratio"], none⟩,
  ⟨"respiration.ventilation.minute_alveolar", "每分通气与肺泡通气计算", "每分通气=TV×频率；传统呼吸模型有效肺泡通气=(TV−生理无效腔)×频率。两者差为无效腔通气。", 1, 1973, 1982, [145, 146], ["respiration.volume.tv", "respiration.volume.capacities"], some "respiration.ventilation.minute_alveolar"⟩,
  ⟨"respiration.ventilation.dead_space", "解剖、肺泡及生理无效腔", "传导气道无直接交换为解剖无效腔；有通气而无有效灌注的肺泡形成肺泡无效腔；二者合成生理无效腔。", 1, 1973, 1976, [145, 146], ["respiration.ventilation.minute_alveolar"], none⟩,
  ⟨"respiration.ventilation.reserve", "通气储量百分比", "通气储量百分比=(最大每分通气−静息每分通气)/最大每分通气×100%，是教学储备量指标而非个体诊断。", 1, 1973, 1973, [145], ["respiration.ventilation.minute_alveolar"], some "respiration.ventilation.reserve"⟩,
  ⟨"respiration.ventilation.pattern_comparison", "等每分通气量的呼吸深浅差异", "固定生理无效腔时，相同每分通气可有不同肺泡通气：深而慢的教学示例比浅而快具有较小无效腔通气份额，但呼吸功也可能增加。", 1, 1976, 1982, [146], ["respiration.ventilation.minute_alveolar"], none⟩,
  ⟨"respiration.ventilation.hfv_boundary", "高频通气的模型边界", "特殊高频通气的气体传递并非普通逐次潮气呼吸，不能将常规(VT−VD)×f任意外推到其状态。", 1, 1983, 1984, [146], ["respiration.ventilation.minute_alveolar"], none⟩,
  ⟨"respiration.ventilation.flow_volume", "最大呼气流速–容积曲线", "呼气早期用力使流速上升，后段受肺容量、等压点和气道动态挤压等限制；曲线变化不能单凭简化量诊断。", 1, 1986, 1986, [146], ["respiration.mechanics.airway_factors", "respiration.volume.fev_ratio"], none⟩,
  ⟨"respiration.ventilation.airway_reactivity", "气道反应性测定概念", "气道对刺激的反应程度可通过肺功能变化评价；教材描述激发试验原理，本项目不提供刺激物用法或试验程序。", 1, 1988, 1992, [146, 147], ["respiration.mechanics.airway_control"], none⟩,
  ⟨"respiration.ventilation.work", "呼吸功", "呼吸肌为克服弹性及非弹性阻力而做功；呼吸深浅和频率改变两类功的分配。", 1, 1994, 1994, [147], ["respiration.mechanics.resistance_types"], none⟩,
  ⟨"respiration.exchange.overview", "肺换气与组织换气", "肺泡与毛细血管之间交换为肺换气，体循环血液与组织细胞间交换为组织换气；均依赖分压梯度。", 2, 1996, 1999, [147], ["respiration.overview.process"], none⟩,
  ⟨"respiration.exchange.partial_pressure", "气体分压", "混合气体中某组分分压为总压乘体积分数（同温等条件）；760 mmHg×21%约159.6 mmHg，不等同湿润肺泡氧分压。", 2, 1999, 2004, [147, 148], ["respiration.exchange.overview"], some "respiration.exchange.partial_pressure"⟩,
  ⟨"respiration.exchange.diffusion_direction", "气体被动扩散方向", "同一种气体在可渗透界面两侧产生净扩散时，从分压高向分压低移动；分压相等无净扩散。", 2, 1999, 2000, [147, 148], ["respiration.exchange.partial_pressure"], some "respiration.exchange.diffusion_direction"⟩,
  ⟨"respiration.exchange.diffusion_ratio", "菲克气体弥散关系", "教材D∝ΔP·T·A·S/(d·√MW)。同一气体、温度、溶解度和比例常数不变时，可精确比较压差、面积、距离变化引起的相对扩散速率。", 2, 1999, 2002, [147, 148], ["respiration.exchange.diffusion_direction"], some "respiration.exchange.diffusion_ratio"⟩,
  ⟨"respiration.exchange.coefficient", "溶解度与扩散系数", "扩散系数与溶解度成正比、与分子量平方根成反比。CO₂溶解度远高于O₂，因此扩散能力较高。", 2, 2000, 2000, [148], ["respiration.exchange.diffusion_ratio"], none⟩,
  ⟨"respiration.exchange.gas_composition", "吸入气、呼出气及肺泡气", "肺泡气经过水汽湿化及持续气体交换，组成与环境空气不同；呼出气还混有传导气道气体。", 2, 2004, 2004, [148], ["respiration.exchange.partial_pressure"], none⟩,
  ⟨"respiration.exchange.reference_gradients", "血液与组织的分压梯度", "典型教学静息肺泡PO₂约102、混合静脉约40 mmHg；CO₂从混合静脉血向肺泡扩散。具体值随通气、灌注及代谢变化。", 2, 2005, 2012, [148], ["respiration.exchange.diffusion_direction"], none⟩,
  ⟨"respiration.exchange.membrane", "呼吸膜结构", "气体经过肺泡液层、肺泡上皮与基底膜、间质、毛细血管基底膜及内皮等屏障，在血液中继续扩散至红细胞。", 2, 2015, 2018, [148, 149], ["respiration.exchange.overview"], none⟩,
  ⟨"respiration.exchange.thickness_area", "呼吸膜厚度与面积", "扩散距离增加或有效交换面积减少会降低扩散速率；运动时毛细血管开放及扩张可使有效交换面积增加。", 2, 2014, 2022, [148, 149], ["respiration.exchange.diffusion_ratio", "respiration.exchange.membrane"], none⟩,
  ⟨"respiration.exchange.vq", "肺泡通气/血流比", "V/Q为同时间、同区域有效肺泡通气与肺血流之比。教材静息全肺参考4.2/5=0.84；相对高低不能直接诊断，零灌注/零通气用极限状态标识。", 2, 2024, 2034, [149], ["respiration.ventilation.minute_alveolar", "respiration.exchange.overview"], some "respiration.exchange.vq"⟩,
  ⟨"respiration.exchange.vq_mismatch", "通气灌注失配与低氧", "局部通气不足对应低V/Q样改变，灌注不足对应高V/Q样改变。失配使气体交换效率下降，氧合常受明显影响。", 2, 2026, 2034, [149], ["respiration.exchange.vq"], none⟩,
  ⟨"respiration.exchange.vq_regional", "肺尖与肺底V/Q差异", "直立状态肺通气和灌注自肺底向肺尖减小，但血流减小更明显，使肺尖V/Q较高、肺底较低。", 2, 2040, 2042, [150], ["respiration.exchange.vq"], none⟩,
  ⟨"respiration.exchange.vq_local_regulation", "局部通气灌注调节", "局部低肺泡氧可使肺小血管收缩；肺泡CO₂变化亦可影响气道张力，使局部通气及灌注倾向重新匹配。", 2, 2046, 2048, [150], ["respiration.exchange.vq_mismatch"], none⟩,
  ⟨"respiration.exchange.diffusing_capacity", "肺扩散容量", "每分钟跨呼吸膜气体转移量除以肺泡与肺毛细血管平均分压差的绝对值；需正分压差幅度和一致单位。", 2, 2052, 2052, [150], ["respiration.exchange.diffusion_ratio"], some "respiration.exchange.diffusing_capacity"⟩,
  ⟨"respiration.exchange.tissue", "组织换气", "组织耗氧并产生CO₂使血液与组织间存在分压差，一般O₂由血流向组织，CO₂由组织流向血液，程度受代谢和血流影响。", 2, 2054, 2055, [150, 151], ["respiration.exchange.diffusion_direction"], none⟩,
  ⟨"respiration.transport.forms", "气体的物理溶解与化学结合", "血液运送O₂、CO₂既有物理溶解又有蛋白结合或化学转化；溶解气体产生分压，结合态可增加总运载量。", 3, 2058, 2068, [151], ["respiration.exchange.overview"], none⟩,
  ⟨"respiration.transport.hb_structure", "血红蛋白及氧合", "Hb四聚体含血红素，每个Fe²⁺可结合一个O₂，结合使构象由T向R转变；氧合不使Fe²⁺氧化为Fe³⁺。", 3, 2068, 2079, [151, 152], ["respiration.transport.forms"], none⟩,
  ⟨"respiration.transport.oxygen_reversible", "氧合与去氧的可逆过程", "Hb在高氧分压条件下结合O₂，在较低分压条件下释放；反应无需酶，具有快速可逆性。", 3, 2070, 2078, [151, 152], ["respiration.transport.hb_structure"], none⟩,
  ⟨"respiration.transport.hb_oxygen", "血红蛋白氧容量与结合氧含量", "普通Hb教学容量以每克1.34 mL O₂估算；已知饱和度时结合氧含量=容量×饱和度分数。不计物理溶解氧或异常Hb。", 3, 2079, 2083, [152], ["respiration.transport.hb_structure"], some "respiration.transport.hb_oxygen"⟩,
  ⟨"respiration.transport.oxygen_saturation", "血红蛋白氧饱和度", "Hb结合氧含量占Hb最大结合容量的百分数，饱和度、分压及含量是不同物理量。", 3, 2080, 2083, [152], ["respiration.transport.hb_oxygen"], some "respiration.transport.oxygen_saturation"⟩,
  ⟨"respiration.transport.cooperativity", "Hb协同结合与S形曲线", "一个亚基结合氧时变构增加其他位点亲和力，解离亦促进其他位点释放，从而形成S形氧解离关系。", 3, 2084, 2086, [152], ["respiration.transport.hb_structure"], none⟩,
  ⟨"respiration.transport.oxy_curve_upper", "氧解离曲线上段", "高PO₂段饱和度已接近高位，分压变化引起饱和度相对较小变化，有利于肺摄氧维持。", 3, 2086, 2093, [152, 153], ["respiration.transport.cooperativity"], none⟩,
  ⟨"respiration.transport.oxy_curve_lower", "氧解离曲线中下段", "较低PO₂段较陡，较小分压降低可促进明显释氧，组织代谢增强时可动用结合氧储备。", 3, 2093, 2093, [153], ["respiration.transport.cooperativity"], none⟩,
  ⟨"respiration.transport.p50", "P50与亲和力", "P50为Hb饱和度达50%所需氧分压。P50升高表示亲和力降低、曲线右移；P50降低方向相反。", 3, 2095, 2095, [153], ["respiration.transport.oxygen_saturation"], none⟩,
  ⟨"respiration.transport.curve_shift", "氧解离曲线的单因素方向", "其余因素固定时pH降低、PCO₂升高、温度升高或2,3-DPG升高使普通Hb氧解离曲线右移、P50升高、亲和力降低；反向变化相反。", 3, 2095, 2108, [153, 154], ["respiration.transport.p50"], some "respiration.transport.curve_shift"⟩,
  ⟨"respiration.transport.bohr", "波尔效应", "CO₂与酸碱变化通过Hb构象改变调节氧亲和力：局部CO₂及H⁺增加有利于释氧，肺部相反。", 3, 2095, 2103, [153], ["respiration.transport.curve_shift"], none⟩,
  ⟨"respiration.transport.temperature", "温度改变Hb亲和力", "升温降低亲和力、促氧释放，降温相反；不能假定温度变化的净全身效应仅由曲线决定。", 3, 2105, 2105, [153, 154], ["respiration.transport.curve_shift"], none⟩,
  ⟨"respiration.transport.dpg", "2,3-DPG作用", "2,3-DPG来自红细胞糖酵解，促进去氧Hb构象稳定，降低氧亲和力。其变化随细胞代谢及环境而异。", 3, 2106, 2109, [154], ["respiration.transport.curve_shift"], none⟩,
  ⟨"respiration.transport.co", "一氧化碳对Hb运氧", "CO高亲和力占据血红素位点，降低可用运氧容量，并使剩余位点氧亲和力增加。动脉溶解氧分压可与运氧量不一致，不能以PO₂单独判断。", 3, 2110, 2116, [154], ["respiration.transport.hb_oxygen", "respiration.transport.p50"], none⟩,
  ⟨"respiration.transport.hb_variants", "异常Hb与胎儿Hb", "高铁Hb不能正常结合氧；胎儿Hb对2,3-DPG亲和力较低，氧亲和力较高。普通Hb模型排除这些状态。", 3, 2117, 2119, [154], ["respiration.transport.hb_structure", "respiration.transport.p50"], none⟩,
  ⟨"respiration.transport.co2_forms", "CO₂运输形式", "CO₂以溶解、碳酸氢盐和氨基甲酰Hb形式运输，碳酸氢盐数量占主导。", 3, 2121, 2124, [154], ["respiration.transport.forms"], none⟩,
  ⟨"respiration.transport.carbonic_anhydrase", "碳酸酐酶与碳酸氢盐运输", "红细胞内CA加速CO₂+H₂O⇌H₂CO₃⇌H⁺+HCO₃⁻的可逆平衡，去氧Hb缓冲H⁺；肺部逆向有利CO₂排出。", 3, 2127, 2129, [154, 155], ["respiration.transport.co2_forms"], none⟩,
  ⟨"respiration.transport.chloride_shift", "组织和肺的氯转移", "组织侧红细胞生成HCO₃⁻外移、Cl⁻进入维持电中性；肺侧方向相反，有利CO₂释放。", 3, 2148, 2164, [155], ["respiration.transport.carbonic_anhydrase"], some "respiration.transport.chloride_shift"⟩,
  ⟨"respiration.transport.carbamino", "氨基甲酰Hb运输", "CO₂与Hb氨基结合而非血红素铁位点，反应可逆。去氧Hb较易结合CO₂及缓冲H⁺。", 3, 2164, 2166, [155], ["respiration.transport.co2_forms"], none⟩,
  ⟨"respiration.transport.co2_curve", "CO₂解离曲线", "血CO₂含量随PCO₂变化，在生理分压区间接近线性；氧合状态影响同一PCO₂下可携带的CO₂量。", 3, 2170, 2177, [156], ["respiration.transport.co2_forms"], none⟩,
  ⟨"respiration.transport.haldane", "霍尔丹效应", "组织释放氧形成去氧Hb时促进CO₂携带；肺部Hb结合氧时促进CO₂释放。其描述氧合对CO₂运输的影响，应与Bohr作用方向区分。", 3, 2175, 2177, [156], ["respiration.transport.carbamino", "respiration.transport.bohr"], some "respiration.transport.haldane"⟩,
  ⟨"respiration.regulation.overview", "呼吸的神经与体液调节", "脑干网络生成节律，来自脊髓、高位中枢及感受器的输入调整频率、深度与模式。", 4, 2179, 2182, [156], ["respiration.overview.process"], none⟩,
  ⟨"respiration.regulation.spinal_motor", "脊髓呼吸运动神经元", "颈3–5节段运动神经元支配膈肌，胸段运动神经元支配肋间及腹肌等，接受高位呼吸中枢控制。", 4, 2183, 2188, [156, 157], ["respiration.regulation.overview"], none⟩,
  ⟨"respiration.regulation.brainstem", "低位脑干呼吸网络", "延髓背侧和腹侧呼吸神经元网络以及脑桥相关核团共同形成和组织呼吸时序，前包钦格复合体参与节律生成。", 4, 2184, 2188, [157], ["respiration.regulation.overview"], none⟩,
  ⟨"respiration.regulation.higher", "高位脑与随意呼吸", "大脑皮质参与随意控制呼吸及语言、吞咽等活动，脑干承担自主节律；两套下行控制通路可分离。", 4, 2189, 2190, [158], ["respiration.regulation.brainstem"], none⟩,
  ⟨"respiration.regulation.rhythm_theories", "节律形成的学说", "起搏细胞和神经元网络学说解释节律产生，依据不同实验模型，机制尚未完全阐明。", 4, 2192, 2193, [158], ["respiration.regulation.brainstem"], none⟩,
  ⟨"respiration.regulation.chemical_reflex", "化学感受性呼吸反射", "血液或中枢局部化学变化经外周和中枢化学感受机制调整呼吸，调节气体分压和酸碱环境。", 4, 2195, 2201, [158], ["respiration.regulation.overview"], none⟩,
  ⟨"respiration.regulation.peripheral", "外周化学感受器", "颈动脉体和主动脉体感受动脉PO₂下降、PCO₂或H⁺升高，Ⅰ型细胞兴奋释放递质；对氧总含量下降本身不敏感。", 4, 2202, 2214, [158, 159], ["respiration.regulation.chemical_reflex"], none⟩,
  ⟨"respiration.regulation.central", "中枢化学感受器", "延髓腹外侧等化学敏感区主要感受局部脑脊液或细胞外液H⁺；CO₂较易通过血脑屏障而间接促进H⁺增加，血液H⁺直接进入受限。", 4, 2216, 2231, [159, 160], ["respiration.regulation.chemical_reflex"], none⟩,
  ⟨"respiration.regulation.chemoreceptor", "中枢和外周化学刺激的对应", "外周直接参与低动脉PO₂、高动脉H⁺及高PCO₂反应；中枢主要感受局部H⁺，血CO₂间接刺激，不直接感受低PO₂。", 4, 2210, 2231, [159, 160], ["respiration.regulation.central", "respiration.regulation.peripheral"], some "respiration.regulation.chemoreceptor"⟩,
  ⟨"respiration.regulation.co2_adaptation", "持续CO₂升高后的调节", "长期CO₂变化可伴肾及脑脊液缓冲调节，使中枢H⁺刺激及通气反应发生适应；与急性反应区分。", 4, 2225, 2227, [160], ["respiration.regulation.central"], none⟩,
  ⟨"respiration.regulation.co2_drive", "CO₂对呼吸的生理作用", "一定范围内CO₂是重要呼吸驱动因素，中枢途径占主要作用，外周途径可提供较快反应；极端状态不作线性外推。", 4, 2233, 2234, [160, 161], ["respiration.regulation.chemoreceptor"], none⟩,
  ⟨"respiration.regulation.h_drive", "H⁺与呼吸调节", "动脉H⁺增加在通常条件下增强呼吸运动，外周化学感受器贡献明显；局部脑脊液H⁺直接刺激中枢感受机制。", 4, 2240, 2248, [161], ["respiration.regulation.chemoreceptor"], none⟩,
  ⟨"respiration.regulation.o2_drive", "低氧对呼吸的调节", "动脉PO₂下降时外周化学感受机制促进呼吸，重度低氧也可能损害中枢功能；不把该关系作为吸氧或呼吸支持操作依据。", 4, 2248, 2248, [161], ["respiration.regulation.chemoreceptor"], none⟩,
  ⟨"respiration.regulation.interaction", "O₂、CO₂和H⁺的相互作用", "各化学刺激相互影响，通气增强又改变CO₂与H⁺，所以任一单因素曲线不等于完整生理状态反应。", 4, 2250, 2258, [161], ["respiration.regulation.co2_drive", "respiration.regulation.h_drive", "respiration.regulation.o2_drive"], none⟩,
  ⟨"respiration.regulation.stretch_reflex", "肺牵张反射", "肺扩张反射抑制吸气并促进相位转换，肺萎陷反射倾向增强吸气。成人平静呼吸时前者作用有限，效应随种属和容量变化。", 4, 2260, 2268, [161, 162], ["respiration.regulation.overview"], some "respiration.regulation.stretch_reflex"⟩,
  ⟨"respiration.regulation.protective_reflex", "咳嗽与喷嚏反射", "喉、气管和支气管黏膜相关咳嗽反射经迷走传入，鼻黏膜相关喷嚏反射经三叉神经传入，帮助清除刺激物。", 4, 2270, 2272, [162], ["respiration.regulation.overview"], some "respiration.regulation.protective_reflex"⟩,
  ⟨"respiration.regulation.proprioception", "呼吸肌本体感受反射", "呼吸肌负荷与牵张变化经本体感受器调节呼吸肌收缩，有助适应机械负荷。", 4, 2274, 2274, [162], ["respiration.regulation.overview"], none⟩,
  ⟨"respiration.regulation.exercise", "运动中的呼吸调节", "运动时呼吸加深加快，神经前馈及代谢/化学反馈共同协调通气需求，不由单一分压变化完全解释。", 4, 2276, 2283, [162, 163], ["respiration.regulation.interaction"], none⟩,
  ⟨"respiration.regulation.altitude", "高海拔呼吸适应", "海拔升高使大气压和吸入氧分压下降，外周化学感受器参与通气反应，持续暴露时发生酸碱和其他生理适应。", 4, 2284, 2284, [163], ["respiration.regulation.o2_drive"], none⟩,
  ⟨"respiration.regulation.diving_concept", "水下压力与呼吸生理", "深度改变环境压力及气体分压，影响气体溶解及交换。只保留物理和生理概念，不涉及实际潜水作业或减压程序。", 4, 2286, 2286, [163], ["respiration.exchange.partial_pressure"], none⟩,
  ⟨"respiration.regulation.blood_gases", "呼吸功能的血气指标", "动脉PaO₂反映物理溶解氧张力，PaCO₂反映CO₂张力，pH及碳酸氢盐与呼吸代谢调节有关；须综合临床情境，不作诊断。", 4, 2288, 2293, [163, 164], ["respiration.transport.oxygen_saturation", "respiration.regulation.chemical_reflex"], none⟩
]

def ids : List String := concepts.map (·.id)

set_option maxRecDepth 30000 in
theorem uniqueConceptIds : ids.Nodup := by decide

set_option maxRecDepth 30000 in
theorem everySectionCovered :
    ([1,2,3,4] : List Nat).all
      (fun sectionNumber => concepts.any (fun c => c.sectionNumber == sectionNumber)) = true := by
  decide

set_option maxRecDepth 30000 in
theorem eachSourceInChapter :
    concepts.all (fun c =>
      decide (1 ≤ c.sectionNumber ∧ c.sectionNumber ≤ 4 ∧ 1881 ≤ c.txtStart ∧
              c.txtStart ≤ c.txtEnd ∧ c.txtEnd ≤ 2306) &&
      !c.printedPages.isEmpty &&
      c.printedPages.all (fun p => decide (135 ≤ p ∧ p ≤ 164))) = true := by
  decide

set_option maxRecDepth 30000 in
theorem prerequisiteIdsKnown :
    concepts.all (fun c => c.prerequisites.all (fun p => ids.contains p)) = true := by
  decide

theorem catalogConceptCount : concepts.length = 100 := by decide
theorem executableConceptCount :
    (concepts.filter (fun c => c.executableRule.isSome)).length = 25 := by decide

end RespirationCatalog
