# 30 天 Agent 评测学习计划（工作日版）

> 周期：2026-12-14 → 2027-01-22，共 30 个学习日，只排周一至周五。
> 投入：每天 3 小时（阅读 60′ + 动手 90′ + 写文档 30′），合计 90 小时。
> 产出：30 份学习文档 + 30 份评审记录 + 6 份周报 + 1 份最终报告。

---

## 0. 六条规则

1. **只算工作日。** 周末不排任务；周末只用来补欠账或休息。中断一天，整体顺延，**不压缩内容**。
2. **每天必须交付。** 文档 + 可运行产出（代码/数据/图），缺一不算完成。
3. **每天必须评审。** 文档写完 → Codex review → 关闭 blocker → `status: reviewed`。
4. **不抄。** 文档里的结论必须有自己的实验或数字支撑；引用要给出处。
5. **可复现优先。** 命令、版本、数据来源写清楚；跑不通等于没做。
6. **允许失败。** 实验失败、基准跑不起来，如实记录失败原因和替代方案，这也算产出。

## 1. 每天的三小时

| 时段 | 时长 | 做什么 |
|---|---|---|
| 复习 | 10′ | 昨日文档的「结论」+ 自测 3 题重做 |
| 阅读 | 60′ | 带着 3 个问题读；记「原来以为 / 现在知道」 |
| 动手 | 90′ | 写代码、跑数、做表；留下命令和输出 |
| 写文档 | 30′ | 套 `templates/daily.md`，七段写满 |
| 提评审 | 10′ | `scripts/review_doc.ps1 -Day NN` |

## 2. 三十天总表

### Week 1（12/14–12/18）基础：把评测拆成零件

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 1 | 12/14 一 | 评测的解剖 | Anthropic《Demystifying evals for AI agents》全文 | 跑通环境与评审通路（`review_doc.ps1`）；12 个术语卡片（每条配自己项目的对应物）；20 行实现 `pass^k` 并验证公式 | `day01.md`、`notes/glossary.md`、`code/day01/passk.py` |
| 2 | 12/15 二 | 三类 grader 与两类评测 | 同文 grader / capability vs regression 章节；Google《Agent Quality》前 1/3 | 给靶子 Agent 写 8 条 grader 草案（≥3 条可执行断言）；标出哪些必须人工校准 | `day02.md`、`eval-spec.md` v0.1 |
| 3 | 12/16 三 | 非确定性：pass@k vs pass^k | τ-bench §3（评分与 pass^k）；Anthropic 非确定性章节 | 模拟 200 题 × 成功率 0.6/0.8/0.95，画 k=1..5 两条曲线；对靶子做 5 题 × 3 次小实验 | `day03.md`、`code/day03/passk_sim.py`、图 |
| 4 | 12/17 四 | 成本与基准批判 | 《AI Agents That Matter》 | 做一次评测预算表（题数 × trials × token × 单价），算三种方案成本；列 3 个「不计成本会误判」的例子 | `day04.md`、`code/day04/budget.py` |
| 5 | 12/18 五 | 综述与周复盘 | 综述 2507.21504 §2–3（taxonomy） | 画评测栈图；`eval-spec` v1；把本周 5 篇文档压成 1 页 | `day05.md`、`reports/week01.md` |

**本周验收**：能用自己的话讲清 task / trial / transcript / outcome / harness 的区别；`eval-spec.md` 能让另一个人独立复现你的评测设计。

### Week 2（12/21–12/25）基准 I：通用、网页、电脑

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 6 | 12/21 一 | GAIA + AgentBench | GAIA 论文（难度分级、答案形式）；AgentBench | 取 GAIA 5 题（公开样例即可），逐题拆「需要哪些工具 / 几步 / 怎么判分」 | `day06.md`、`data/gaia-sample.md` |
| 7 | 12/22 二 | WebArena：功能正确性 | WebArena 论文 + 官网 | 读 3 个任务的 eval 脚本，总结状态断言写法；写一个「页面状态断言」demo | `day07.md`、`code/day07/state_assert.py` |
| 8 | 12/23 三 | OSWorld：执行式评测 | OSWorld 论文（任务设计与评测脚本） | 精读 1 个任务的 setup + eval；列「环境型基准 12 项检查清单」 | `day08.md`、`notes/env-bench-checklist.md` |
| 9 | 12/24 四 | BrowseComp：难而可验证 | BrowseComp 论文 | 自拟 5 道检索题（可验证、答案唯一、需多跳）+ 判分规则；用任意模型试 1 题 | `day09.md`、`data/search-questions.md` |
| 10 | 12/25 五 | 周复盘 + 选型矩阵 v1 | 回看本周 5 天笔记 | 8 基准 × 8 维矩阵；选出 Week 3 要实跑的 1 个 | `day10.md`、`reports/week02.md`、`reports/benchmark-matrix.md` |

