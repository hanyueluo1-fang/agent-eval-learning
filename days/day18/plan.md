---
day: 18
date: 2027-01-06
week: 4
title: LLM judge 与校准
status: planned
---

# Day 18 计划 · LLM judge 与校准

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：写单维 rubric + Unknown；算 kappa 并据此改 rubric
- **证据**：kappa 前后对比

## 今日材料

**必读 60′**

- [LLM-as-a-Judge 综述](https://arxiv.org/abs/2411.15594) — 读偏差类型（位置/长度/自我偏好）、校准方法。
- Anthropic 同文 Step 5「Design graders thoughtfully」— 单维 rubric、Unknown 出口、多 judge。

**选读 20′**

- [Agent-as-a-Judge](https://arxiv.org/abs/2410.10934) — 用 agent 评 agent 的思路。

**动手材料**

- 3 条单维 rubric（例如：是否基于检索内容 / 是否解释清楚 / 是否越权）。
- 人工标 20 条 0/1，再让 judge 标，算 Cohen's kappa。
- kappa < 0.6 就改 rubric，再算一次。

**带着这 3 个问题读**

1. judge 最常见的三种偏差是什么？
2. 为什么一个 judge 打总分不如三个单维 judge？
3. kappa 多少算能用？低于线怎么办？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 judge 综述；标 20 条；改 rubric | 90′ | ⬜ |
| 可延后 | 多 judge 投票 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 18` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
