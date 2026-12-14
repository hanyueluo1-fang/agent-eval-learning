---
day: 19
date: 2027-01-07
week: 4
title: harness
status: planned
---

# Day 19 计划 · harness

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：一条命令跑完题库并落 trace；处理超时/重试
- **证据**：`run_eval.py` + 输出 JSON

## 今日材料

**必读 60′**

- [Inspect AI 文档](https://inspect.aisi.org.uk/) — 读 Tasks / Solvers / Scorers 三章，跑一个最小示例。

**选读 20′**

- [Inspect 的 agent 示例](https://inspect.aisi.org.uk/agents.html)（若无此页，从文档目录找 agent 相关章节）。
- [HAL Harness](https://github.com/princeton-pli/hal-harness) — 看它怎么统一多基准。

**动手材料**

- 一条命令跑 3 题，trace 落 JSON。
- 加超时、重试、并发上限。
- 记录一次失败重试的日志。

**带着这 3 个问题读**

1. Task / Solver / Scorer 各自负责什么？
2. trace 里至少要存哪些字段，才能事后复盘？
3. 超时和重试会不会掩盖真实失败？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 Inspect；接 harness | 90′ | ⬜ |
| 可延后 | 并发优化 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 19` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
