# Agent 评测学习仓

> 个人 agent 学习过程记录。
> 30 个工作日，每天 3 小时，每天一份计划 + 一份笔记，每份笔记一遍评审（只评内容，不评格式）。

**Anthropic 官方资料架构图**　[打开交互版](https://raw.githack.com/hanyueluo1-fang/agent-eval-learning/main/shared/anthropic-atlas.html) · [预览总图](shared/anthropic-atlas.png) · [精选学习路线](shared/notes/anthropic-resources.md)

用浏览器打开交互版 HTML，可离线浏览目录、搜索、筛选中文链接和导出 CSV。若在 GitHub 阅读，请先下载 HTML。点击「Agent 评测」可同时找课程、文档、工程文章和示例代码。

2026-12-15 公开索引快照含 5,328 条主图索引和 2,160 条附录索引。课程首页与各课时分开计数，公开目录以外的内容可能未收录。完整口径和来源见图内「收录范围与来源」。

## 这个仓库是什么

- 一个 **30 天、只排工作日** 的学习计划（[PLAN.md](PLAN.md)）：月目标 → 6 个周目标 → 30 个日目标。
- 每天一个目录：`days/dayNN/` 里放**当天的计划**（`plan.md`）、**当天的产出**（`notes.md`）、当天代码和产物。
- 一套评审协议：产出写完 → 评审 → 改到 PASS → 才算完成。

## 目标层级

```
月目标 M（PLAN.md §1，6 条）
  └─ 周目标 W1..W6（weeks/weekN.md，周五验收）
       └─ 日目标 D1..D30（days/dayNN/plan.md，当天可调）
```

日目标可以换顺序、砍范围、顺延；**周验收 checklist 不降，月目标不达成就没结束**。

## 目录

```
days/
  dayNN/
    plan.md          当天计划：目标、证据、任务、时间盒、调整记录
    notes.md        当天笔记：读书笔记 / 实验笔记（评审对象）
    code/            当天实验代码
    artifacts/       当天的图、小数据、截图

weeks/
  week1.md..week6.md 周目标：必答三问、验收 checklist、日程

shared/
  data/
    tasks/           题库
    raw/             跑分原始数据
    samples/         公开样例
  code/
    lib/             跨天复用（grader、harness 公共件）
  reports/
    weekly/          周报
    open-issues.md   未关闭问题
    benchmark-matrix.md / baseline-v1.md / final.md ...
  reviews/
    dayNN-codex.md   评审结果
    requests/        评审请求（脚本生成）
  notes/             术语表、中文导读、检查清单
  templates/         计划 / 笔记 / 评审 / 周报模板
  scripts/           new_day.ps1 / review_doc.ps1 / repro.ps1

PLAN.md              月目标 + 规则（唯一计划源）
PROGRESS.md          周验收 + 30 天日进度
```

**四条组织规则**：

1. **一天的东西放一起**：`plan.md`（早上写）、`notes.md`（晚上写）、`code/`、`artifacts/`。打开一个目录就是完整的一天。
2. **不属于某一天的东西进 `shared/`**：题库、复用代码、报告、评审、模板、脚本。避免把题库埋进 D16 的文件夹。
3. **周是页面不是目录**：`weeks/weekN.md` 承载周目标和验收，日程链接到 `days/`。
4. **第二次复用就提升**：当天代码先放 `days/dayNN/code/`；第二天还要用，就提升到 `shared/code/lib/`，并在当天 notes 里记一笔。

## 每天怎么跑（3 小时）

| 时间 | 动作 | 要点 |
|---|---|---|
| 0:00–0:10 | 复习昨天 | 重读昨天「结论」+ 重做自测 3 题 |
| 0:10–1:10 | 阅读 | 带着 3 个问题读，记「原来以为 / 现在知道」 |
| 1:10–2:40 | 动手 | 写代码、跑数、做表；命令原样贴进 notes |
| 2:40–3:00 | 写笔记 | 读书笔记或实验笔记，写不动的小节直接删 |
| 3:00–3:10 | 提评审 | `.\shared\scripts\review_doc.ps1 -Day NN` |

## 完成定义（DoD）

一天的产出同时满足三条才算完成：

1. `notes.md` 的 `status: reviewed`（评审 PASS，blocker 全关）；
2. `plan.md` 的「收尾」写清楚：实际完成 / 未完成原因 / 移到明天；
3. 文档里的命令换一台机器照着做能跑通。

## 评审协议

`.\shared\scripts\review_doc.ps1 -Day N` 自动选路径：有桥走桥，没桥直连 `codex exec`。

- 五维 rubric：事实准确性、内容充实度、可复现、论证质量、表达，各 1–5 分。
- PASS：无 blocker 且总分 ≥ 20/25；否则 REVISE。格式、结构、篇幅不在评审范围。
- 每天最多 2 轮；仍不过记 `shared/reports/open-issues.md`，次日 30 分钟补。
- 评审人默认 Codex；额度受限时 DSH 代评，`reviewer` 如实填写。
- 当前状态（2026-12-14）：Codex 额度 **12/19 12:02** 恢复，恢复前用 DSH 代评。

## 复习机制

- **D+1**：次日开头 10 分钟，重读「结论」+ 重做自测。
- **D+7**：每周一 20 分钟，重做上周任意 3 题。
- **D+30**：Day 30 按 review 分数排序，生成重读清单。
- `PROGRESS.md` 记每篇状态与分数，低分优先重读。

## 环境

```powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

`inspect-ai`、`deepeval` 到 Week 4 才真正用到，Week 1–3 用标准库 + `httpx` 就够。

## Git 规范

- 一天一个 commit，格式：`day01: 评测的解剖`。
- 只提交文档、代码、小数据；`.venv/`、大文件、密钥不进 git。
- 不 push 到别人的仓库；远程仓库由你自己建。

## 进度

- 计划：[PLAN.md](PLAN.md)
- 进度：[PROGRESS.md](PROGRESS.md)
- 未关闭问题：[shared/reports/open-issues.md](shared/reports/open-issues.md)
