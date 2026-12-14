# Week 4 · 能出题、能写 grader、能搭 harness（1/4–1/8）

> 本周目标、验收清单、日程都在这一页；日目标看每天的 `dayNN.md`。

## 本周材料

[shared/materials/week4.md](../shared/materials/week4.md)

## 周目标

把 Week 1 的评测规格变成可运行的东西：20 题题库、3 类 grader、一个 user simulator、一条能跑完的命令。

## 本周必答三问

1. 一道好题的标准是什么？怎么判断它有歧义？
2. 三类 grader 各自会怎么错？
3. judge 和人工不一致时，改 judge 还是改 rubric？

## 验收 checklist

- [ ] 20 题五要素齐全，两人独立判定一致率 ≥ 90%
- [ ] 3 类断言 + 单测 + 3 个故意写错的例子（证明会红）
- [ ] judge 与人工 kappa ≥ 0.6，且记录改 rubric 的过程
- [ ] harness 一条命令跑完 20 题，trace 落盘
- [ ] user simulator 能跑 3 个多轮 case

## 日程

| Day | 日期 | 主题 | 文档 |
|---|---|---|---|
| 16 | 1/4 一 | 题库设计 | [day16](../days/day16/notes.md) |
| 17 | 1/5 二 | 代码 grader | [day17](../days/day17/notes.md) |
| 18 | 1/6 三 | LLM judge 与校准 | [day18](../days/day18/notes.md) |
| 19 | 1/7 四 | harness | [day19](../days/day19/notes.md) |
| 20 | 1/8 五 | 多轮与用户模拟 | [day20](../days/day20/notes.md) |

## 周报

周五写：[reports/weekly/week04.md](../shared/reports/weekly/week04.md)

## 状态

- 验收：⬜
- 平均分：—
- 未关闭 blocker：—
