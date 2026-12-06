---
title: Java、Python 大模型与 Agent 开发学习路线
date: 2026-12-06 10:00:00
permalink: 2026/12/06/java-llm-agent-roadmap/
description: 三条开发路线的阶段目标、B 站课程、上机任务和每周时间安排。
categories: 学习路线
tags:
  - 学习路线
cover: false
---

Java 后端、Python 大模型应用和 Agent 开发，分别解决服务怎么写、模型怎么接入、模型怎么调用工具。可以单独学，也可以围绕一个项目逐步串起来。这份路线根据黑马程序员、跟李沐学 AI、Datawhale 等在 B 站分享的课程整理。下文的时间是**选看相关章节并动手完成练习**的估算。

| 目标 | 起点 | 建议投入 | 第一件作品 |
| --- | --- | --- | --- |
| Java 后端 | 零基础 | 10 周，每周 8–12 小时，共 80–120 小时 | 带数据库和测试的选课或图书管理接口 |
| Python 大模型应用 | 零基础 | 8 周，每周 7–10 小时，共 56–80 小时 | 附出处和评测记录的课程资料问答 |
| Agent 开发 | 会 Python、HTTP 和调用模型 API | 再学 6 周，每周 7–10 小时，共 42–60 小时 | 能调用白名单工具、可暂停审批的资料助手 |

## 路线一 · Java 后端

