---
day: 11
date: 2026-12-29
week: 3
title: SWE-bench
status: planned
---

# Day 11 计划 · SWE-bench

> 笔记：[notes.md](notes.md)。计划可按昨天的情况调整，周验收不降。

## 今日目标

- **结束后能做到**：解释 fail-to-pass / pass-to-pass；手工判断一个 patch 是否通过
- **证据**：1 个 instance 的完整分析

## 今日材料

**必读 60′**

- [SWE-bench 论文](https://arxiv.org/abs/2310.06770) — 读任务构造（issue → patch）、评测协议（fail-to-pass / pass-to-pass）、结果。
- [SWE-bench 代码](https://github.com/swe-bench/SWE-bench) 的 `swebench/harness/` — 找到跑测试、判通过的那段。

**选读 20′**

- [SWE-bench Verified 说明](https://www.swebench.com/verified.html) — 500 题子集怎么来的。
- [thinkingai：10 篇 Agent 评测论文](https://www.thinkingai.cn/blog/agent-evaluation-papers/) — 中文选读清单。

**动手材料**

- 挑 1 个 instance，手工推演：原测试为什么红、patch 改了哪、改完为什么绿。
- 写 300 字「为什么编码基准最先成熟」。

**带着这 3 个问题读**

1. fail-to-pass 和 pass-to-pass 分别防什么？
2. 测试通过 = 任务完成吗？还有什么没覆盖？
3. 为什么编码任务比客服任务容易自动判定？

## 任务

| 优先级 | 任务 | 时间盒 | 状态 |
|---|---|---|---|
| 核心 | 读论文；读 harness；分析 | 90′ | ⬜ |
| 可延后 | 真跑 SWE-bench | 20′ | ⬜ |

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
| 评审 | 10′ | `shared\scripts\review_doc.ps1 -Day 11` |

## 调整记录

- 从昨天调整了什么：
- 为什么：
- 砍掉了哪个「可延后」：

## 收尾

- 实际完成：
- 未完成及原因：
- 移到明天：
