# 《Demystifying evals for AI agents》中文导读

> 原文：[Demystifying evals for AI agents](https://www.anthropic.com/engineering/demystifying-evals-for-ai-agents)（Anthropic，2026-01）
> 这份导读不是翻译，是地图：15 分钟看完，知道原文哪几节值得精读、哪几节可以跳。
> 读法建议：先看导读 → 读原文的「评测的结构 / 三类 grader / 非确定性 / 八步法」→ 其余按需查。

## 一、这篇文章在讲什么

一句话：**Agent 的评测不是「给最终回答打分」，而是一套把产品目标变成可执行测试、把运行轨迹变成证据、把统计结果变成发布决策的工程系统。**

它解决三个现实问题：

1. 没有评测时，团队只能等用户投诉，修一个坏一个（reactive loop）。
2. 新模型发布时，没评测的团队要花几周试，有评测的几天就能决定换不换。
3. 评测能顺带产出基线：延迟、token、成本、错误率，都能在同一批题上长期跟踪。

## 二、结构地图

| 原文小节 | 值不值得精读 | 读的时候抓什么 |
|---|---|---|
| Introduction | 跳读 | 为什么 Agent 比单轮 LLM 难评 |
| The structure of an evaluation | 精读 | 六个定义 |
| Why build evaluations | 跳读 | 三个收益 |
| How to evaluate AI agents | 精读 | 三类 grader + 四类 Agent |
| Non-determinism | 精读 | pass@k vs pass^k |
| Going from zero to one | 精读 | 八步法，尤其 Step 0–5 |
| How evals fit with other methods | 选读 | 五种信号的分工 |
| 案例（Descript / Bolt / Qodo / CORE-Bench） | 选读 | 真实踩坑 |

## 三、六个必须记住的定义

- **task**：一道题，有输入和成功判据。
- **trial**：同一道题的一次运行。模型有随机性，所以要跑多次。
- **grader**：评分逻辑。一道题可以挂多个 grader，每个 grader 含多条 assertion。
- **transcript（trace / trajectory）**：一次运行的完整记录，含输出、工具调用、推理、中间结果。
- **outcome**：运行结束后的环境终态。Agent 说「已预订」不算数，数据库里有没有这条订单才算。
- **evaluation harness**：跑评测的基础设施，负责给指令和工具、并发跑、记录、评分、汇总。
- 附带两个：**agent harness（scaffold）** 是被测的 Agent 运行时；评「一个 Agent」其实是在评「模型 + 脚手架」。

## 四、三类 grader

| 类型 | 典型手段 | 强项 | 弱项 |
|---|---|---|---|
| 代码型 | 字符串/正则、单测、静态分析、状态断言、工具调用检查、轮数/token 统计 | 快、便宜、客观、可复现 | 对合法变体太脆，容易误伤 |
| 模型型 | rubric 打分、自然语言断言、成对比较、多 judge 投票 | 灵活、能评开放输出 | 不稳定、要校准、有偏差 |
| 人工 | 专家评审、抽检、A/B | 金标准 | 贵、慢、难规模化 |

原文的取舍顺序：**能确定性判分就用代码；开放/主观才用模型；模型必须和人工对齐；人工只在关键处用。**

## 五、capability 评测 vs regression 评测

- **capability（能力）评测**：选 Agent 现在做不好的题，通过率应该低，用来找提升空间。
- **regression（回归）评测**：要求接近 100%，防止改一处坏一处。
- 两者不能混在一张总分表里看。能力评测分数涨到很高后，可以「毕业」成回归集。

## 六、四类 Agent 的评测要点

| 类型 | 代表基准 | 判什么 |
|---|---|---|
| 编码 | SWE-bench Verified、Terminal-Bench | 先判结果（测试过不过），再判轨迹（代码质量、工具用法） |
| 对话/客服 | τ-bench、τ²-bench | 终态（DB 状态）+ 必要工具调用 + 轮数 + 语气 rubric |
| 研究/检索 | BrowseComp | groundedness、覆盖度、来源质量；开放题要人工校准 rubric |
| 电脑操作 | WebArena、OSWorld | 页面/URL 状态 + 后端数据 + 文件系统等 artifact |

## 七、非确定性：两个指标

- **pass@k**：k 次里至少成功一次的概率，随 k 上升。适合「多试几次能出好结果」。
- **pass^k**：k 次全部成功的概率，随 k 下降。适合「每次都必须稳」。
- 例子：单次成功率 75%，跑 3 次全过的概率约 42%。客服场景更该看这个。

## 八、从 0 到 1 的八步（原文核心）

0. **尽早开始**：20–50 道来自真实失败的题就够，别等「攒够几百道」。
1. **从你已经在手动测的东西开始**：发布前会手动验的、用户最常试的。
2. **写无歧义的任务 + 参考解**：两个专家独立判应得出同一结论；参考解证明题可解、grader 配对了。
3. **题型要平衡**：既测「该调用工具」，也测「不该调用」，否则会单边优化。
4. **harness 要稳、环境要隔离**：每次从干净状态开始，防止上次的残留（git 历史、缓存）帮 Agent 作弊。
5. **grader 要设计过**：优先确定性；轨迹别逐字比对；给部分分；judge 要给 Unknown 出口；防作弊。
6. **读 transcript**：分数不涨时，先确认是 Agent 的问题还是 grader 的问题。
7. **警惕饱和**：通过率到 80–90% 以上就失去区分度，要换更难的题。
8. **长期维护**：评测套件是活的东西，需要 owner、需要持续加题。

## 九、三个容易忽略的点

1. **评测器本身会错**：原文举了 Opus 4.5 在 CORE-Bench 上从 42% 到 95% 的例子，原因不是模型变了，是评分过严、题目歧义、任务不可复现。
2. **轨迹评分别太死**：Agent 常找到设计者没想到的合法路径，逐字比对会惩罚创造力。优先评「产生了什么」。
3. **没有单一方法够用**：离线评测、线上监控、A/B、用户反馈、人工读 trace，各有盲区，要组合（瑞士奶酪模型）。

## 十、读后自测

1. 用你自己的项目，各举一个 transcript 和 outcome 的例子。
2. 你的场景更该报 pass@k 还是 pass^k？为什么？
3. 如果你的评测通过率一直是 0%，先怀疑什么？

---

## 中文资源

- 社区全文翻译：[《揭秘 AI 智能体评测》](https://github.com/oneRede/harness-engineering/blob/ab1fe65e56e20a770a4dcf27cb9cabc25ae08b73/works/anthropic-demystifying-evals-translation.md)（人工翻译，可对照读）
- 中文解读：[Anthropic 与 OpenAI 如何评估 AI Agent](https://lowcode.blog.csdn.net/article/details/163536786)
- 中文延伸：[企业 AI 应用的三层评估](https://cmainative.cmcm.com/research/ai-eval-three-layers)
