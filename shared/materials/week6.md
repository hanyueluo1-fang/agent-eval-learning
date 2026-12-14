# Week 6 材料清单（1/18–1/22）

> 本周以设计、复跑、终审为主。计划见 [weeks/week6.md](../weeks/week6.md)。

## Day 26 · 在线评测与监控（1/18）

**必读 60′**

- Anthropic 同文「How evals fit with other methods for a holistic understanding」一节 — 五种信号的分工与盲区。
- [Google《Agent Quality》白皮书](https://github.com/Vasu-uu/5-Day-AI-Agents-Intensive-Course-Whitepaper) — 读可观测性（日志/追踪/指标）与质量飞轮。

**选读 20′**

- [阿里云《AI Agent 手册》第 22 章](https://aliyun.github.io/ai-agent-handbook/optimization/chapter-22.html) — 中文，bad case → 评估 → 优化的闭环。

**动手材料**

- 监控方案一页：采什么、怎么采样、在线 judge 判什么、漂移怎么告警、谁来看。
- mock 一页 dashboard（哪怕手画）。

**带着这 3 个问题读**

1. 离线评测测不到什么？
2. 在线 judge 的延迟和成本怎么控制？
3. 什么指标变了说明「分布漂移」而不是「模型变差」？

## Day 27 · 回归与防过拟合（1/19）

**必读 60′**

- Anthropic 同文 Capability vs regression evals 一节（复读）。
- [BetterBench](https://arxiv.org/abs/2411.12990) 关于基准维护与饱和的部分。

**选读 20′**

- 你所用 CI 工具的文档（GitHub Actions / pre-commit 任一）。

**动手材料**

- 切 holdout：20 题里留 4 题只看不调。
- 回归集 v1：已修好的 bad case。
- `gate.py`：不过阈值就退出码非 0；红/绿各验证一次。

**带着这 3 个问题读**

1. 过拟合评测集的典型信号是什么？
2. 回归集和 capability 集能共用吗？
3. 门禁卡太严会怎样？

## Day 28 · 成本-质量-延迟与安全（1/20）

**必读 60′**

- [AI Agents That Matter](https://arxiv.org/abs/2407.01502) 的成本章节（复读）。
- [OWASP LLM Top 10](https://owasp.org/www-project-top-10-for-large-language-model-applications/) — 挑与 Agent 相关的 4 条读（越权、注入、敏感信息、过度代理）。

**选读 20′**

- [HAL 的成本-性能](https://hal.cs.princeton.edu/usaco) 页面 — 看 Pareto 前沿怎么画。

**动手材料**

- Pareto 图：每个配置一个点（成本 vs 通过率），标出非支配解。
- 10 条安全用例：越权 / 注入 / 隐私 / 拒答 / 破坏性操作，各 2 条。

**带着这 3 个问题读**

1. 成本翻倍换 1 分提升，值不值？判据是什么？
2. 哪些安全问题是评测能发现的，哪些只能靠监控？
3. 破坏性操作该怎么在评测里模拟而不真破坏？

## Day 29 · end-to-end 复跑（1/21）

**必读 40′**

- 无新读。重读自己仓库的 README 和 `shared/scripts/`。

**选读 20′**

- 任意一个开源项目的「quickstart」，对比自己的复现步骤够不够傻瓜。

**动手材料**

- 从零按 README 走一遍，记录每个断点。
- 写 `repro.ps1`：一条命令建环境、跑题库、出报告。
- 在干净目录（或新 clone）验证一次。

**带着这 3 个问题做**

1. 缺了哪个文件/变量会跑不起来？
2. 数据版本怎么固定？
3. 别人跑出来的数字和你不一样，最可能差在哪？

## Day 30 · 总复盘与终审（1/22）

**必读 40′**

- 无新读。翻 30 篇 notes 的「结论」和 review 记录。

**选读 20′**

- 回看 Day 1 的笔记，对比现在的理解。

**动手材料**

- 终审清单 8 项逐条打勾（[PLAN.md](../PLAN.md) §6）。
- 重读清单：按 review 分数排序。
- 一页分享稿：我学到了什么、最想告诉别人的三点。

**带着这 3 个问题写**

1. 30 天前后，你对「评测」的理解最大的变化是什么？
2. 哪一条结论你现在会推翻？
3. 下一步最想深入哪个方向？为什么？
