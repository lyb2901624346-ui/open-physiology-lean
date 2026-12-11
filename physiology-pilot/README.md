# Physiology Rust + Lean · Chapters 1–13

临床医学教材知识形式化试验项目。已接入第十版《生理学》TXT 与原版 PDF，索引13章、66个节标题候选。全十三章共1629条原创知识条目和463个可执行 Lean 教学模型。第一章全12页已逐页阅读、渲染核对，47条知识均有原页定位；第二至第十三章已完成 PDF 对齐及关键公式、段落和表格的原页视觉核对。

## 构建

安装 Rust 1.100.1（rustup）与 Lean 4 v4.36.0（elan）。将相应的 bin 目录加入 PATH。

```bash
cd proofs
lake build
cd ../engine
cargo build --locked
cargo run --locked -- search 求和
cargo run --locked -- get demo.sum
cargo run --locked -- evaluate demo.sum '{"left":12,"right":3}'
cargo run --locked -- evaluate demo.sum '{"left":12}'
```

Lean 提供实际执行的函数和对应的证明。Rust 调用编译后的 Lean 可执行程序并返回 JSON。

低内存环境可从项目根目录执行 `python tools/build_serial.py`，避免同时编译多个大型目录模块。全书已完成构建与 17056 组规则用例回归验证；1759项模型及目录定理检查无 `sorryAx` 依赖。详见 PROJECT_COMPLETION.md。

## 第一章绪论模块

项目已将绪论的47条原创知识摘要、章节位置、原版页码、先修关系及16个可执行模型登记到 Lean 的类型化目录。生成目录来自同一份知识 JSON，防止不同接口的内容漂移。

```bash
engine/target/debug/physio chapter 1
engine/target/debug/physio audit 1
engine/target/debug/physio corrections 1
engine/target/debug/physio search 内环境
engine/target/debug/physio get intro.fluid.compartment
engine/target/debug/physio evaluate intro.fluid.compartment '{"site":"bladder_lumen"}'
engine/target/debug/physio evaluate intro.fluid.mass_partition '{"mass_g":70000}'
engine/target/debug/physio evaluate intro.regulation.humoral_route '{"path":"local_diffusion","target_relation":"neighbor"}'
engine/target/debug/physio evaluate intro.feedback.correction_step '{"same_units":true,"target":370,"current":380,"correction":-5}'
python tools/generate_intro_catalog.py --check
python tools/check_intro.py
python tools/check_pilot.py
```

第一章65个模型相关定理及6个目录结构定理检查通过，无 `sorryAx`。第一章新的809组和原有352组测试全部通过。各知识点保留原版PDF印刷页码、物理页码、TXT行号和两个文件的哈希。第一章PDF的12页及5幅插图均查阅核对；完整性仍以条目覆盖及明确的模型范围为准。详见 CHAPTER1_AUDIT.md。

所有命令均输出机器可读 JSON。Agent 可先 `search` 或 `chapter` 发现内容，用 `get` 查看输入条件，再调用 `evaluate`。项目本地查询、执行和证明无需模型API，无须携带原版教材进入公开项目包。

## 第二章试点用法

项目根目录下：

```bash
engine/target/debug/physio chapter 2
engine/target/debug/physio corrections 2
engine/target/debug/physio audit 2
engine/target/debug/physio evaluate cell.transport.sodium_pump '{"cycles":10}'
engine/target/debug/physio evaluate cell.electric.nernst '{"same_units":true,"inside":140,"outside":4,"valence":1}'
engine/target/debug/physio evaluate cell.electric.goldman '{"same_units":true,"k_inside":140,"k_outside":4,"na_inside":12,"na_outside":145,"p_k":100,"p_na":4}'
engine/target/debug/physio evaluate cell.electric.channel_current '{"conductance_ns":2,"vm_mv":-70,"equilibrium_mv":60}'
engine/target/debug/physio evaluate cell.muscle.sarcomere '{"before_nm":2500,"after_nm":2100,"thick_nm":1600,"thin_nm":1000}'
python tools/check_chapter2.py
```

