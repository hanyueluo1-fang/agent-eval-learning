---
day: 01
date: 2026-12-14
week: 1
title: 评测的解剖
status: planned
---

# Day 01 计划 · 评测的解剖

> 产出文档：[notes.md](notes.md)。计划可以按昨天的情况调整，周验收标准不降。

## 今日目标（来自 PLAN）

- **结束后能做到**：用自己的话定义 task / trial / grader / transcript / outcome / harness 六个对象，并各配一个自己项目的例子；写出 `pass^k` 公式，解释 k 增大时它为什么下降。
- **证据**：`shared/notes/glossary.md` 12 条齐全（每条含「我的项目里的对应物」）；`code/passk.py` 的输出与手算 3 组数一致。

## 今日材料

> 见 [shared/materials/week1.md](../../shared/materials/week1.md) 的 Day 1 一节。

- 必读（60′）：[Anthropic: Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents) — Introduction / The structure of an evaluation / Types of graders / Non-determinism
- 选读（20′）：[中文导读](shared/materials/zh/day01-anthropic-evals.md)（15 分钟）→ [Datawhale 第 12 章](https://github.com/datawhalechina/hello-agents)
- 动手材料：`shared/notes/glossary.md` 12 条 + `math.comb` 手算 pass^k

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 通读 Anthropic《Demystifying evals for AI agents》 | 60′ | ⬜ |
| 核心 | 填 12 条术语卡 | 30′ | ⬜ |
| 核心 | 写 `passk.py`（20 行内），验证 3 组手算 | 40′ | ⬜ |
| 可延后 | Google《Agent Quality》前 1/3 | 20′ | ⬜ |

## 前置检查

- [ ] 昨天的 `open-issues` 已处理（Day 1 无）
- [ ] Python 3.10+ 可用；venv 已建（`python -m venv .venv`）
- [ ] 知道今天的「证据」长什么样：12 条卡 + 一个能跑的公式脚本
- [ ] 昨天的自测 3 题已重做（Day 1 无）

## 时间盒

| 时段 | 时长 | 内容 |
|---|---|---|
| 复习 | 10′ | 无（第一天），改成写「我为什么学评测」三句话 |
| 阅读 | 60′ | Anthropic 全文 |
| 动手 | 90′ | 术语表 + `passk.py` |
| 写笔记 | 30′ | `notes.md` 自由记录，不限格式 |
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 1` |

## 调整记录

- 从昨天调整了什么：无（第一天）
- 为什么：—
- 砍掉了哪个「可延后」：待定

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
