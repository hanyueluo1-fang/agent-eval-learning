# Agent 评测学习仓

> 个人 agent 学习过程记录。
> 30 个工作日，每天 3 小时，每天一篇可评审的学习文档，每篇都过一遍 Codex review。
> 目标不是"读完"，是攒出一套能复跑、能指导决策的评测能力。

## 这个仓库是什么

- 一个 **30 天、只排工作日** 的学习计划（[PLAN.md](PLAN.md)）：月目标 → 6 个周目标 → 30 个日目标，日计划可调，周验收不降。
- 每天一份 **结构化学习文档**（`docs/weekN/dayNN.md`），带自测题和 review 记录。
- 每天一份 **可运行产出**（代码、数据、图表），不是纯笔记。
- 一套 **评审协议**：文档写完 → Codex 评审 → 改到 PASS → 才算完成。

## 不是什么

- 不是资料收藏夹。文档里必须有自己的实验、自己的数字、自己的结论。
- 不是项目代码仓。这里只放学习产物；真实项目改动在各自的项目仓里做。

## 目录

```
docs/
  index.md            总进度：周验收 + 30 天日进度
  weekN/
    _week.md          周目标、必答三问、验收 checklist、本周日程
    dayNN.md          日目标、证据、动手记录、自测、review 记录
code/
  dayNN/              当日实验代码
  lib/                跨天复用（grader、harness 公共件）
data/
  tasks/              题库（core / extended）
  raw/                跑分原始数据
  samples/            公开样例、手工摘录
reports/
  weekly/             周报 week01..week06
  open-issues.md      未关闭问题
  benchmark-matrix.md 8 基准选型矩阵
  failure-analysis.md 失败分析
  baseline-v1.md      第一份 baseline 报告
  final.md            最终报告
reviews/
  dayNN-codex.md      评审结果（DSH 代评时同名，frontmatter 标 reviewer）
  requests/           评审请求（脚本生成）
notes/                术语表、检查清单等长期笔记
templates/            每日文档、评审请求、周报模板
scripts/              new_day.ps1 / review_doc.ps1 / repro.ps1
```

**三条组织规则**：

1. **时间线用「周 / 天」**：`docs/weekN/` 是唯一按周分组的目录；天是**文件**（`dayNN.md`），不是目录。一天一份文档，路径稳定，脚本和链接不会碎。
2. **产物线用「类型」**：`code/` 按天分目录（保留每日实验）；`data/` 按用途分（题库跨天复用，不按天切）；`reports/` 按报告分；`reviews/` 一天一份。
3. **周和天不重复嵌套**：不搞 `weeks/w1/days/d01/code/` 这种三层，否则 D17 的 grader 被 D19 的 harness 引用时，import 路径会变成一长串时间目录。跨天复用的东西统一进 `code/lib/`。

## 每天怎么跑（3 小时）

| 时间 | 动作 | 要点 |
|---|---|---|
| 0:00–0:10 | 复习昨天 | 重读昨天文档的「结论」+ 做一遍自测 3 题 |
| 0:10–1:10 | 阅读 | 带着 3 个问题读，边读边记「原来以为 / 现在知道」 |
| 1:10–2:40 | 动手 | 写代码、跑数、做表；必须留下可复现的命令 |
| 2:40–3:00 | 写文档 | 套 `templates/daily.md`，七段写满 |
| 3:00–3:10 | 提评审 | `scripts/review_doc.ps1 -Day NN`，等 Codex 出结论 |

## 完成定义（DoD）

一天的文档同时满足三条才算完成：

1. `status: reviewed`（Codex 结论 PASS，且 blocker 全部关闭）；
2. 文档里的命令/代码，**换一台机器照着做能跑通**；
3. 自测 3 题有答案，且答案在 `<details>` 里（先自测再看）。

## Codex 评审协议

### 为什么让 Codex 评

自己写自己评，会漏掉三类问题：事实错误、结论没有证据、命令根本跑不通。换一个模型当"审稿人"，能把这些逼出来；而且评审记录本身就是复习材料。

### 评审怎么跑

`scripts/review_doc.ps1` 自动选路径：

- 桥目录存在 `dispatch.py` → 走桥（`E:\life_agent\codex-bridge`，可用 `-Bridge` 改）；
- 否则 → 直连本机 `codex exec -C <repo> -s workspace-write`。

每天一条命令：

```powershell
.\scripts\review_doc.ps1 -Day 1
```

**当前状态（2026-12-14）**：codex CLI 可启动，但账号额度要到 **12/19 12:02** 才恢复；恢复前脚本会失败并给出兜底提示。兜底顺序：

- DSH 按同一 rubric 代评，`reviewer: dsh`（推荐，当天就能闭环）；
- 把文档贴给任意第二个模型，用 `templates/review-request.md` 的 rubric；
- 额度恢复后重跑同一条命令，Codex 的结论覆盖或追加到 `reviews/dayNN-codex.md`。

### 判定规则

- 六个维度各 1–5 分：事实准确性、完整性、可复现、论证质量、自测题质量、表达。
- **PASS**：无 blocker 且总分 ≥ 24/30。
- **REVISE**：有 blocker 或总分 < 24。
- blocker = 事实错误 / 结论无证据 / 命令跑不通 / 自测答案错 / 通篇空话。
- 每天最多打回 2 轮；仍不过就记进 `reports/open-issues.md`，次日花 30 分钟补，不阻塞进度。

## 复习机制

- **D+1**：第二天开头 10 分钟，重读昨日「结论 + 自测」。
- **D+7**：每周一开头 20 分钟，重做上周任意 3 道自测题。
- **D+30**：Day 30 按 review 分数排序，生成「重读清单」。
- `docs/index.md` 里记每篇的评分，分数低的优先重读。

## 环境

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

`inspect-ai`、`deepeval` 到 Week 4 才真正用到，Week 1–3 用标准库 + `httpx` 就够。

## Git 规范

- 一天一个 commit，信息格式：`day01: 评测的解剖`。
- 只提交文档、代码、小数据；`.venv/`、大文件、密钥不进 git。
- 不 push 到别人的仓库；远程仓库由你自己建（本仓目前只有本地历史）。

## 进度

- 计划：[PLAN.md](PLAN.md)
- 进度表：[docs/index.md](docs/index.md)
- 未关闭问题：[reports/open-issues.md](reports/open-issues.md)