第二章新增62条条目、11个可执行模型及40个 Lean 定理（37个规则相关定理及3个符号辅助定理）。538组第二章测试及352组第一章回归测试全部通过。6个编号公式由原版PDF图像恢复。Nernst 和 Goldman 的浮点对数数值是近似计算，Lean 定理验证其各自定义的精确符号、加权和性质。所有知识条目附带原始TXT哈希及行号；第二章附原版PDF哈希和物理/印刷页码。视觉核对明确指实际核对的关键公式或段落，文本对齐条目仍待完整逐项审校。详情见 CHAPTER2_AUDIT.md。

## 第三章血液模块

第三章新增77条知识、16个可执行规则，覆盖血液生理概述、血细胞生理、生理性止血和血型四节。PDF印刷页53–78，44条关键证据视觉核对、33条文字层对齐。58个模型定理和6个目录定理编译通过，878组规则测试以及前两章回归通过。详情见 CHAPTER3_AUDIT.md。

```bash
engine/target/debug/physio outline 3
engine/target/debug/physio chapter 3
engine/target/debug/physio audit 3
engine/target/debug/physio corrections 3
engine/target/debug/physio get blood.osmosis.classify
engine/target/debug/physio evaluate blood.osmosis.classify '{"simple_membrane_same_units":true,"inside_total":300,"outside_total":300,"inside_effective":300,"outside_effective":0}'
engine/target/debug/physio evaluate blood.abo.genotype '{"ordinary_h_present_model":true,"first_allele":"A","second_allele":"O"}'
engine/target/debug/physio evaluate blood.coagulation.complex '{"complex":"prothrombinase"}'
python tools/generate_blood_catalog.py --check
python tools/check_chapter3.py
```

`outline NUMBER` 返回轻量章节索引，便于Agent按主题选择需要的条目；第三章目录响应从67,930字节减少为10,657字节（约84.3%，非模型token计数）。`get ID` 按需读取原理、来源、模型条件，`evaluate` 执行Lean。血型、凝血及血量模型仅用于学习，不提供临床判断、输血相容性授权或个体化治疗。

## 第四章血液循环模块

第四章新增136条知识、27个可执行规则、87个模型定理及6个目录定理。覆盖心泵、电生理、血管生理、调节及器官循环五节。印刷页79–134，49条关键证据视觉核对、87条文字层对齐；恢复5个缺失编号公式，1429组新测试、前三章2577组回归全部通过。详见 CHAPTER4_AUDIT.md。

```bash
engine/target/debug/physio outline 4
engine/target/debug/physio audit 4
engine/target/debug/physio corrections 4
engine/target/debug/physio get circulation.pump.stroke_metrics
engine/target/debug/physio evaluate circulation.pump.stroke_metrics '{"edv_ml":125,"esv_ml":55}'
engine/target/debug/physio evaluate circulation.pump.cardiac_output '{"stroke_volume_ml":70,"heart_rate_bpm":75}'
engine/target/debug/physio evaluate circulation.flow.radius_ratio '{"rigid_laminar_same_other_factors":true,"before_radius_um":10,"after_radius_um":20}'
engine/target/debug/physio evaluate circulation.regulation.baroreflex '{"intact_acute_reflex_model":true,"pressure_change":"increase"}'
python tools/generate_circulation_catalog.py --check
python tools/check_chapter4.py
```

第四章完整目录119158字节，轻量索引20717字节（减少82.6%）。Agent可按需读取概念与运行模型；实际token和成本节省需另测。心泵、心电、血压和脑灌注计算仅作教学，不用于实际诊疗。

## 第五章呼吸模块

第五章新增100条知识、25个规则、75个模型定理及6个目录定理。印刷页135–164，50条关键证据视觉核对、50条文字层对齐；恢复13个缺失编号公式，并记录教材Hb氧运输示例的数值差异。1448组新测试与前四章4006组规则回归通过。详见 CHAPTER5_AUDIT.md。

