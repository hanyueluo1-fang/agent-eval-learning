# Week 3 材料清单（12/28–1/1）

> 每天 60′ 必读 + 20′ 选读 + 90′ 动手。
> 计划见 [weeks/week3.md](../weeks/week3.md)。1/1 元旦减半。

## Day 11 · SWE-bench（12/28）

**必读 60′**

- [SWE-bench 论文](https://arxiv.org/abs/2310.06770) — 读任务构造（issue → patch）、评测协议（fail-to-pass / pass-to-pass）、结果。
- [SWE-bench 代码](https://github.com/swe-bench/SWE-bench) 的 `swebench/harness/` — 找到跑测试、判通过的那段。

**选读 20′**

- [SWE-bench Verified 说明](https://www.swebench.com/verified.html) — 500 题子集怎么来的。
- [thinkingai：10 篇 Agent 评测论文](https://www.thinkingai.cn/blog/agent-evaluation-papers/) — 中文选读清单。

**动手材料**

- 挑 1 个 instance，手工推演：原测试为什么红、patch 改了哪、改完为什么绿。
- 写 300 字「为什么编码基准最先成熟」。

**带着这 3 个问题读**

1. fail-to-pass 和 pass-to-pass 分别防什么？
2. 测试通过 = 任务完成吗？还有什么没覆盖？
3. 为什么编码任务比客服任务容易自动判定？

## Day 12 · Terminal-Bench 与 BFCL（12/29）

**必读 60′**

- [Terminal-Bench](https://www.tbench.ai/) — 读任务设计、容器环境、测试方式；翻 3 个任务示例。
- [BFCL 榜单](https://gorilla.cs.berkeley.edu/leaderboard.html) 与 [BFCL 代码](https://github.com/ShishirPatil/gorilla/tree/main/berkeley-function-call-leaderboard) — 读 v4 的分类（simple / multiple / parallel / multi-turn / agentic）。

**选读 20′**

- [EvalScope 的 BFCL-v4 文档](https://evalscope.readthedocs.io/zh-cn/latest/third_party/bfcl_v4.html) — 中文，看它怎么跑。

**动手材料**

- 跑 BFCL 10 条（需 API），记录：准确率、成本、错误类型（选错函数 / 参数错 / 多调 / 漏调）。
- 一张错误分类表。

**带着这 3 个问题读**

1. 函数调用的「参数正确」怎么自动判？
2. 多轮函数调用比单轮难在哪？
3. Terminal-Bench 的测试为什么能覆盖「过程」而不只是「结果」？

## Day 13 · τ-bench（12/30）

**必读 60′**

- [τ-bench 论文](https://arxiv.org/abs/2406.12045) — 读领域构造（retail / airline）、用户模拟、政策约束、数据库终态评分。
- [τ-bench 代码](https://github.com/sierra-research/tau-bench) — 看 `run.py`、用户模拟 prompt、评分函数。

**选读 20′**

- 同一篇的附录：任务怎么生成、怎么人工校验。

**动手材料**

- 跑 retail 10 题（需 API）：记录 pass^1、失败类型、DB 终态是否符合。
- 对失败题逐题标注：是规划错、工具错、还是政策没遵守。

**带着这 3 个问题读**

1. 为什么不能靠对话文本判对错？
2. 用户模拟器本身会不会成为噪声源？
3. pass^k 在客服场景为什么比 pass@1 更重要？

## Day 14 · τ²、TheAgentCompany 与 MLE-bench（12/31）

**必读 60′**

- [τ²-bench 论文](https://arxiv.org/abs/2506.07982) — 读双控制（用户也要动手）、Dec-POMDP 建模、电信域。
- [TheAgentCompany 论文](https://arxiv.org/abs/2412.14161) — 读模拟公司、长任务、评分。
- [MLE-bench 论文](https://arxiv.org/abs/2410.07095) — 读 Kaggle 任务、奖牌线、资源限制。

**选读 20′**

- [τ² 代码](https://github.com/sierra-research/tau2-bench) / [TheAgentCompany 官网](https://theagentcompany.com/) / [MLE-bench 代码](https://github.com/openai/mle-bench)。

**动手材料**

- 三者对比表：环境 / 交互方 / 评分 / 成本 / 可复现。
- 每个写 3 条「用到我自己的场景该怎么裁剪」。

**带着这 3 个问题读**

1. 双控制和单控制，评测难点差在哪？
2. 长任务（几十步）怎么防止中途跑偏还判「完成」？
3. 你的场景更像哪一个？为什么？

## Day 15 · 基准审计与半月复盘（1/1，减半）

**必读 40′**

- [BetterBench](https://arxiv.org/abs/2411.12990) — 读基准质量检查清单。
- [HAL 论文](https://arxiv.org/abs/2510.11977) — 读它指出的评测基础设施问题、成本维度。
- [OpenAI：为何不再评估 SWE-bench Verified](https://openai.com/index/why-we-no-longer-evaluate-swe-bench-verified/)。

**选读 20′**

- [thinkingai：6 份 Agent 评测白皮书](https://www.thinkingai.cn/blog/agent-evaluation-whitepapers/) — 横向对比。

**动手材料**

- 给矩阵每个基准打风险分：污染 / 饱和 / 成本 / 可复现。
- 半月复盘：15 天里哪条结论被推翻过？

**带着这 3 个问题读**

1. 一个基准「可信」的最低条件是什么？
2. 饱和和污染，哪个更隐蔽？
3. 你还会用 SWE-bench Verified 吗？为什么？
