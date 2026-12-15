---
day: 01
date: 2026-12-15
week: 1
title: 评测的解剖
status: planned
---

# Day 01 计划 · 评测的解剖

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：能定义 task/trial/grader/transcript/outcome/harness 并各配一个自己项目的例子；能写 pass^k 公式并解释 k↑ 为何下降
- **证据**：术语表 12 条齐全；`passk.py` 与手算 3 组数一致

## 今日材料

**必读 60′**

- [Anthropic: Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents) — 读 Introduction、The structure of an evaluation、Types of graders、How to think about non-determinism。重点记六个定义：task / trial / grader / transcript / outcome / harness。
- 同一篇的 YAML 示例（搜 `graders:`）——看一个任务怎么同时挂 5 类 grader。

**选读 20′**

- [中文导读（本仓，15 分钟）](../../shared/notes/anthropic-evals-guide.md) — 先看这个再读原文，知道哪几节值得精读。
- [社区全文翻译](https://github.com/oneRede/harness-engineering/blob/ab1fe65e56e20a770a4dcf27cb9cabc25ae08b73/works/anthropic-demystifying-evals-translation.md) — 人工翻译，可对照读。
- [Datawhale《从零开始构建智能体》第 12 章](https://github.com/datawhalechina/hello-agents) — 中文框架，快速对照术语。

**动手材料**

- Python `math.comb`（算 C(n,k)）；纸笔手算 3 组 pass^k。
- [notes/glossary.md](../../shared/notes/glossary.md) 模板（12 条）。

**带着这 3 个问题读**

1. transcript 和 outcome 的区别，用你自己的项目各举一例。
2. 三类 grader 各自最容易错在哪？
3. 为什么 k 增大时 pass^k 下降、pass@k 上升？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 Anthropic 全文；填术语表；写 `passk.py` | 90′ | ⬜ |
| 可延后 | Google 白皮书前 1/3 | 20′ | ⬜ |

## 前置检查

- [ ] 昨天的 `open-issues` 已处理（或已决定顺延）
- [ ] 材料 / API / 环境就绪
- [ ] 知道今天的「证据」长什么样
- [ ] 昨天的自测已重做

## 时间盒

| 时段 | 时长 | 内容 |
|---|---|---|
| 复习 | 10′ | 昨日结论 + 自测 |
| 阅读 | 60′ | 今日材料「必读」 |
| 动手 | 90′ | 今日材料「动手材料」 |
| 写笔记 | 30′ | 自由记录 |
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 1` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