```bash
engine/target/debug/physio outline 5
engine/target/debug/physio audit 5
engine/target/debug/physio corrections 5
engine/target/debug/physio get respiration.ventilation.minute_alveolar
engine/target/debug/physio evaluate respiration.ventilation.minute_alveolar '{"conventional_breathing_model":true,"tv_ml":500,"frequency_per_min":12,"dead_space_ml":150}'
engine/target/debug/physio evaluate respiration.mechanics.combined_compliance '{"lung_ml_per_cmh2o":200,"chest_ml_per_cmh2o":200}'
engine/target/debug/physio evaluate respiration.exchange.vq '{"alveolar_ventilation_ml_per_min":4200,"perfusion_ml_per_min":5000}'
engine/target/debug/physio evaluate respiration.transport.curve_shift '{"one_factor_ordinary_hb":true,"factor":"ph","change":"decrease"}'
python tools/generate_respiration_catalog.py --check
python tools/check_chapter5.py
```

轻量索引将第四章和第五章均变为按需查询流程。第五章完整JSON94185字节、索引15244字节。所有规则只用于基础医学教学，不用于实际呼吸支持、氧疗、诊断或治疗。

## 第六章消化和吸收模块

第六章覆盖8节，新增140条知识、28个可执行规则、100个模型定理及6个目录定理，印刷页165–195。67条关键证据经原页图文核对、73条文字层对齐；全部28个可执行规则均有关键原页证据。恢复表6-1、6-2的字段关系和离子符号，核对壁细胞泌酸、MMC、SGLT1及维生素B12途径。1148组新调用测试通过。详见 CHAPTER6_AUDIT.md。

```bash
engine/target/debug/physio outline 6
engine/target/debug/physio audit 6
engine/target/debug/physio corrections 6
engine/target/debug/physio get digestion.hormone.profile
engine/target/debug/physio evaluate digestion.hormone.profile '{"hormone":"secretin"}'
engine/target/debug/physio evaluate digestion.gastric.acid_signaling '{"signal":"histamine"}'
engine/target/debug/physio evaluate digestion.absorption.lipid_route '{"chain":"long"}'
engine/target/debug/physio evaluate digestion.absorption.sglt1_stoich '{"ideal_coupling":true,"transport_units":10}'
engine/target/debug/physio evaluate digestion.absorption.b12 '{"stage":"ileal_uptake"}'
python tools/generate_digestion_catalog.py --check
python tools/check_chapter6.py
```

第六章轻量索引约20.1 kB，完整目录约121 kB。建议Agent先定位知识点，再读取单条或执行规则；并非所有机制都适合数值建模。有限分类模型验证的是编码的映射，算术定理验证的是理想条件下的数学关系，不证明医学定律或预测患者表现。禁止将这些规则用于诊疗、用药、膳食或补液决策。

## 第七章能量代谢与体温模块

第七章覆盖两节，新增104条知识、30个可执行规则、103个模型定理及6个目录定理。印刷页196–212，87条关键证据经原页视觉核对、17条文字层对齐；恢复缺失的式7-1、7-2、7-4，核对式7-3及表7-1、7-2、7-4、7-5中的单位或字段。非蛋白呼吸商表按原版31个采样点提供氧热价，无插值；记录原版数字列不完全一致的情况。详见 CHAPTER7_AUDIT.md。

```bash
engine/target/debug/physio outline 7
engine/target/debug/physio audit 7
engine/target/debug/physio corrections 7
engine/target/debug/physio get metabolism.calorimetry.rq
engine/target/debug/physio evaluate metabolism.calorimetry.rq '{"same_interval_gas_basis":true,"co2_produced_ml":82,"o2_consumed_ml":100}'
engine/target/debug/physio evaluate metabolism.calorimetry.nprq_reference '{"nprq_hundredths":82}'
engine/target/debug/physio evaluate metabolism.basal.normalized_rate '{"basal_nprq_082_model":true,"oxygen_ml_per_hour":14000,"area_1e4_m2":16000}'
engine/target/debug/physio evaluate metabolism.control.setpoint '{"intact_setpoint_model":true,"core_millidegc":38000,"setpoint_millidegc":39000}'
python tools/generate_metabolism_catalog.py --check
python tools/check_chapter7.py
```

