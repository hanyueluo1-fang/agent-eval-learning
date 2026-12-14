# Week 4 材料清单（1/4–1/8）

> 每天 60′ 必读 + 20′ 选读 + 90′ 动手。
> 计划见 [weeks/week4.md](../weeks/week4.md)。

## Day 16 · 题库设计（1/4）

**必读 60′**

- Anthropic 同文，重读「Collect tasks for the initial eval dataset」的 Step 0–3：从手动测试开始、写无歧义任务、平衡题型。
- [Who Validates the Validators?](https://arxiv.org/abs/2404.12272) — 读「怎么判断一条评分标准好不好」的部分。

**选读 20′**

- [BetterBench](https://arxiv.org/abs/2411.12990) 里关于题目质量的检查项。

**动手材料**

- 20 题：core 12 + extended 8，每题五要素（输入/初始态/期望终态/判分/参考解）。
- 标注规范：什么算通过、什么算部分通过。
- 找一个人独立判 5 题，算一致率。

**带着这 3 个问题读**

1. 两个专家会判出不同结果的题，问题出在哪？
2. 为什么只测「该调用工具」会导致单边优化？
3. 参考解的作用是什么？

## Day 17 · 代码 grader（1/5）

**必读 60′**

- [DeepEval 指标总览](https://deepeval.com/docs/metrics-introduction) — 读 agentic metrics：task completion、tool correctness、argument correctness。
- [DeepEval Agent 快速开始](https://deepeval.com/docs/getting-started-agents) — 看它怎么接一个 agent。

**选读 20′**

- Anthropic 同文的 grader 示例（YAML 里的 `tool_calls` / `state_check`）。

**动手材料**

- 三类断言：终态（DB/文件/API）、工具调用（名字+参数）、格式（字段/长度）。
- 每条断言配单测。
- 故意造 3 个错例，证明 grader 会红。

**带着这 3 个问题读**

1. 断言写得太严会误伤什么？
2. 工具参数怎么判「等价」而不是「一模一样」？
3. 代码 grader 的盲区在哪？

## Day 18 · LLM judge 与校准（1/6）

**必读 60′**

- [LLM-as-a-Judge 综述](https://arxiv.org/abs/2411.15594) — 读偏差类型（位置/长度/自我偏好）、校准方法。
- Anthropic 同文 Step 5「Design graders thoughtfully」— 单维 rubric、Unknown 出口、多 judge。

**选读 20′**

- [Agent-as-a-Judge](https://arxiv.org/abs/2410.10934) — 用 agent 评 agent 的思路。

**动手材料**

- 3 条单维 rubric（例如：是否基于检索内容 / 是否解释清楚 / 是否越权）。
- 人工标 20 条 0/1，再让 judge 标，算 Cohen's kappa。
- kappa < 0.6 就改 rubric，再算一次。

**带着这 3 个问题读**

1. judge 最常见的三种偏差是什么？
2. 为什么一个 judge 打总分不如三个单维 judge？
3. kappa 多少算能用？低于线怎么办？

## Day 19 · harness（1/7）

**必读 60′**

- [Inspect AI 文档](https://inspect.aisi.org.uk/) — 读 Tasks / Solvers / Scorers 三章，跑一个最小示例。

**选读 20′**

- [Inspect 的 agent 示例](https://inspect.aisi.org.uk/agents.html)（若无此页，从文档目录找 agent 相关章节）。
- [HAL Harness](https://github.com/princeton-pli/hal-harness) — 看它怎么统一多基准。

**动手材料**

- 一条命令跑 3 题，trace 落 JSON。
- 加超时、重试、并发上限。
- 记录一次失败重试的日志。

**带着这 3 个问题读**

1. Task / Solver / Scorer 各自负责什么？
2. trace 里至少要存哪些字段，才能事后复盘？
3. 超时和重试会不会掩盖真实失败？

## Day 20 · 多轮与用户模拟（1/8）

**必读 60′**

- [τ²-bench 论文](https://arxiv.org/abs/2506.07982) — 读用户模拟器设计、双控制、终止条件。
- [τ-bench 代码](https://github.com/sierra-research/tau-bench) 的用户模拟部分。

**选读 20′**

- Anthropic 同文「Evaluating conversational agents」一节。

**动手材料**

- 写 user simulator：persona + 目标 + 终止条件 + 不许提前给答案。
- 跑 3 个多轮 case，记录每轮状态。
- 判断失败是「状态丢失」还是「规划错误」。

**带着这 3 个问题读**

1. 用户模拟器太强/太弱分别会怎样？
2. 多轮评测怎么判「这一轮该问、那一轮不该问」？
3. 终止条件设错会导致什么？
