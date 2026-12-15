---
day: 12
date: 2026-12-30
week: 3
title: Terminal-Bench 与 BFCL
status: planned
---

# Day 12 计划 · Terminal-Bench 与 BFCL

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：说出 BFCL 四类任务；跑 10 条并解释错误类型
- **证据**：跑分记录 + 错误分类

## 今日材料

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

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 tbench/BFCL；跑 10 条 | 90′ | ⬜ |
| 可延后 | Terminal-Bench 实跑 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 12` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