完整章节JSON约99 kB，轻量目录约15.5 kB。比值返回确切分子与分母，表值单位及模型假设明确；调定点只比较温度误差的符号，不能直接预测患者表现。基础代谢模型仅用于教材实验数据与量纲教学，不用于计算减重、摄入限制、每日饮食、运动处方或诊疗。

## 第八章尿的生成和排出模块

第八章覆盖7节，新增190条知识、53个可执行规则、194个模型定理及6个目录定理。印刷页213–241，174条关键证据经原页视觉核对、16条文字层对齐；复核式8-1的压力符号，恢复TXT缺失的式8-2至8-12，并核对表8-1及各段肾小管转运、逆流机制和排尿反射。详见 CHAPTER8_AUDIT.md。

```bash
engine/target/debug/physio outline 8
engine/target/debug/physio audit 8
engine/target/debug/physio corrections 8
engine/target/debug/physio get renal.tubule.segment_profile
engine/target/debug/physio evaluate renal.filtration.efp '{"same_local_starling_model":true,"capillary_mmmhg":45000,"capsular_oncotic_mmmhg":0,"plasma_oncotic_mmmhg":25000,"capsular_mmmhg":10000}'
engine/target/debug/physio evaluate renal.tubule.segment_profile '{"segment":"thick_ascending"}'
engine/target/debug/physio evaluate renal.tubule.nkcc2_stoich '{"ideal_coupled_events":true,"events":5}'
engine/target/debug/physio evaluate renal.regulation.adh_receptor '{"receptor":"v2"}'
engine/target/debug/physio evaluate renal.clearance.rate '{"same_concentration_units_interval":true,"urine_concentration":125,"plasma_concentration":1,"urine_flow_ul_min":1000}'
engine/target/debug/physio evaluate renal.clearance.osm_free_water '{"same_osmotic_basis":true,"urine_osmolality":600,"plasma_osmolality":300,"urine_flow_ul_min":1000}'
engine/target/debug/physio evaluate renal.micturition.nerve '{"nerve":"pelvic"}'
python tools/generate_renal_catalog.py --check
python tools/check_chapter8.py
```

完整章节JSON约180 kB，轻量目录约30.5 kB。结果中的分数保持精确分子/分母；清除率及无溶质水清除使用微升/分钟输入，后者保留负值且严格符号结论要求尿流量大于零。球管平衡和管球反馈、肾糖阈和最大转运率、有效肾血浆流量与总量均明确区分。模型不用于真实患者肾功能评估、药物选择、剂量、饮水/补液或临床决策。

## 第九章感觉器官的功能模块

第九章覆盖6节，新增138条知识、54个可执行规则、172个模型定理及6个目录定理。印刷页242–279，96条关键证据经原页图文核对、42条经文字层对齐，全部54个可执行规则均有关键原页证据。恢复式9-1、对数视力表指数与耳蜗离子符号；区别中耳精确面积杠杆模型与教材舍入值、理想管共振与经验共振。鼻侧视网膜交叉以及半视野投射的跨规则一致性已在 Lean 中验证。详见 CHAPTER9_AUDIT.md。

```bash
engine/target/debug/physio outline 9
engine/target/debug/physio audit 9
engine/target/debug/physio corrections 9
engine/target/debug/physio get sensation.vision.phototransduction.state
engine/target/debug/physio evaluate sensation.vision.phototransduction.state '{"state":"light"}'
engine/target/debug/physio evaluate sensation.vision.optics.image_size '{"reduced_eye_geometry":true,"object_height_um":1500,"object_distance_mm":5000}'
engine/target/debug/physio evaluate sensation.vision.pathway.retinal_projection '{"region":"left_nasal"}'
engine/target/debug/physio evaluate sensation.hearing.middle.gain '{"ideal_area_lever_model":true,"tympanic_area_milli_mm2":55000,"oval_area_milli_mm2":3200,"lever_ratio_milli":1300}'
engine/target/debug/physio evaluate sensation.balance.nystagmus '{"phase":"stop_after_left"}'
engine/target/debug/physio evaluate sensation.chemical.taste_modalities '{"taste":"umami"}'
python tools/generate_sensation_catalog.py --check
python tools/check_chapter9.py
```

