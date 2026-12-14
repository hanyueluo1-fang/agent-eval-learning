---
day: 17
date: 2027-01-05
week: 4
title: 代码 grader
status: planned
---

# Day 17 计划 · 代码 grader

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：写终态/工具/格式三类断言；证明 grader 会红
- **证据**：3 类 grader + 3 个错例 + 单测

## 今日材料

**必读 60′**

- [DeepEval 指标总览](https://deepeval.com/docs/metrics-introduction) — 读 agentic metrics：task completion、tool correctness、argument correctness。
- [DeepEval Agent 快速开始](https://deepeval.com/docs/getting-started-agents) — 看它怎么接一个 agent。

**选读 20′**

- Anthropic 同文的 grader 示例（YAML 里的 `tool_calls` / `state_check`）。

**动手材料**

- 三类断言：终态（DB/文件/API）、工具调用（名字+参数）、格式（字段/长度）。
- 每条断言配单测。
- 故意造 3 个错例，证明 grader 会红。

**带着这 3 个问题读**

1. 断言写得太严会误伤什么？
2. 工具参数怎么判「等价」而不是「一模一样」？
3. 代码 grader 的盲区在哪？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 DeepEval；写 grader | 90′ | ⬜ |
| 可延后 | 参数断言全覆盖 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 17` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
