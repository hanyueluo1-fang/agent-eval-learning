# Anthropic 官方资源学习地图

按学习目的整理，更新于 2026-12-15。橙色是我建议开发者优先收藏的入口，分类和阅读顺序为本仓库整理。下方优先链接官方简体中文页面，英文文章配中文导读。

![Anthropic 官方资料架构图（预览）](../anthropic-atlas.png)

交互版：[打开（在线）](https://raw.githack.com/hanyueluo1-fang/agent-eval-learning/main/shared/anthropic-atlas.html)（浏览器直接打开，可搜索、筛选、导出；打不开就下载仓库里的 [anthropic-atlas.html](../anthropic-atlas.html) 本地打开）

## 从自己的目标出发

| 目标 | 建议顺序 | 读完能做什么 |
| --- | --- | --- |
| 日常使用 Claude | [Claude 101](https://academy.claude.com/courses/claude-101) → [提示最佳实践](https://platform.claude.com/docs/zh-CN/build-with-claude/prompt-engineering/claude-prompting-best-practices) → [应用案例](https://claude.com/resources) | 把一份会议记录整理成有负责人和截止日期的行动清单，缺失的信息标为未知 |
| 用 Claude 写代码 | [Claude Code 101](https://academy.claude.com/courses/claude-code-101) → [工作原理](https://code.claude.com/docs/zh-CN/how-claude-code-works) → [最佳实践](https://code.claude.com/docs/zh-CN/best-practices) | 让助手定位一个问题，解释修改，再运行测试 |
| 开发 AI 应用 | [Claude Platform 101](https://academy.claude.com/courses/claude-platform-101) → [首次 API 请求](https://platform.claude.com/docs/zh-CN/get-started) → [结构化输出](https://platform.claude.com/docs/zh-CN/build-with-claude/structured-outputs) | 把会议记录提取成程序可以读取的 JSON |
| 设计 Agent | [如何选择架构](https://www.anthropic.com/research/building-effective-agents) → [工具调用](https://platform.claude.com/docs/zh-CN/agents-and-tools/tool-use/overview) → [Agent 循环](https://code.claude.com/docs/zh-CN/agent-sdk/agent-loop) | 画出一次查订单的完整流程，标明谁选工具、谁执行、何时停止 |
| 评测 Agent | [评测方法](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) → [成功标准](https://platform.claude.com/docs/zh-CN/test-and-evaluate/develop-tests) → [工具评测实战](https://platform.claude.com/cookbook/tool-evaluation-tool-evaluation) | 设计一道可重复运行的任务，用最终状态判分，再用执行轨迹定位失败原因 |
| 读懂模型报告 | [模型摘要](https://www.anthropic.com/transparency) → [系统卡](https://www.anthropic.com/system-cards) → [研究专题](https://www.anthropic.com/research) | 选一项能力，找出测试条件、结果和不能据此推断的结论 |

## 01　课程与使用

- [Claude Academy](https://academy.claude.com/) 适合系统学习。已有 API 基础可以直接选 [Building with the Claude API](https://academy.claude.com/courses/building-with-the-claude-api)。想先了解模型的能力边界，可从首页的 AI capabilities and limitations 开始。
- [Claude Resources](https://claude.com/resources) 有指南、文章、视频和线上讲座。找与你手头工作相似的案例，记下它给了哪些材料、要求什么交付物。
- [Help Center](https://support.claude.com/en/) 按产品查使用问题，涵盖网页版、桌面端、移动端、Cowork 和账户设置。

## 02　模型与 API

从 [Claude Platform 中文文档](https://platform.claude.com/docs/zh-CN/home) 进入。首次开发建议读前三行，后面的内容遇到问题再查。

| 想弄清的问题 | 直接打开 |
| --- | --- |
| 一次请求里有什么？返回内容怎么读？ | [快速入门](https://platform.claude.com/docs/zh-CN/get-started) · [创建消息的参数与返回值](https://platform.claude.com/docs/zh-CN/api/messages/create) |
| 怎样让模型理解任务并按格式作答？ | [提示最佳实践](https://platform.claude.com/docs/zh-CN/build-with-claude/prompt-engineering/claude-prompting-best-practices) · [结构化输出](https://platform.claude.com/docs/zh-CN/build-with-claude/structured-outputs) |
| 模型如何请求外部数据？ | [工具调用](https://platform.claude.com/docs/zh-CN/agents-and-tools/tool-use/overview)，重点对照 tool_use 与 tool_result |
| 长对话为什么越来越贵？ | [上下文窗口](https://platform.claude.com/docs/zh-CN/build-with-claude/context-windows) · [提示缓存](https://platform.claude.com/docs/zh-CN/build-with-claude/prompt-caching) |
| 该选哪个模型、怎么估算成本？ | [模型概览](https://platform.claude.com/docs/zh-CN/models/overview) · [定价](https://platform.claude.com/docs/zh-CN/about-claude/pricing) |
| 项目接入要查哪些接口和库？ | [API 概述](https://platform.claude.com/docs/zh-CN/api/overview) · [SDK、CLI 和库](https://platform.claude.com/docs/zh-CN/cli-sdks-libraries/overview) |
| 怎么判断改动有效？ | [定义成功标准并构建评估](https://platform.claude.com/docs/zh-CN/test-and-evaluate/develop-tests) |

## 03　编程与 Agent

| 你想做的事 | 对应入口 | 先看什么 |
| --- | --- | --- |
| 在现有代码仓里和助手协作 | [Claude Code](https://code.claude.com/docs/zh-CN/overview) | [项目记忆与 CLAUDE.md](https://code.claude.com/docs/zh-CN/memory) · [可复用技能](https://code.claude.com/docs/zh-CN/skills) · [自动化 Hooks](https://code.claude.com/docs/zh-CN/hooks-guide) |
| 用 Python 或 TypeScript 运行 Agent | [Agent SDK](https://code.claude.com/docs/zh-CN/agent-sdk/overview) | [快速开始](https://code.claude.com/docs/zh-CN/agent-sdk/quickstart) · [循环如何工作](https://code.claude.com/docs/zh-CN/agent-sdk/agent-loop) |
| 交给平台运行 Agent 循环 | [Managed Agents](https://platform.claude.com/docs/zh-CN/managed-agents/overview) | 先区分 Agent 配置、会话和执行环境，再看托管与自托管沙箱 |

**常见扩展怎么选？** 接外部系统先查 [MCP 接入指南](https://code.claude.com/docs/zh-CN/mcp)，复用一套工作步骤看 [Skills](https://code.claude.com/docs/zh-CN/skills)，让专门的助手独立处理子任务看 [Subagents](https://code.claude.com/docs/zh-CN/sub-agents)。

另有两个开放标准站点，和 Claude 产品文档分开使用。跨工具接入查 [MCP 协议](https://modelcontextprotocol.io/docs/getting-started/intro)，跨工具分发技能查 [Agent Skills 格式](https://agentskills.io/home)。

## 04　代码与示例

- [Claude Cookbook](https://platform.claude.com/cookbook) 按问题找示例。推荐从 [Skills 入门](https://platform.claude.com/cookbook/skills-notebooks-01-skills-introduction) 开始，长会话再看 [自动压缩上下文](https://platform.claude.com/cookbook/tool-use-automatic-context-compaction)，大量工具调用再看 [用程序编排工具](https://platform.claude.com/cookbook/tool-use-programmatic-tool-calling-ptc)。
- [Anthropic GitHub](https://github.com/anthropics) 适合下载源码。直接找 [Cookbook 笔记本](https://github.com/anthropics/claude-cookbooks)、[Skills 示例](https://github.com/anthropics/skills)、[提示工程交互练习](https://github.com/anthropics/prompt-eng-interactive-tutorial) 和 [课程仓库](https://github.com/anthropics/courses)。运行旧示例前，对照当前文档核对模型名和 SDK 用法。

## 05　工程实践

[Engineering](https://www.anthropic.com/engineering) 适合精读设计取舍。下面按问题安排阅读顺序，部分文章网址位于 research 路径下。

| 顺序 | 原文 | 带着什么问题读 |
| --- | --- | --- |
| 1 | [Building effective agents](https://www.anthropic.com/research/building-effective-agents) | 哪些任务一次调用就够？什么时候用固定工作流，什么时候让模型决定下一步？ |
| 2 | [Effective context engineering](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents) | 哪些信息常驻上下文，哪些等需要时再取？ |
| 3 | [Writing effective tools](https://www.anthropic.com/research/writing-tools-for-agents) | 工具名、参数和返回值怎样影响模型的选择？ |
| 4 | [Agent Skills](https://www.anthropic.com/research/equipping-agents-for-the-real-world-with-agent-skills) | 怎样按需加载说明和资源，让同一套操作可以复用？ |
| 5 | [The components of agent memory](https://www.anthropic.com/research/components-of-agent-memory) | 跨会话要保留哪些信息，何时写入和取回？ |
| 6 | [Effective harnesses for long-running agents](https://www.anthropic.com/research/effective-harnesses-for-long-running-agents) | 上次工作停在哪里？下一轮如何验证进度并继续？ |
| 7 | [How we built our multi-agent research system](https://www.anthropic.com/research/multi-agent-research-system) | 哪些子任务适合并行？如何合并证据，代价是什么？ |
| 8 | [Demystifying evals for AI agents](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) | 怎样区分执行过程和最终结果？可对照本仓库的 [第 1 天导读](../../days/day01/guide.md) |

还可以按需要追踪 [开发者博客](https://claude.dev/) 的项目经验、[平台发布说明](https://platform.claude.com/docs/zh-CN/release-notes/overview) 的接口变化，以及 [Newsroom](https://www.anthropic.com/news) 的公司和产品公告。

## 06　Agent 评测

以“给订单 A 退款”为例，按下面三步读。Agent 回复“已退款”只能说明它说了什么，判分还要核对订单和退款记录。

1. [Agent 评测方法](https://www.anthropic.com/research/demystifying-evals-for-ai-agents)　区分任务、单次试跑、执行轨迹、最终结果、评分器和评测框架。用同一道题多次试跑，比较至少成功一次和每次都成功的概率。
2. [成功标准与测试集](https://platform.claude.com/docs/zh-CN/test-and-evaluate/develop-tests)　写明初始状态和通过条件。例如订单 A 只退款一次、金额正确、其他订单不变。再补一题“订单已退款”，检查是否会重复操作。
3. [工具评测实战](https://platform.claude.com/cookbook/tool-evaluation-tool-evaluation)　看官方示例如何读取任务、并行试跑和汇总结果。练习时只修改工具描述，保持任务和初始状态一致，检查失败原因有没有变化。

本仓库配套材料有 [第 1 天导读](../../days/day01/guide.md) 和 [第 3 天的多次试跑练习](../../days/day03/plan.md)。

## 07　研究与边界

- [Research](https://www.anthropic.com/research) 按团队找研究。想理解模型内部机制看 [Interpretability](https://www.anthropic.com/research/team/interpretability)，关心模型行为与人的意图看 [Alignment](https://www.anthropic.com/research/team/alignment)，关心 AI 对行业和工作的影响看 [Economics](https://www.anthropic.com/research/team/economics)。
- [Transparency Hub](https://www.anthropic.com/transparency) 先看按模型整理的摘要，再去 [System Cards](https://www.anthropic.com/system-cards) 找同一个模型的完整报告。对比两个分数前，先确认工具、提示和运行预算是否一致。