查阅 `get` 获取模型条件、单位、原页定位和证明名；使用 `outline 9` 避免将整章载入 Agent 上下文。光感受器受光超极化与内耳毛细胞机械换能去极化应区分，耳蜗高钾内淋巴的电位参考必须一致。该章所有损伤、眼震和屈光模型只适用于假想教学情境，不能据此诊断、验光、给处方或自行进行刺激试验。味觉模型不构造排他性舌分区，不将教材个别通道说法视为已形式证明的实证事实。

## 第十章神经系统的功能模块

第十章覆盖6节，新增209条知识、67个可执行规则、258个模型定理及6个目录定理。印刷页280–336，145条关键证据经原页图文核对、64条经文字层对齐，全部67个可执行规则均有关键原页证据。恢复表10-1、10-2、10-3、10-4的主要字段关系及图10-8/9/10、图10-18、图10-21、图10-26、图10-30/32/33等机制关系。详细范围及保留问题见 CHAPTER10_AUDIT.md。

```bash
engine/target/debug/physio outline 10
engine/target/debug/physio audit 10
engine/target/debug/physio corrections 10
engine/target/debug/physio get neural.synapse.trigger_sum
engine/target/debug/physio evaluate neural.synapse.trigger_sum '{"linear_trigger_zone_model":true,"baseline_uv":-70000,"first_delta_uv":12000,"second_delta_uv":3000,"threshold_uv":-55000}'
engine/target/debug/physio evaluate neural.synapse.chloride_direction '{"passive_chloride_only":true,"vm_uv":-70000,"ecl_uv":-65000}'
engine/target/debug/physio evaluate neural.plasticity.ca1 '{"calcium_pattern":"strong"}'
engine/target/debug/physio evaluate neural.sensory.ascending_route '{"modality":"pain"}'
engine/target/debug/physio evaluate neural.motor.basal_pathway '{"path":"direct"}'
engine/target/debug/physio evaluate neural.autonomic.transmitter '{"site":"sweat_gland_thermoregulatory"}'
engine/target/debug/physio evaluate neural.sleep.stage '{"stage":"n2"}'
engine/target/debug/physio evaluate neural.memory.type '{"kind":"procedural"}'
python tools/generate_neural_catalog.py --check
python tools/check_chapter10.py
```

轻量目录约34.6 kB，完整本章 JSON 约202 kB。Agent 优先使用 `outline`、`search`、`get`，按需调用 `evaluate`。突触后电位模型的微伏输入必须来自同一时刻与触发区；被动氯方向不等价于放电倾向；中枢延搁仅作算术分解。神经纤维速度区间、脑电频带及受体效应均按教材代表性机制说明，频带间隙不猜测分类。所有损伤、睡眠、语言及受体模型仅作假想教学，禁止用作个人诊断、用药、脑电解读、刺激试验或临床决策。

## 第十一章内分泌模块

第十一章覆盖7节，新增205条知识、66个可执行规则、277个模型定理及6个目录定理。印刷页337–382，181条有关键原页视觉证据、24条经文字层定位，全部66个可执行规则均有关键原页证据。核对表11-1至11-6，恢复神经垂体和腺垂体联系、激素反馈、甲状腺碘运输与偶联、钙磷调节、肾上腺和胰岛信号通路的结构。表11-2等有需要区分的归类或表达，详见 CHAPTER11_AUDIT.md。

