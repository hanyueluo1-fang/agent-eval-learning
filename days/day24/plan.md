---
day: 24
date: 2027-01-15
week: 5
title: 修一版
status: planned
---

# Day 24 计划 · 修一版

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：提出可检验的修改假设；用 CI 判断改动是否显著
- **证据**：前后对比表

## 今日材料

**必读 60′**

- [Anthropic: Writing effective tools for agents](https://www.anthropic.com/engineering/writing-tools-for-agents) — 工具描述怎么影响调用正确率。
- [Anthropic: Building effective agents](https://www.anthropic.com/engineering/building-effective-agents) — 按失败类型选改法。

**选读 20′**

- 你靶子框架的 prompt / tool 文档。

**动手材料**

- 写 1–2 条可检验的修改假设（「把 X 改成 Y，Z 类失败应下降」）。
- 只改这两处，重跑，对比 CI。
- 记录：改了什么、预期、实际、是否显著。

**带着这 3 个问题读**

1. 工具描述里哪类信息最能减少选错？
2. 什么时候该改评测而不是改 Agent？
3. 改动的效果小于 CI 宽度，说明什么？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 改 1–2 处；重跑 | 90′ | ⬜ |
| 可延后 | 更多改动 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 24` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