| 阶段 | 时间 | 学什么与做什么 | B 站课程 |
| --- | --- | --- | --- |
| Java 基础 | 第 1–3 周 | 编译运行、控制流、数组与方法、面向对象、集合、异常、文件。做一个命令行选课管理器，练习保存记录和处理输入错误。 | [黑马程序员 · Java 基础](https://www.bilibili.com/video/BV1gb42177hm/) |
| MySQL 与建模 | 第 4–5 周 | 学主外键、连接、分组、事务、索引和执行计划。用学生、课程、选课三张表完成 10 条查询。 | [黑马程序员 · MySQL 数据库](https://www.bilibili.com/video/BV1Kr4y1i7ru/) |
| Web 接口 | 第 6–8 周 | HTTP、JSON、Maven、Spring Boot、MyBatis、参数校验和异常处理。做可分页查询的 REST API，用接口测试覆盖正常和错误输入。 | [黑马程序员 · JavaWeb 企业开发](https://www.bilibili.com/video/BV1m84y1w7Tb/) |
| 项目整理 | 第 9–10 周 | 参考项目中的接口分层、事务边界与登录流程。补 README、建表脚本、接口样例和测试，再从空数据库跑一遍。 | [黑马程序员 · 苍穹外卖](https://www.bilibili.com/video/BV1TP411v7v6/) |

已经学过 Java 基础的同学，可以先独立写一个 CRUD 接口。如果卡在对象设计和异常处理，就回看第一阶段的相关分集。如果卡在 JOIN 或事务，就从第二阶段补起。Redis、消息队列、微服务和 JVM 调优适合在单体项目能稳定运行后，根据项目所需专题补课。

## 路线二 · 用 Python 开发大模型应用

| 阶段 | 时间 | 学什么与做什么 | B 站课程 |
| --- | --- | --- | --- |
| Python 与工程基础 | 第 1–2 周 | 函数、列表和字典、模块、文件与 JSON、异常、虚拟环境。做一个批量读取课程资料并生成文件目录的脚本。 | [黑马程序员 · Python 零基础](https://www.bilibili.com/video/BV1qW4y1a7fU/) |
| 模型原理与 API | 第 3–4 周 | 理解 token、上下文窗口、注意力和预训练的用途。调用一次模型 API，练习流式输出、结构化结果、超时和错误处理。 | [跟李沐学 AI · Transformer 论文精读](https://www.bilibili.com/video/BV1pu411o7BE/) · [黑马程序员 · Python 与大模型应用](https://www.bilibili.com/video/BV1h1VbzHER2?p=2) |
| RAG 文档问答 | 第 5–6 周 | 文档清洗、分块、嵌入、召回、引用回填。用公开的课程大纲做问答，设置“资料中未找到”的回答。 | [黑马程序员 · RAG 项目案例](https://www.bilibili.com/video/BV1yjz5BLEoY?p=46) |
| 评测与交付 | 第 7–8 周 | 准备 12–20 个问题，覆盖直接命中、跨文档和无答案。记录出处正确率、常见失败、延迟和成本，再加一个页面或 API。 | [黑马程序员 · RAG 与 Agent 课程](https://www.bilibili.com/video/BV1yjz5BLEoY?p=31) |

大模型应用开发主要锻炼数据处理、接口和评测。如果目标是模型训练或论文复现，可以在此之外安排 **4–8 周**补 PyTorch、反向传播、训练与验证，再用小模型理解微调。先区分“补充回答所需的资料”和“改变模型本身的行为”，再决定用检索还是微调。[Transformer 原论文](https://arxiv.org/abs/1706.03762) · [我的 Transformer 学习笔记](https://github.com/Sifanio/graduate-study/blob/main/notes/transformer/README.md)

## 路线三 · Agent 开发

先做一个只会调用两种只读工具的助理，例如查课程表和找文档。每种工具先明确参数、返回格式、超时和报错，再允许模型选择。工具调用负责发出具体操作，MCP 为应用与外部工具或资源提供标准化连接。学会直接调用后，再引入 MCP 或工作流框架。

| 阶段 | 时间 | 学什么与做什么 | B 站课程 |
| --- | --- | --- | --- |
| 工具调用 | 第 1 周 | 从一个函数开始，校验入参和模型输出。限制可调用的工具，处理工具失败与无结果。 | [Datawhale · Hello-Agents 智能体范式构建](https://www.bilibili.com/video/BV12Z63BCEn6/) |
| 单 Agent 循环 | 第 2–3 周 | 按“选择工具、执行、读取结果、决定是否结束”实现单 Agent。加步数上限、超时、中止条件和可读日志。 | [Datawhale · Hello-Agents 第四章](https://www.bilibili.com/list/431850986?bvid=BV12Z63BCEn6&oid=115967673769704) |
| 状态与工具接入 | 第 4–5 周 | 用 LangGraph 管理节点、条件分支和状态。做一个只读 MCP 工具。需要写入或发送时，加人工确认。 | [码士集团 · LangGraph 与 Agent 课程](https://www.bilibili.com/video/BV1sTAwzTEJL/) · [MCP 基础与案例](https://www.bilibili.com/video/BV1XaE96REta/) |
| 评测与复盘 | 第 6 周 | 测 10 个常见任务和 5 个失败场景，记录任务成功率、工具选择错误、重复调用和人工介入次数。 | [Datawhale · Hello-Agents 课程与练习](https://hello-agents.datawhale.cc/) |

课程代码可能随框架版本变化，写项目时按当前文档核对 API，并锁定能运行的依赖版本。[LangGraph 官方文档](https://docs.langchain.com/oss/python/langgraph/overview) · [MCP 官方文档](https://modelcontextprotocol.io/docs/getting-started/intro)

## 计算机专业选修课

主线课程够用之后，再按你准备解决的项目问题选修。下表的时间是额外练习预算，只选当前最需要的 1–2 项。

| 方向 | 何时学 | 推荐章节和 B 站课程 | 练习与追加时间 |
| --- | --- | --- | --- |
| Git 与协作 | 三条路线共用，从第 1 周开始 | 分支、提交、合并与冲突处理。[黑马程序员 · Git](https://www.bilibili.com/video/BV1MU4y1Y7h5/) | 给项目开分支提交、处理一次冲突，约 2–3 小时 |
| Maven 与构建 | Java 接口阶段 | 依赖范围、构建生命周期、打包。[黑马程序员 · Maven](https://www.bilibili.com/video/BV1Ah411S7ZE/) | 用同一条命令测试并打包，约 2–4 小时 |
| Docker 与联调 | 应用在本地能稳定跑通后 | 镜像、容器、端口、数据卷和 Compose。[黑马程序员 · Docker](https://www.bilibili.com/video/BV1HP4118797?p=1) | 把 Java 服务和 MySQL 放进同一个 Compose 项目，约 5–8 小时 |
| 微服务与缓存 | 后端进阶，有明确拆分需求时 | 从商城课程选看服务拆分、缓存和消息队列。[黑马程序员 · Spring Cloud 商城](https://www.bilibili.com/video/BV1S142197x7/) | 把一个耗时任务从请求链路移出，记录失败重试和重复消费的处理，约 12–20 小时 |
| Python 数据处理 | 文档或表格是主要输入时 | CSV、缺失值、去重、分组和可视化。[黑马程序员 · Python 数据分析](https://www.bilibili.com/video/BV1ReshzoEgG/) | 清洗一份公开 CSV，输出数据字典和前后行数，约 4–6 小时 |
| FastAPI 服务化 | Python 命令行版能运行后 | 路由、请求体、Pydantic 和错误响应。[知了传课 · FastAPI](https://www.bilibili.com/video/BV16kTazbEwe/) · [FastAPI 官方教程](https://fastapi.tiangolo.com/tutorial/) | 包装为一个可测试的问答 API，约 5–8 小时 |
| PyTorch 与模型实验 | 准备做算法实验或复现论文时 | 数据操作、自动求导、训练循环、注意力。[李沐主讲 · 动手学深度学习 B 站合集](https://www.bilibili.com/video/BV1RxZmYCEfB/) · [课程教材](https://zh.d2l.ai/) | 复现一个小模型的训练与验证曲线，约 12–24 小时 |
| Java 项目接入 AI | 已有 Java 后端，希望复用它时 | 模型 API、向量检索和应用集成。[黑马程序员 · LangChain4j](https://www.bilibili.com/video/BV1sDMqzpEQ3) | 给已有后台加一个只读问答接口，约 6–10 小时 |
| Agent 分支、状态与人工确认 | 单 Agent 已能跑完一轮工具调用后 | 选看节点、条件分支、检查点、流式输出和审查工具调用。[B 站 LangGraph 专题分集](https://www.bilibili.com/video/BV1KMsB6UEV2/) | 人工批准前暂停，批准后恢复。另测拒绝和异常输入，约 6–10 小时 |

### 按目标组合课程

- **求职方向偏 Java 后端**。主线学 Java、MySQL、Spring Boot。项目阶段加 Git、Maven 与 Docker。复盘时准备两条能说明理由的设计决策，例如为什么分页排序使用主键、为什么订单与明细需要同一事务。
- **目标是大模型应用开发**。主线学 Python、模型 API 和 RAG，再补 FastAPI。做一份评测报告，比较两种分块策略的引用准确性、响应速度和无法回答时的表现。
- **目标是 Agent 工程**。先能构建模型调用和评测，再学工具调用、LangGraph 和 MCP。交付时演示用户取消、工具超时、重复请求和审批拒绝，检查这些情况会不会产生意外写入。
- **目标是研究或算法复现**。用李沐课程补 PyTorch，再精读 Transformer。用小规模实验实践数据划分、固定随机种子、指标记录与复现说明，然后选择一个要比较的变量。

### 一个项目如何做出三个层次

以“研究生课程资料助手”为例，先用公开课程大纲做数据。Java 服务管理课程与文档元数据，Python 服务负责检索并生成带出处的回答，Agent 根据请求调用只读工具。如果用户要求修改数据，则把变更内容展示给人确认。

每一层都可单独验收。Java 用 6 个接口用例覆盖查询、分页、重复写入和无效输入。RAG 用固定问题集检查有证据与无证据两种情况。Agent 记录工具名称、参数摘要、失败原因和是否经过人工确认。把可复现步骤、架构图和评测记录一起交付，别人就能看懂项目的边界和取舍。

## 可用来检查进度的练习

1. **走完一次独立实现。** 看完课程示例，关掉视频，从空目录写一个功能。能解释每个依赖的用途，再整理模板和脚手架。
2. **保留正常与异常数据。** 接口至少准备一个成功请求、一个格式错误请求和一个业务冲突请求。模型应用再加一条无法从资料作答的问题。
3. **记录实验条件。** 写清模型、依赖版本、数据来源和评测日期。有两种方案时用同一批输入和相同标准比较。
4. **交给别人运行。** README 写出安装、配置、初始化、运行和验证步骤。环境变量只展示变量名与示例值，真实密钥留在自己的配置里。

## 怎么把时间排进一周

每周有 8 小时时，可以安排 2 小时选看视频、4 小时独立动手、2 小时测试和写笔记。每个周末用一个小成果验收，例如一条可复现的 SQL、一个带出处的回答，或一个能在工具超时时正常退出的 Agent。

如果同时想学三条路线，建议先选一条主线。以“课程资料助手”为例，可以先按 Python 路线完成有出处的问答，再用 Agent 为它加查课表和人工确认。已有 Java 基础时，再给项目补一个管理课程与文档的后台。这样三条路线共用数据和验收问题，也能清楚地看到每个部分解决了什么。