```bash
engine/target/debug/physio outline 11
engine/target/debug/physio audit 11
engine/target/debug/physio corrections 11
engine/target/debug/physio get endocrine.general.receptor_signal
engine/target/debug/physio evaluate endocrine.general.receptor_signal '{"receptor":"vasopressin_v2"}'
engine/target/debug/physio evaluate endocrine.pituitary.axis '{"axis":"hpa"}'
engine/target/debug/physio evaluate endocrine.thyroid.nis_stoichiometry '{"ideal_two_na_one_i_cycle":true,"cycles":3}'
engine/target/debug/physio evaluate endocrine.thyroid.axis_feedback '{"thyroid_signal":"increase"}'
engine/target/debug/physio evaluate endocrine.calcium.vitd_activation '{"stage":"25_hydroxyvitamin_d"}'
engine/target/debug/physio evaluate endocrine.islet.beta_glucose_path '{"stage":"katp_closure"}'
engine/target/debug/physio evaluate endocrine.islet.c_peptide_count '{"complete_ideal_processing":true,"proinsulin_count":7}'
python tools/generate_endocrine_catalog.py --check
python tools/check_chapter11.py
```

轻量目录约32.8 kB，而完整本章JSON约202.7 kB。优先用 `outline`、`search`、`get` 和按需 `evaluate`。所有趋势模型只适用于注明的代表性受体、组织、孤立输入及完整反馈前提；不得由模型对个人激素、血糖、体液、体重、生殖或用药作出判断。5个数值模型只是抽象守恒、分子计量及给定计数的精确算术，不能用于临床实验室换算、剂量、摄入或生理干预。

## 第十二章生殖模块

第十二章覆盖4节，新增123条知识、40个可执行规则、142个模型定理及6个目录定理。印刷页383–399，122条有关键原页视觉证据、1条经文字层对齐，全部40个可执行规则均有关键原页证据。核对图12-1至12-13的关键细胞关系、生精减数分裂、双细胞机制、性腺轴反馈、周期相位、受精着床、胎盘和分娩相关机制。详见 CHAPTER12_AUDIT.md。

```bash
engine/target/debug/physio outline 12
engine/target/debug/physio audit 12
engine/target/debug/physio corrections 12
engine/target/debug/physio evaluate reproduction.male.meiosis_state '{"stage":"primary_spermatocyte_post_s"}'
engine/target/debug/physio evaluate reproduction.male.meiosis_yield '{"complete_meiosis_no_loss":true,"primary_count":3}'
engine/target/debug/physio evaluate reproduction.female.oocyte_meiosis_state '{"stage":"secondary_oocyte"}'
engine/target/debug/physio evaluate reproduction.female.two_cell '{"cell":"granulosa"}'
engine/target/debug/physio evaluate reproduction.female.hpg_feedback '{"context":"sustained_preovulatory_estradiol"}'
engine/target/debug/physio evaluate reproduction.pregnancy.implantation_sync '{"condition":"both_ready"}'
engine/target/debug/physio evaluate reproduction.pregnancy.chromosomes '{"matching_haploid_sets_model":true,"haploid_chromosome_count":23}'
python tools/generate_reproduction_catalog.py --check
python tools/check_chapter12.py
```

轻量目录约20.2 kB，完整本章JSON约124.9 kB。严格区分染色体组数n和DNA含量C、初级和次级卵母细胞、附睾成熟与获能；内膜与胚胎准备均为必要条件而非充分条件。全部模型仅用于生理机制教学，不预测个人排卵、妊娠与生育结局，不作诊断、安全期计算、避孕方法选择、药物和分娩干预建议。

## PDF 接入

把原始文件放在忽略版本控制的 private 目录。使用 PyMuPDF 核对页数、文件哈希、文字层与选定页面的渲染结果。

```bash
python tools/audit_pdf.py private/physiology.pdf --output audit/physiology --render 1 10 20
```

对于纸质扫描、公式和表格，比较原页图像、嵌入文字与 OCR 结果。每条正式知识记录教材版本、PDF 物理页码、印刷页码（若可确定）、所在章节及人工审校状态。遇到不清晰或互相矛盾的结果应待核对。

审校完成后编写事实条目与可计算的规则。对选定规则定义 Lean 的输入、必要条件及结论，再验证实际执行的函数；证明的适用范围由其前提决定。公开仓库时，仅发布自主撰写或有再分发许可的内容。

