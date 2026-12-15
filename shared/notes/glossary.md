# 术语表

> 规则：每条必须配一个「我的项目里的对应物」，否则不算写完。
> 这份表会被反复引用，Day 1 填完，之后每天可补充。

| # | 术语 | 英文 | 定义（自己的话） | 我的项目里的对应物 |
|---|---|---|---|---|
| 1 | 任务 | task | 给定输入、初始状态和成功条件的一次测试 | `tests/agent_eval/question_bank.json` 里的 Q1–Q8 / M1–M5 每个判定单元 |
| 2 | 试次 | trial | 从初始状态完整尝试一次 | 同一题 `repeat 3` 的其中一次运行 |
| 3 | 评分器 | grader | 依据证据逐项检查的评分逻辑 | 五关判定（工具 / 参数 / 事实 / 干净 / 稳定）的每条断言 |
| 4 | 轨迹 | transcript / trace | 记录可观察的交互与最终答复的完整过程 | `RecordingLLMClient` 记录的每轮工具调用链 |
| 5 | 终态 | outcome | 执行结束后的实际环境状态 | 真库事实校验结果 + MySQL 里实际写入的状态 |
| 6 | 评测 harness | evaluation harness | 准备环境、调度试次并汇总得分的评测基础设施 | `scripts/agent_eval.py` + `tests/agent_eval/` |
| 7 | Agent 脚手架 | agent harness / scaffold | 组织模型与工具之间交互的 Agent 运行框架 | `app/agent/runner.py` 的 Agent Loop |
| 8 | 评测套件 | evaluation suite | 围绕同一目标的一组任务 | 17 个判定单元的整套题库 |
| 9 | 能力评测 | capability eval | 衡量现在能攻克哪些难题的评测，初期通过率可低 | Q9–Q15 扩展对抗集 |
| 10 | 回归评测 | regression eval | 衡量原来会做的任务是否仍稳定的评测，期望接近全过 | Q1–Q8 核心回归集 |
| 11 | 至少一次通过 | pass@k | 同一题独立运行 k 次，至少成功一次 | 同一题 `repeat 3` 至少过一次 |
| 12 | 每次都要通过 | pass^k | 同一题独立运行 k 次，每次都要成功 | 同一题 `repeat 3` 三次全过 |
