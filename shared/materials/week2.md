# Week 2 材料清单（12/21–12/25）

> 每天 60′ 必读 + 20′ 选读 + 90′ 动手。
> 计划见 [weeks/week2.md](../weeks/week2.md)。

## Day 6 · GAIA 与 AgentBench（12/21）

**必读 60′**

- [GAIA 论文](https://arxiv.org/abs/2311.12983) — 读任务设计、三级难度、答案形式、评分方式。
- [AgentBench 论文](https://arxiv.org/abs/2308.03688) — 读 8 类环境与统一评分。

**选读 20′**

- [GAIA 数据集页](https://huggingface.co/datasets/gaia-benchmark/GAIA)（需同意条款；下不动就看样例）。
- [AgentBench 代码](https://github.com/THUDM/AgentBench)。

**动手材料**

- 从 GAIA 验证集或公开样例取 5 题，逐题拆：需要哪些工具、大概几步、答案什么形式、怎么判分。
- 对比表模板：能力覆盖 / 环境 / 评分 / 成本。

**带着这 3 个问题读**

1. GAIA 的难度是靠什么分级的？
2. AgentBench 怎么把 8 个不同环境的分统一起来？
3. 「答案匹配」在什么情况下会误判？

## Day 7 · WebArena：功能正确性（12/22）

**必读 60′**

- [WebArena 论文](https://arxiv.org/abs/2307.13854) — 读任务设计、812 个任务、功能正确性评分。
- [WebArena 代码](https://github.com/web-arena-x/webarena) 的 `evaluation_harness/` — 挑 3 个任务的 eval 脚本读。

**选读 20′**

- [WebArena 官网](https://webarena.dev/) — 看任务示例。

**动手材料**

- 写一个「页面状态断言」demo：给定 HTML/JSON 和期望条件，判断是否满足（`code/state_assert.py`）。
- 摘要 3 个 eval 脚本各自检查什么。

**带着这 3 个问题读**

1. 功能正确性和答案匹配的根本区别？
2. 为什么网页任务要看后端状态，不能只看页面？
3. 一个状态断言最容易漏掉什么？

## Day 8 · OSWorld：执行式评测（12/23）

**必读 60′**

- [OSWorld 论文](https://arxiv.org/abs/2404.07972) — 读 369 个任务的设计、初始状态 setup、执行式评分。
- [OSWorld 代码](https://github.com/xlang-ai/OSWorld) — 精读 1 个任务的 `setup` 与 `evaluation` 脚本。

**选读 20′**

- [OSWorld 官网](https://os-world.github.io/) — 任务视频。

**动手材料**

- 「环境型基准 12 项检查清单」：隔离、初始状态、可复现、超时、资源、评分脚本、artifact 检查、失败重试、成本、安全、日志、清理。

**带着这 3 个问题读**

1. 为什么必须用 VM/容器隔离？
2. 初始状态不一致会怎样污染结果？
3. 执行式评分比截图比对强在哪？

## Day 9 · BrowseComp：难而可验证（12/24）

**必读 60′**

- [BrowseComp 论文](https://arxiv.org/abs/2504.12516) — 读题目构造、难度来源、验证方式。
- [OpenAI 的介绍页](https://openai.com/index/browsecomp/)。

**选读 20′**

- [thinkingai：8 个 Agent 评测数据集](https://www.thinkingai.cn/blog/agent-evaluation-datasets-recommendations/) — 中文横向对比。

**动手材料**

- 自拟 5 道「难但可验证」的检索题：答案唯一、需要 2 跳以上、能用一句话核验。
- 每题写判分规则（精确匹配 / 关键实体 / 人工核验）。

**带着这 3 个问题读**

1. 「难」和「可验证」为什么能同时成立？
2. 什么题看起来难，其实不可验证？
3. 你的业务里有哪些问题属于这一类？

## Day 10 · 选型矩阵 v1（12/25）

**必读 60′**

- 无新读。回看 D6–D9 的笔记和原始论文的评分章节。

**选读 20′**

- [HAL 榜单](https://hal.cs.princeton.edu/) — 看它怎么把多个基准放在一张表里比较。

**动手材料**

- 8 基准 × 8 维矩阵（能力/环境/评分/规模/成本/可复现/污染风险/相关度）。
- 选定 Week 3 要实跑的那一个，写 3 条理由。

**带着这 3 个问题读**

1. 哪些基准适合「直接用」，哪些只能「借题」或「借评分思路」？
2. 你选的实跑对象，最小可跑子集是什么？
3. 矩阵里哪一格你最没把握？打算怎么补？
