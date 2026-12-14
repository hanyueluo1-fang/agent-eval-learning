# Week 6 · 能设计生产化方案，并完成终验（1/18–1/22）

> 本周目标、验收清单、日程都在这一页；日目标看每天的 `dayNN.md`。
> 周五同时是月目标终审日。

## 本周材料

[shared/materials/week6.md](../shared/materials/week6.md)

## 周目标

能把离线评测接进开发流程：在线监控、回归门禁、成本权衡、安全用例，并从零复跑整套东西。

## 本周必答三问

1. 离线评测测不到什么？
2. 怎么防止在评测集上过拟合？
3. 成本和质量的最优平衡点怎么找？

## 验收 checklist

- [ ] 监控方案：采样、在线 judge、漂移告警
- [ ] holdout + 回归集 + CI 门禁（红/绿各验证一次）
- [ ] 成本-质量 Pareto 图
- [ ] 10 条安全用例
- [ ] `repro.ps1` 在干净环境复跑成功

## 日程

| Day | 日期 | 主题 | 文档 |
|---|---|---|---|
| 26 | 1/18 一 | 在线评测与监控 | [day26](../days/day26/notes.md) |
| 27 | 1/19 二 | 回归与防过拟合 | [day27](../days/day27/notes.md) |
| 28 | 1/20 三 | 成本-质量-延迟与安全 | [day28](../days/day28/notes.md) |
| 29 | 1/21 四 | end-to-end 复跑 | [day29](../days/day29/notes.md) |
| 30 | 1/22 五 | 总复盘与终审 | [day30](../days/day30/notes.md) |

## 周报与终审

- 周报：[reports/weekly/week06.md](../shared/reports/weekly/week06.md)
- 终审清单：[PLAN.md](../../PLAN.md) §6
- 最终报告：[reports/final.md](../shared/reports/final.md)

## 状态

- 验收：⬜
- 平均分：—
- 未关闭 blocker：—
