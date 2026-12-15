---
day: 26
date: 2027-01-19
week: 6
title: 在线评测与监控
status: planned
---

# Day 26 计划 · 在线评测与监控

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：设计采样/在线 judge/漂移告警；区分离线与在线的盲区
- **证据**：`monitoring.md` + mock dashboard

## 今日材料

**必读 60′**

- Anthropic 同文「How evals fit with other methods for a holistic understanding」一节 — 五种信号的分工与盲区。
- [Google《Agent Quality》白皮书](https://github.com/Vasu-uu/5-Day-AI-Agents-Intensive-Course-Whitepaper) — 读可观测性（日志/追踪/指标）与质量飞轮。

**选读 20′**

- [阿里云《AI Agent 手册》第 22 章](https://aliyun.github.io/ai-agent-handbook/optimization/chapter-22.html) — 中文，bad case → 评估 → 优化的闭环。

**动手材料**

- 监控方案一页：采什么、怎么采样、在线 judge 判什么、漂移怎么告警、谁来看。
- mock 一页 dashboard（哪怕手画）。

**带着这 3 个问题读**

1. 离线评测测不到什么？
2. 在线 judge 的延迟和成本怎么控制？
3. 什么指标变了说明「分布漂移」而不是「模型变差」？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读组合方法；设计 | 90′ | ⬜ |
| 可延后 | 真接 Langfuse | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 26` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