**本周验收**：能说清「环境型基准」和「问答型基准」在评分上的根本区别；矩阵里每个结论都有出处。

### Week 3（12/28–1/1）基准 II：编码、工具、多轮、长任务

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 11 | 12/28 一 | SWE-bench | SWE-bench 论文 | 读 harness 的测试判定逻辑；手析 1 个 instance 的 fail→pass；写「为什么编码基准最先成熟」 | `day11.md` |
| 12 | 12/29 二 | Terminal-Bench + BFCL | Terminal-Bench 任务设计；BFCL v4 分类 | 跑 BFCL 一个子集（10 条，需 API），记录准确率/成本/失败类型 | `day12.md`、`code/day12/bfcl_run.py` |
| 13 | 12/30 三 | τ-bench | τ-bench（评分器、用户模拟、政策） | 本地跑 retail 10 题，记录 pass^1 与失败类型；对照终态 DB 检查 | `day13.md`、`data/tau-results.csv` |
| 14 | 12/31 四 | τ² / TheAgentCompany / MLE-bench | 三篇速览 | 三者对比表；每个写 3 条「用到自己场景该怎么裁剪」 | `day14.md` |
| 15 | 1/1 五 | 元旦轻量：基准审计 + 半月复盘 | BetterBench；HAL；OpenAI 停用 SWE-bench Verified 的说明 | 给矩阵每个基准打「污染/饱和/成本/可复现」风险分；矩阵 v2 | `day15.md`、`reports/halfway-review.md` |

**本周验收**：能解释 `pass^k` 为何在 τ-bench 里比 `pass@1` 更重要；能指出至少 3 个公开基准的具体缺陷。

### Week 4（1/4–1/8）动手 I：从题库到 harness

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 16 | 1/4 一 | 题库设计 | Anthropic step 1–3；BetterBench 题目质量部分 | 20 题（core 12 + extended 8），每题五要素齐全；写标注规范；做一次「两人独立判定」自测 | `day16.md`、`data/tasks.jsonl`、`data/annotation.md` |
| 17 | 1/5 二 | 代码 grader | DeepEval 指标文档（工具/参数/任务完成） | 实现 3 类断言 + 单测；故意造 3 个错例，证明 grader 会红 | `day17.md`、`code/day17/graders.py`、测试 |
| 18 | 1/6 三 | LLM judge 与校准 | LLM-as-judge 综述（偏差部分）；Anthropic judge 建议 | 3 维 rubric + Unknown；人工标 20 条；算 kappa；< 0.6 就改 rubric 再算 | `day18.md`、`code/day18/judge.py`、`data/judge-labels.csv` |
| 19 | 1/7 四 | harness | Inspect AI 文档（Task / Solver / Scorer） | 跑通 3 题；trace 落盘；加超时、重试、并发 | `day19.md`、`code/day19/run_eval.py` |
| 20 | 1/8 五 | 多轮与用户模拟 | τ² 的用户模拟设计 | 写 user simulator（persona + 目标 + 终止条件）；跑 3 个多轮 case；记录状态传递 | `day20.md`、`code/day20/user_sim.py`、`reports/week04.md` |

**本周验收**：`code/day19` 能一条命令跑完 20 题并产出 JSON；judge 与人工的一致率有数字。

### Week 5（1/11–1/15）动手 II：baseline、统计、失败、修复

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 21 | 1/11 一 | 跑 baseline | 无新读（补前两周欠账） | 20 题 × 3 次全量跑；记录 pass@1 / pass^3 / 成本 / 延迟 | `day21.md`、`reports/baseline-raw.csv` |
| 22 | 1/12 二 | 统计与可视化 | Anthropic 非确定性章节复读 | bootstrap 置信区间；pass^k 曲线；成本-通过率散点 | `day22.md`、`code/day22/stats.py`、图 |
| 23 | 1/13 三 | 失败分析 | 无新读 | 按 taxonomy 分类；读 10 条 trace；写 top-5 失败假设 | `day23.md`、`reports/failure-analysis.md` |
| 24 | 1/14 四 | 修一版 | 针对失败类型选读（工具描述 / prompt / 上下文） | 改 1–2 处；重跑；与 baseline 对比（带区间） | `day24.md`、对比表 |
| 25 | 1/15 五 | 报告 v1 | 无新读 | 按 8 段模板写完整报告；复现命令；局限 | `day25.md`、`reports/baseline-v1.md`、`reports/week05.md` |

