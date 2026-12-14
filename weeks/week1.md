# Week 1 · 能解剖一次评测（12/14–12/18）

> 本周目标、验收清单、日程都在这一页；日目标看每天的 `dayNN.md`。
> 周验收不过，不进入下周新内容（最多占用周一 1 天补）。

## 本周材料

[shared/materials/week1.md](../shared/materials/week1.md)

## 周目标

给定任意一个 Agent 评测方案，能拆出它的任务、试次、评分器、轨迹、终态，并判断它的非确定性处理是否合格。

## 本周必答三问

1. 一次评测由哪些对象组成？各自的作用是什么？
2. 什么该用代码判，什么必须用模型判，什么只能人来判？
3. 为什么「跑一次通过」不能说明问题？

## 验收 checklist

- [ ] 不看资料画出评测栈（数据 → 任务 → harness → 轨迹/终态 → grader → 统计 → 决策）
- [ ] 给自己靶子写出 8 条 grader，其中 ≥3 条可执行
- [ ] 能解释 pass@k 与 pass^k 的差异，并各举一个适用场景
- [ ] 能算出一次评测的 token / 金额 / 时间成本
- [ ] `eval-spec.md` v1 完成，含成功标准、评分器、数据来源、阈值

## 日程

| Day | 日期 | 主题 | 文档 |
|---|---|---|---|
| 1 | 12/14 一 | 评测的解剖 | [day01](../days/day01/notes.md) |
| 2 | 12/15 二 | 三类 grader 与两类评测 | [day02](../days/day02/notes.md) |
| 3 | 12/16 三 | 非确定性：pass@k 与 pass^k | [day03](../days/day03/notes.md) |
| 4 | 12/17 四 | 成本与基准批判 | [day04](../days/day04/notes.md) |
| 5 | 12/18 五 | 周验收与复盘 | [day05](../days/day05/notes.md) |

## 周报

周五写：[reports/weekly/week01.md](../shared/reports/weekly/week01.md)

## 状态

- 验收：⬜
- 平均分：—
- 未关闭 blocker：—
