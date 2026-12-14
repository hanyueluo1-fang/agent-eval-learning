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
docs/           每日学习文档（week1..week6）
  index.md      30 天进度表：状态、评分、链接
notes/          术语表、清单等长期复用的笔记
code/           每日实验代码（dayNN/）
data/           题库、样例、跑分原始数据（大文件不进 git）
reports/        周报、半月复盘、最终报告
reviews/        Codex 评审输出（dayNN-codex.md）与请求（requests/）
templates/      每日文档、评审请求、周报模板
scripts/        new_day.ps1 / review_doc.ps1 / repro.ps1
```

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
