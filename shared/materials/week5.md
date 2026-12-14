# Week 5 材料清单（1/11–1/15）

> 本周以跑数和写报告为主，阅读量减少；材料主要是文档和参考实现。
> 计划见 [weeks/week5.md](../weeks/week5.md)。

## Day 21 · 跑 baseline（1/11）

**必读 40′**

- 无新论文。重读 [Inspect AI 的 Tasks 文档](https://inspect.aisi.org.uk/tasks.html) 里关于并发、超时、日志的部分（或你所用框架的对应章节）。

**选读 20′**

- 回看 Day 16–20 的笔记，确认题库、grader、harness 的版本。

**动手材料**

- 20 题 × 3 次全量跑。
- 记录表：题号 / 每次是否通过 / 1..3 次全过 / token / 金额 / 耗时。
- 版本快照：模型名、prompt 版本、代码 commit。

**带着这 3 个问题跑**

1. 两次运行结果不一致的题，差在哪？
2. 哪一题最贵？值不值？
3. 有没有题目因为环境问题失败？怎么区分？

## Day 22 · 统计与可视化（1/12）

**必读 40′**

- Anthropic 同文非确定性一节（复读）。
- [scipy.stats.bootstrap 文档](https://docs.scipy.org/doc/scipy/reference/generated/scipy.stats.bootstrap.html) — 看参数和返回。

**选读 20′**

- 任何一篇讲「小样本置信区间」的教程（不必精读）。

**动手材料**

- 对 20 题的通过率做 bootstrap（1000 次），报 95% CI。
- pass^k 随 k 的曲线。
- 成本-通过率散点图。

**带着这 3 个问题算**

1. CI 宽度主要由什么决定？
2. 两组 CI 重叠，能说「没差别」吗？
3. 20 题的 CI 大概多宽？够不够支撑发布决策？

## Day 23 · 失败分析（1/13）

**必读 40′**

- Anthropic 同文 Step 6「Check the transcripts」。
- 回看 Day 3 的失败类型清单。

**选读 20′**

- [HAL 的 Reliability 面板](https://hal.cs.princeton.edu/reliability) — 看它怎么定义一致性、鲁棒性。

**动手材料**

- 读 10 条失败 trace，按 taxonomy 归类：规划 / 工具选择 / 参数 / 事实 / 指令遵循 / 多轮状态 / 提前终止 / 成本 / 安全。
- top-5 失败假设，每条附 trace 片段。

**带着这 3 个问题读**

1. 同一个失败现象，能归到两个类别吗？怎么定？
2. 哪类失败是评测器造成的，不是 Agent 造成的？
3. 改哪一类收益最大？

## Day 24 · 修一版（1/14）

**必读 60′**

- [Anthropic: Writing effective tools for agents](https://www.anthropic.com/engineering/writing-tools-for-agents) — 工具描述怎么影响调用正确率。
- [Anthropic: Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) — 按失败类型选改法。

**选读 20′**

- 你靶子框架的 prompt / tool 文档。

**动手材料**

- 写 1–2 条可检验的修改假设（「把 X 改成 Y，Z 类失败应下降」）。
- 只改这两处，重跑，对比 CI。
- 记录：改了什么、预期、实际、是否显著。

**带着这 3 个问题读**

1. 工具描述里哪类信息最能减少选错？
2. 什么时候该改评测而不是改 Agent？
3. 改动的效果小于 CI 宽度，说明什么？

## Day 25 · 报告 v1（1/15）

**必读 40′**

- 无新读。重看 [PLAN.md](../PLAN.md) 的 M5 与终审清单。

**选读 20′**

- 任意一篇公开的 eval 报告（HAL 的 benchmark 页面即可）。

**动手材料**

- 报告八段：背景/版本/数据/方法/结果/失败/改进/复现。
- 每个数字标注来源（哪个 CSV、哪一行）。
- 一段「局限」：样本量、污染、环境差异。

**带着这 3 个问题写**

1. 别人拿到报告，能复现吗？缺什么？
2. 哪个结论最脆弱？
3. 如果只能保留三个数字，留哪三个？
