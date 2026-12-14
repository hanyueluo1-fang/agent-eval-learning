# Week 1 材料清单（12/14–12/18）

> 每天 60′ 必读 + 20′ 选读 + 90′ 动手。链接按天列，读不完先读「必读」。
> 计划见 [weeks/week1.md](../weeks/week1.md)。

## Day 1 · 评测的解剖（12/14）

**必读 60′**

- [Anthropic: Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents) — 读 Introduction、The structure of an evaluation、Types of graders、How to think about non-determinism。重点记六个定义：task / trial / grader / transcript / outcome / harness。
- 同一篇的 YAML 示例（搜 `graders:`）——看一个任务怎么同时挂 5 类 grader。

**选读 20′**

- [中文导读（本仓，15 分钟）](zh/day01-anthropic-evals.md) — 先看这个再读原文，知道哪几节值得精读。
- [社区全文翻译](https://github.com/oneRede/harness-engineering/blob/ab1fe65e56e20a770a4dcf27cb9cabc25ae08b73/works/anthropic-demystifying-evals-translation.md) — 人工翻译，可对照读。
- [Datawhale《从零开始构建智能体》第 12 章](https://github.com/datawhalechina/hello-agents) — 中文框架，快速对照术语。

**动手材料**

- Python `math.comb`（算 C(n,k)）；纸笔手算 3 组 pass^k。
- [notes/glossary.md](../shared/notes/glossary.md) 模板（12 条）。

**带着这 3 个问题读**

1. transcript 和 outcome 的区别，用你自己的项目各举一例。
2. 三类 grader 各自最容易错在哪？
3. 为什么 k 增大时 pass^k 下降、pass@k 上升？

## Day 2 · 三类 grader 与两类评测（12/15）

**必读 60′**

- Anthropic 同文，重读 Types of graders 与 Capability vs. regression evals 两节。
- [Google《Agent Quality》白皮书](https://github.com/Vasu-uu/5-Day-AI-Agents-Intensive-Course-Whitepaper)（5-Day AI Agents 系列第 4 篇，`04.Agent Quality.pdf`）— 读质量四支柱（有效/高效/稳健/安全）与 outside-in / inside-out 两层。

**选读 20′**

- [OpenAI: Agent evals 指南](https://platform.openai.com/docs/guides/agent-evals) — Trace → Grader → Dataset → Eval Run 的流程。

**动手材料**

- 你的靶子 Agent 的 10 个真实判定需求（从聊天记录/工单里抄）。
- `eval-spec.md` 模板：五段（价值/标准/单元/评分器/数据）。

**带着这 3 个问题读**

1. 哪些判定必须用代码，哪些只能用 judge，哪些只能人？
2. capability eval 和 regression eval 的题，能混在一张总分表里吗？
3. outside-in 和 inside-out 分别先看什么？

## Day 3 · 非确定性：pass@k 与 pass^k（12/16）

**必读 60′**

- [τ-bench 论文](https://arxiv.org/abs/2406.12045) — §3 评测协议、§4 结果。重点看 pass^k 的定义和 C(c,k)/C(n,k) 的估计。
- Anthropic 同文，How to think about non-determinism 一节。

**选读 20′**

- [pass@k 原始论文（NeurIPS 2019）](https://proceedings.neurips.cc/paper/2019/file/7298332f04ac004a0ca44cc69ecf6f6b-Paper.pdf) — 只看定义和动机。

**动手材料**

- 模拟脚本：200 个任务，单次成功率 0.6 / 0.8 / 0.95，算 k=1..5 的两种指标并画图。
- 你的靶子 5 题 × 3 次真实 repeat（记录每次通过与否）。

**带着这 3 个问题读**

1. 为什么单次通过不能说明问题？
2. 什么场景该报 pass@k，什么场景该报 pass^k？
3. 你的场景 repeat 几次够？依据是什么？

## Day 4 · 成本与基准批判（12/17）

**必读 60′**

- [AI Agents That Matter](https://arxiv.org/abs/2407.01502) — 读 §2（基准的四个问题）、§3（成本控制）、§4（联合优化）。

**选读 20′**

- [InfoWorld 的解读](https://www.infoworld.com/article/2514447/researchers-reveal-flaws-in-ai-agent-benchmarking.html) — 快速抓重点。

**动手材料**

- 预算表：题数 × trials × 平均 token × 单价 × 天数，算三种方案（便宜模型/中档/前沿）。
- 你靶子的真实 token 用量（从日志里取 20 条算均值）。

**带着这 3 个问题读**

1. 不计成本会给排名带来什么误导？
2. 基准的「四个问题」分别是什么？各举一例。
3. 你的评测预算上限是多少？超了砍题还是砍 trials？

## Day 5 · 综述与周复盘（12/18）

**必读 60′**

- [Evaluation and Benchmarking of LLM Agents: A Survey](https://arxiv.org/abs/2507.21504) — 读 §2–3 的 taxonomy（测什么 / 在哪测 / 怎么测）。

**选读 20′**

- 回看本周 4 篇笔记，只看「结论」和「疑问」。

**动手材料**

- 评测栈图（数据→任务→harness→轨迹/终态→grader→统计→决策）。
- `eval-spec.md` v1。
- [weeks/week1.md](../weeks/week1.md) 的验收 checklist，逐条打勾。

**带着这 3 个问题读**

1. 综述的三维分类，和你自己的评测栈怎么对应？
2. 哪一类评测你还没接触过？
3. 本周哪个结论你其实没验证、只是接受了？
