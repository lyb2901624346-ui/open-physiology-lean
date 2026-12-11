# open-physiology-lean

**医学教材知识形式化 + Lean 4 教学模型**

一个由医学生独立完成的实验项目：把生理学知识整理成**可追溯、有先修关系、可被机器验证**的结构化数据，让 AI 能当不会胡编的学科考官。

> 本项目与任何出版社或商业教材机构**无隶属、合作或官方授权关系**。
> 仓库内**不包含任何受版权保护的教材原文、PDF、TXT、扫描件或图片**。

---

## 内容规模

| 章 | 主题 | 条目 |
|---:|---|---:|
| 1 | 绪论 | 47 |
| 2 | 细胞的基本功能 | 62 |
| 3 | 血液 | 77 |
| 4 | 血液循环 | 136 |
| 5 | 呼吸 | 100 |
| 6 | 消化和吸收 | 140 |
| 7 | 能量代谢与体温 | 104 |
| 8 | 尿的生成和排出 | 190 |
| 9 | 感觉器官的功能 | 138 |
| 10 | 神经系统的功能 | 209 |
| 11 | 内分泌 | 205 |
| 12 | 生殖 | 123 |
| 13 | 生长发育和衰老 | 98 |
| | **合计** | **1,630** |

**Lean 4**：41 个文件，10,194 行，1,764 个定理，463 个可执行教学规则

**核验状态**：

```
pdf_visual_checked   1,173 条  (72%)  已对照原书页面核对
pdf_text_aligned       456 条  (28%)  仅文本对齐，公式符号可能有 OCR 误差
```

---

## 目录

```
knowledge/
  entries.json          1,630 条知识条目（核心）
  source_index.json     13 章总索引
  chapter*_alignment.json   各章页码/行号对照
  chapter*_corrections.json 各章勘误记录

proofs/                 41 个 Lean 文件，1,764 个定理
  Intro / Cell / Blood / Circulation / Digestion
  Respiration / Metabolism / Excretion / Sensation
  Nervous / Endocrine / Reproduction / Growth

engine/                 Rust CLI（编译后为 physio 命令）
tools/                  审计与校验脚本
CHAPTER*_AUDIT.md       13 份逐章审计报告
```

---

## 条目结构

```json
{
  "id": "cell.electric.nernst",
  "title": "Nernst 平衡电位",
  "statement": "…",
  "status": "pdf_visual_checked",
  "source": {
    "chapter": 2,
    "section": "细胞的电活动",
    "pdf_page": 30,
    "printed_pages": [30]
  },
  "prerequisites": ["cell.electric.equilibrium"],
  "formalization": "…",
  "executable_rule": "…"
}
```

`prerequisites` 覆盖 1,473 / 1,630 条，可沿依赖链倒查知识断点。

---

## 怎么用

### 不需要装任何东西

把 `knowledge/entries.json` 和 `proofs/*.lean` 丢给任意 AI，第一条发：

```
我把生理学知识库发给你了，核心文件是 knowledge/entries.json 和 proofs/*.lean。

请你扮演我的生理学考官，遵守 5 条规则：

1. 先扫描并汇报读到多少条有效条目和多少个 Lean 定理
2. 只基于本包内容回答，没收录的直接说没收录，严禁编造条目 ID 或页码
3. 每次讲解或解析，末尾标注 条目 id + status
4. 引用 pdf_text_aligned 条目时，必须提醒我核对纸质书
5. 优先出机制推导题，每次只出 1 题，等我答完再点评

确认后回复"就绪"。
```

### 六个常用问法

```
① 先修链倒查
我对「<概念>」没搞懂。查它的 prerequisites 递归展开，
按从基础到难排成学习链，从最底层开始每次问我 1 个验证问题。

② 定理变考题
读 proofs/*.lean 里 <主题> 相关定理，改写成 5 道条件变化推理题。
先只发第 1 题，等我答完逐题揭晓解析。

③ 精准查条目
只查 entries.json，关键词「<词>」。输出 id、statement、status。

④ 只考已核对的
只筛 status 为 pdf_visual_checked 的条目，随机抽 5 条改写成找错题，
故意把 2~3 题关键方向改错。

⑤ 易混对比
找出成对出现、方向相反的定理
（如 nernstCationOutsideHigher vs nernstAnionOutsideHigher），
整理成手机一屏能看完的对比清单。

⑥ 闭卷反向抽查
只告诉我 title 和结论，藏起成立条件。
让我复述「在什么前提下成立」，然后严格挑刺。
```

**验真铁律**：回答里没报出 `条目 id` 和 `status`，就是 AI 在凭记忆瞎答。回一句：

```
重来，严格只读 entries.json 并标出 id 和 status
```

---

## 编译（可选）

需要 Rust 1.100.1 与 Lean 4 v4.36.0。

```bash
# Lean
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh

# 逐章编译，省内存
python tools/build_serial.py

# 构建 Rust CLI
cd engine && cargo build --locked

# 使用
engine/target/debug/physio chapter 7
engine/target/debug/physio search 端粒
engine/target/debug/physio evaluate cell.electric.nernst \
  '{"same_units":true,"inside":140,"outside":4,"valence":1}'
```

**普通复习用不到这一步。** 只看 JSON 就足够。

---

## 声明与边界

**1. 独立学科项目**

本项目由医学生独立整理，内容为通用的生理学科学原理与 Lean 4 形式化教学模型。
不包含任何受版权保护的教材原文。与任何出版社或商业教材机构无隶属、合作或官方授权关系。

**2. 非医疗用途**

> *An educational model's proof does not establish empirical medical truth.*

所有数学证明与教学规则仅在简化模型假设下成立。**严禁用于个体临床诊断、处方或治疗决策。**

**3. 开源授权**

- `proofs/` `engine/` `tools/` → **Apache-2.0**
- `knowledge/` 及文档 → **CC BY-NC-SA 4.0**

知识库仅供个人学习与非商业教育使用。**禁止任何形式的商业打包售卖给医学生。**

**4. 版权反馈通道**

若任何权利人认为个别内容存在疑虑，请通过 Issue 或邮件告知，
维护者在 48 小时内核实并删除相关内容。

**5. 数据准确性**

28% 的条目仅做文本对齐，未经原书页面核对。公式、上下标、正负号是 OCR 重灾区。
关键数据请以你手上的纸质教材为准。

---

## 缘起

一部 Android 手机，没有电脑。

用 AI 辅助，把一本教材拆成 1,630 条可追溯的知识点，写成 1,764 个机器能验证的定理。

如果它对你有用，就够。
