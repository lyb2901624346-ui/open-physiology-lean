# 第五章《呼吸》形式化与验证报告

## 资料范围与审校

- 第十版《生理学》，TXT第1881–2306行（426行），PDF物理页158–187、印刷页135–164（30页）。
- 全章提取PDF文字层，渲染30页，建立426行与原本的章节对齐记录。265行有候选页锚点，55行触发符号分离提示；自动提示不是确认错误总数，也不是OCR准确率。
- 100条原创知识摘要覆盖4节，50条关键证据视觉核对，50条文字层/章节位置对齐（后者仍待逐项人工审校）。25个可执行模型的关键公式或段落均经图像核对。
- 27组纠错或差异记录。包括13个缺失公式、3个已存在的公式校核、4个表格的列关系、V̇A/Q̇点号、化学离子上下标、图注混入、重复字符以及教材氧运输示例内部数值差异。

| 编号 | 原PDF确认的表达式 | 状态 |
|---|---|---|
| 5-1–5-3 | Ppleural=Palveolar−Precoil；开放气道无气流时Palveolar=Patm，若Patm作为零则Ppleural=−Precoil | TXT存在，核查 |
| 5-4 | C=ΔV/ΔP | 缺失恢复 |
| 5-5 | CL=ΔVlung/ΔPtranspulmonary | 缺失恢复 |
| 5-6 | 比顺应性=CL/FRC | 缺失恢复 |
| 5-7 | P=2T/r | 缺失恢复 |
| 5-8 | Cchw=ΔVthorax/ΔPtrans-chest | 缺失恢复 |
| 5-9 | 1/Ctotal=1/CL+1/Cchw | 缺失恢复 |
| 5-10 | Raw=ΔP/Q | 缺失恢复 |
| 5-11 | 通气储量%=(MVV−静息VE)/MVV×100% | 缺失恢复 |
| 5-12 | D∝ΔP·T·A·S/(d√MW) | 缺失恢复 |
| 5-13 | DL=V/abs(PAmean−PCmean) | 缺失恢复 |
| 5-14 | Hb+O₂⇌HbO₂ | 缺失恢复 |
| 5-15 | CO₂+H₂O⇌H₂CO₃⇌H⁺+HCO₃⁻ | 缺失恢复 |
| 5-16 | 氨基甲酰Hb与氧合/去氧的可逆示意关系 | 缺失恢复 |

式5-12实现相同气体、温度与溶解条件下的精确相对扩散率，不声称实现完整分子动力学；5-14–16用于机理条目及离子转移、氧合条件的有限映射，不作为化学动力学仿真。

### 重要的原版数值差异

印刷p152–153给出Hb氧容量20.1 mL/dL、结合氧含量19.4及14.4 mL/dL，同时给出约97.5%及75%饱和度。以同一20.1 mL/dL容量代入定义时分别为19.5975及15.075 mL/dL，不能完全复现上述段落的近似数值。表5-3另有不同血样示例条件。保留原版定位，记录这一差异，不擅自宣称教材错误或改写原始文件。Lean计算明确输入下的名义1.34mL/g及容量/饱和度关系，不把上述数值不一致变为硬编码。

## 章节覆盖

| 节 | 知识条目 | Lean规则 |
|---|---:|---:|
| 肺通气 | 43 | 12 |
| 肺换气和组织换气 | 15 | 5 |
| 气体在血液中的运输 | 21 | 5 |
| 呼吸运动的调节 | 21 | 3 |
| 合计 | 100 | 25 |

## 可执行教学模型

| Rule ID（省略 respiration.） | 功能 |
|---|---|
| ventilation.pressure_flow | 开放气道压差与流动方向 |
| ventilation.muscle_phase | 平静/用力吸呼气的机制 |
| ventilation.transpulmonary | 跨肺压 |
| mechanics.compliance | 容积-跨壁压变化比 |
| mechanics.specific_compliance | 以FRC归一的比顺应性 |
| mechanics.combined_compliance | 肺胸廓串联总顺应性 |
| mechanics.laplace | 单球形界面Laplace回缩压 |
| mechanics.airway_resistance | 气道压力差/流量 |
| volume.capacities | IC、FRC、VC、TLC |
| volume.fev_ratio | FEV1/FVC百分比 |
| ventilation.minute_alveolar | 每分通气、肺泡通气及无效腔通气 |
| ventilation.reserve | 通气储量百分比 |
| exchange.partial_pressure | 气体总压与分数 |
| exchange.diffusion_direction | 同气体分压梯度 |
| exchange.diffusion_ratio | Fick相对速率 |
| exchange.diffusing_capacity | DL数值关系 |
| exchange.vq | V/Q比值及零通气/零灌注极限 |
| transport.hb_oxygen | 名义Hb氧容量与结合氧含量 |
| transport.oxygen_saturation | 从同一容量与结合量计算饱和度 |
| transport.curve_shift | pH、CO₂、温度和DPG单因素方向 |
| transport.chloride_shift | 组织与肺的氯转移 |
| transport.haldane | 氧合对CO₂运输的作用 |
| regulation.chemoreceptor | 化学刺激和两类感受器 |
| regulation.stretch_reflex | 肺扩张、萎陷方向 |
| regulation.protective_reflex | 咳嗽与喷嚏传入 |

## 验证结果

- Rust 1.100.1 / Lean 4 v4.36.0，`lake build` 与 `cargo build --locked` 成功。
- Respiration模型75个定理、RespirationCatalog目录6个定理；81个定理的 `#print axioms` 未见 `sorryAx`。类型化目录来自同一知识JSON；生成器一致性检查通过。
- 1448组第五章Rust→Lean测试通过，涵盖正确、缺失、非法及模型外输入、单位精确运算、大整数、表5-1及全肺V/Q参考示例等。
- 前四章4006组回归通过。累计422条知识、95个规则、349个模型/目录定理、5454组规则测试，不包括额外来源和错误输入检查。
- 完整章节JSON94185字节，轻量`outline 5`15244字节，减少约83.8%响应字节；实际token节省依调用与模型而定。

## 适用范围

所有结果仅供学习；不作为肺功能或血气报告的诊断、呼吸支持设置、吸氧、肺功能激发试验或治疗决定。常规肺泡通气模型排除高频通气等机制。V/Q的0.84为教材全肺参考值，不是临床区间。Hb模型仅计算名义普通Hb结合氧（不含溶解氧、异常Hb状态影响），不从PO₂或SpO₂直接推断实际病情。化学感受器和曲线位移属于受限的定性映射。

原始PDF和TXT均不纳入分发包。视觉核对指已检查条目关键证据，并不意味着全书图表或临床病例已逐字录入。