**本周验收**：报告里的每个数字都能在 `reports/baseline-raw.csv` 里找到来源；失败分析能落到具体 trace。

### Week 6（1/18–1/22）生产化与收尾

| Day | 日期 | 主题 | 阅读（60′） | 动手（90′） | 交付 |
|---|---|---|---|---|---|
| 26 | 1/18 一 | 在线评测与监控 | Anthropic「评测之外的信号」；Google 质量飞轮 | 设计采样 / 在线 judge / 漂移告警；mock 一页 dashboard | `day26.md`、`reports/monitoring.md` |
| 27 | 1/19 二 | 回归与防过拟合 | 回看 BetterBench 与自己的题库 | holdout 切分；回归集 v1；CI 门禁脚本（不过就红） | `day27.md`、`code/day27/gate.py` |
| 28 | 1/20 三 | 成本-质量-延迟 + 安全 | AI Agents That Matter 成本章节复读 | Pareto 图；10 条安全用例（越权/注入/隐私/拒答/破坏性操作） | `day28.md`、`reports/safety.md` |
| 29 | 1/21 四 | end-to-end 复跑 | 无新读 | 从零按 README 复跑；修所有断点；写 `scripts/repro.ps1` | `day29.md`、`scripts/repro.ps1` |
| 30 | 1/22 五 | 总复盘与作品集 | 回看 30 篇文档的 review 记录 | 30 天总结；按 review 分排序的重读清单；一页分享稿 | `day30.md`、`reports/final.md`、`docs/retro.md` |

**本周验收**：换一台机器，按 `repro.ps1` 能在 30 分钟内跑出与报告一致的数字。

## 3. 评审协议

### 3.1 六维 rubric（每项 1–5 分）

| 维度 | 看什么 |
|---|---|
| 事实准确性 | 数字、结论、引用是否可靠；有没有把博客观点当事实 |
| 完整性 | 是否覆盖当日目标；有没有「大概/可能」糊弄 |
| 可复现 | 命令、代码、数据是否齐全；换机器能否照做 |
| 论证质量 | 结论是否有证据；有没有跳步 |
| 自测题质量 | 是否检验理解；答案是否正确 |
| 表达 | 结构、术语一致性、空话多少 |

### 3.2 判定与打回

- **PASS**：无 blocker 且总分 ≥ 24/30。
- **REVISE**：有 blocker 或 < 24。
- blocker = 事实错误 / 结论无证据 / 命令跑不通 / 自测答案错 / 整段空话。
- 每天最多 2 轮；仍不过 → 记 `reports/open-issues.md`，次日 30 分钟补，不阻塞。

### 3.3 评审产出

`reviews/dayNN-codex.md`，含结论、总分、blocker、minor、事实核查、一句话总评。文档末尾的 Review 记录表同步更新。

评审人默认是 Codex。额度受限或桥不可用时，由 DSH 按同一套 rubric 代评，frontmatter 的 `reviewer` 如实写 `dsh`，事后可用 Codex 补第二意见。**评审人是谁不重要，每天被审一次才重要。**

## 4. 复习机制

- **D+1**：次日开头 10 分钟，重读「结论」+ 重做自测。
- **D+7**：每周一 20 分钟，重做上周任意 3 道自测题。
- **D+30**：Day 30 按 review 分数排序，生成重读清单。
- `docs/index.md` 记录每篇状态与分数，低分优先重读。

## 5. 降级方案

| 风险 | 降级做法 |
|---|---|
| 某天只有 1.5h | 只做「动手 + 文档」，阅读移到次日早晨；不算完成，标 `partial` |
| 没有 API key | 用公开样例、mock 模型、离线数据代替；文档里注明「未实跑」，不算 PASS |
| 基准跑不起来（Docker/环境） | 改读 harness 源码 + 手工分析 2 个 case，交付「如果我要跑，会怎么跑」的方案 |
| 桥没搭好 | 见 README 的兜底方案；reviewer 标 `dsh` 或 `manual`，桥好后补 Codex |
| 连续两天不达标 | 停一天，只做复盘，把欠账列成清单，第三天花 2h 集中补 |

## 6. 结束时的作品集

1. 一份能复跑的评测报告（`reports/final.md`），含数据集、代码、复现命令。
2. 一套 20 题的题库 + grader + harness。
3. 30 篇带评审记录的学习文档（这本身就是「持续学习能力」的证据）。
4. 一篇「我如何发现并修复评测器问题」的复盘（从 `reports/open-issues.md` 里挑）。