## 多格式教材接入（推荐）

依赖：Python 3.11+、PyMuPDF、Pillow、lxml、Pandoc。需要视觉核对 Word 时使用 LibreOffice。扫描件 OCR 使用 Tesseract 及简体中文、英文语言数据。

```bash
python tools/audit_document.py private/physiology.docx --output audit/word --render 1 2
python tools/audit_document.py private/physiology.pdf --output audit/pdf --render 1 10 --ocr 10
python tools/audit_document.py private/physiology.md --output audit/markdown
python tools/audit_document.py private/physiology.png --output audit/image
```

也支持 DOC、ODT、RTF、EPUB、HTML、TXT、JPEG、TIFF、WEBP、BMP。所有输出均为待审校的提取证据；原文件保留。不同格式的定位方式：

- PDF：物理页码、页码标签（存在时）、文字、已选页面图像以及可选 OCR 词框。
- DOCX：原始 OOXML 部件和 XPath、原生公式、表格及图片结构、脚注标记，同时输出 Pandoc 结构树。
- DOC：转换为 DOCX 后检查，另存转换件并记录关系。
- Word/ODT/RTF 的渲染页码属于该次转换件，不能自动当成原版印刷页码。
- Markdown/HTML/TXT：保留行号；Markdown/HTML 另外生成数学式、表格及图片等结构树。
- EPUB：生成按阅读顺序解析的结构树及内嵌资源。ODT、EPUB、HTML 另外保留原生公式和嵌入对象的候选标记，RTF 标记公式及嵌入对象相关控制符，供逐项核对。
- 图像及 TIFF：每帧保留 PNG、OCR 文本和词定位文件。

每次输出路径使用新的目录。所有文件先检查来源、版次和提取证据，审校后才转成知识条目。


### 资源受限环境的全量 Lean 构建

目录定理的本地判定可能消耗较多内存。若全量 `lake build` 因内存退出（如 exit 137），不表示定理失败；可在 proofs 目录逐个构建失败的 Catalog，再执行全量构建。例如：

```bash
for target in IntroCatalog BloodCatalog CirculationCatalog RespirationCatalog DigestionCatalog MetabolismCatalog RenalCatalog SensationCatalog NeuralCatalog EndocrineCatalog ReproductionCatalog; do
  lake build "$target" || exit 1
done
lake build
```

本章全量构建采用这一恢复方式，未降低任何证明要求。

## 第十三章生长发育和衰老模块

覆盖2节，98条新知识、30个可执行模型，116个模型定理与6个目录定理。印刷页400–409；96条有关键原页视觉证据，其余2条文字层对齐。注意 P3 至 P97 的理想连续百分位跨度为94个百分点，而非原文所写的95%；不等同于有限样本覆盖率或临床正常范围。衰老特征是研究分类，并非临床诊断或普适干预依据。

```bash
engine/target/debug/physio outline 13
engine/target/debug/physio get lifespan.growth.gc_target
engine/target/debug/physio evaluate lifespan.growth.gc_target '{"target":"hepatic_igf1"}'
engine/target/debug/physio evaluate lifespan.growth.percentile_span '{"ideal_continuous_percentile_scale":true,"lower_percentile_bp":300,"upper_percentile_bp":9700}'
engine/target/debug/physio get lifespan.aging.hallmark
engine/target/debug/physio evaluate lifespan.aging.senescence_feature '{"feature":"sa_beta_gal"}'
engine/target/debug/physio evaluate lifespan.aging.telomere.repeat_count '{"ideal_complete_ttaggg_repeats":true,"complete_repeat_units":7}'
engine/target/debug/physio corrections 13
python tools/check_chapter13.py
```

参见 CHAPTER13_AUDIT.md。最终全集仅含原创学习摘要、来源坐标、形式化模型、调用工具及测试，不含原版教材PDF、TXT或截图。所有模型用于教育；Lean验证的是编码的数学关系、分类和数据结构，不验证医学事实本身。公开发布前应审查教材衍生内容的授权范围。
