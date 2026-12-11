# 第四章《血液循环》形式化与验证报告

## 来源与核对

- 第十版《生理学》TXT 第1167–1880行，共714行；PDF物理页102–157、印刷页79–134，共56页。
- 全章文字层提取与定位，原版56页渲染，重点图表和公式核对。478行有候选页锚点，96行触发符号分离候选；自动提示不是确认错误总数或OCR准确率。
- 136条自主表述知识条目，49条关键证据完成原页视觉核对，87条文字层/章节位置对齐；后者尚待逐项人工审校。全部27条可执行规则关键依据均作原页视觉核对。
- 20组纠错/提取问题记录，含5个缺失编号公式、1个已存在公式的图像确认、时相表行列重建、上标、电荷和图注串行等。

| 编号 | 从PDF原页确认 | 状态 |
|---|---|---|
| 4-1 | Q=πΔP r⁴/(8ηL) | 缺失恢复 |
| 4-2 | Q=K(r⁴/L)(P₁−P₂) | 缺失恢复 |
| 4-3 | Re=ρvD/η | 缺失恢复 |
| 4-4 | Q=ΔP/R | 缺失恢复 |
| 4-5 | R=8ηL/(πr⁴) | 缺失恢复 |
| 4-6 | EFP=(Pc+πi)−(Pi+πc) | 原TXT已有，图像核对 |

公式4-1、4-2、4-5的可执行部分限定固定压差、黏度和长度的半径四次方比值，不声称实现完整流体仿真。其他核对包括表4-1的七时相与瓣膜状态、心指数m²、动作电位电荷、图4-9至4-12、心电图波群与间期、压力反射、RAS和器官循环。书末重复题干与血压分类不转为临床决策规则。原始资料哈希恢复核验一致，原版PDF与TXT不包含在分发包。

## 覆盖

| 节 | 知识 | 规则 |
|---|---:|---:|
| 心脏的泵血功能 | 26 | 9 |
| 心脏的电生理学及生理特性 | 32 | 5 |
| 血管生理 | 36 | 7 |
| 心血管活动的调节 | 27 | 3 |
| 器官循环 | 15 | 3 |
| 合计 | 136 | 27 |

## 可执行模型

| 规则（省略 circulation.） | 功能 |
|---|---|
| pump.cycle_duration | 规则心率到心动周期长 |
| pump.phase | 正常七时相的瓣膜、血流、容积 |
| pump.stroke_metrics | 搏出量、射血分数 |
| pump.cardiac_output | 心输出量 |
| pump.cardiac_index | 心指数、体表面积单位 |
| pump.reserve | 最大与静息输出差 |
| pump.load_effect | 前后负荷与收缩能力的单因素倾向 |
| pump.work | 压力-容积功近似与分功 |
| pump.heart_sound | 四种心音事件 |
| electric.phase_current | 三类心肌动作电位时相 |
| electric.phase4_ramp | 线性4期到阈电位时间 |
| electric.conduction_path | 正常心脏传导顺序 |
| electric.refractory | 不应期与兴奋性 |
| electric.ecg | 波形与间期含义 |
| vascular.function | 八类功能血管 |
| flow.velocity | 容积流量/面积 |
| flow.resistance | 线性压力-阻力模型 |
| flow.radius_ratio | 半径四次方精确流量比 |
| flow.reynolds | 雷诺数无量纲比值 |
| pressure.metrics | 脉压与MAP近似 |
| microcirculation.filtration | 经典有效滤过压 |
| regulation.baroreflex | 压力感受性反射方向 |
| regulation.receptor | 六类受体的直接效应 |
| regulation.ras_step | 经典肾素与ACE转换 |
| organ.local_hypoxia | 局部低氧体/肺循环区别 |
| organ.cerebral_perfusion | MAP−ICP教学计算 |
| organ.coronary_phase | 左右冠脉灌注时相 |

## 验证结果

- Rust 1.100.1，Lean 4.36.0。恢复后重新构建，两个编译器均成功。
- 87个 Circulation 模型定理以及6个 CirculationCatalog 目录定理；93条 `#print axioms` 未发现 `sorryAx`。目录由同一份JSON生成并核查一致。
- 第四章1429组 Rust→Lean 规则执行测试全部通过，前面三章2577组回归测试全部通过。另有来源、查询、空值、枚举和非法字段校验。
- 前四章累计322条、70个可执行教学模型、268个模型/目录定理、4006组规则测试。
- 完整第四章JSON为119158字节，`outline 4` 为20717字节（减少约82.6%响应字节），实际模型 token 节省受调用方式影响。

## 教学模型边界

模型证明检查假设内的算术、逻辑与有限映射，不证明经验医学事实。各规则要求正确的单位、已知输入以及明确适用前提，缺失输入不猜测。经典有效滤过压不模拟现代糖萼、局部渗透压力、时间过程及淋巴系统。血压、EF、CPP及心电图的数值或对应关系不用于临床诊断、用药、急救或治疗决策。视觉核对针对关键证据，不等同逐字恢复所有教材图表与病例。

```bash
cd proofs && lake build
cd ../engine && cargo build --locked
cd ..
python tools/generate_circulation_catalog.py --check
python tools/check_chapter4.py
```
