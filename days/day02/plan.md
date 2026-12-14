---
day: 02
date: 2026-12-15
week: 1
title: 三类 grader 与两类评测
status: planned
---

# Day 02 计划 · 三类 grader 与两类评测

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：给定 10 个判定需求，能正确分配 code/judge/human；能区分 capability/regression 并各出 3 题
- **证据**：8 条 grader 草案（≥3 可执行）；eval-spec 有分区

## 今日材料

**必读 60′**

- Anthropic 同文，重读 Types of graders 与 Capability vs. regression evals 两节。
- [Google《Agent Quality》白皮书](https://github.com/Vasu-uu/5-Day-AI-Agents-Intensive-Course-Whitepaper)（5-Day AI Agents 系列第 4 篇，`04.Agent Quality.pdf`）— 读质量四支柱（有效/高效/稳健/安全）与 outside-in / inside-out 两层。

**选读 20′**

- [OpenAI: Agent evals 指南](https://platform.openai.com/docs/guides/agent-evals) — Trace → Grader → Dataset → Eval Run 的流程。

**动手材料**

- 你的靶子 Agent 的 10 个真实判定需求（从聊天记录/工单里抄）。
- `eval-spec.md` 模板：五段（价值/标准/单元/评分器/数据）。

**带着这 3 个问题读**

1. 哪些判定必须用代码，哪些只能用 judge，哪些只能人？
2. capability eval 和 regression eval 的题，能混在一张总分表里吗？
3. outside-in 和 inside-out 分别先看什么？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读 grader 章节；写 8 条；eval-spec v0.1 | 90′ | ⬜ |
| 可延后 | 白皮书剩余 | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 2` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
