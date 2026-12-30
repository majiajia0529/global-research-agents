---
name: team-builder
description: Dynamically designs and launches a project-isolated exploratory research team combining the 13 reusable global agents with on-demand domain specialists (via agent-builder after Execution Plan approval, or lightweight session probes at kickoff). Invoke via /team-builder when starting or pivoting an open-ended project.
---

# 动态探索式研究组队流程

在任何新项目启动或研究方向发生重大调整时调用本技能。不假设固定分析流程，也不沿用任何其他项目的记忆、参数或结论。

## 阶段分工
- **`/team-builder`（本技能）**：用于**立项初期或研究方向调整时**的整体团队规划与角色分工思路梳理。
- **`agent-builder`（通用智能体）**：用于**《执行方案书》敲定批准后**，接收 `execution-orchestrator` 的第 5 类可选任务单，按规范正式生成、静态校验、干运行自检并存档本项目所需的个性化执行智能体。

## 执行步骤
1. **只读探查当前项目与主机条件**：
   - 检查当前项目目录结构、已有文件、报告或压缩包清单（不修改原文件）。
   - 若涉及远程服务器，读取本机配置 `rules/host-env.md`（若存在），核查硬件资源、作业调度系统与外部网络状态。
2. **明确目标与缺口（先对齐、后执行）**：
   - 若研究目的、数据范围、预期产物或算力限制仍不明确，可优先交由 `prompt-refiner` 规范化需求并提出补充问题（不超过 3 个），或停下来用平实中文复述理解、默认假设、步骤概要及最多 3 个关键问题等待用户确认。
3. **复用通用底座 + 按需规划领域专家**：
   - 按阶段复用全局的 13 个通用智能体：
     - 需求规范化与规划调研：`prompt-refiner`、`research-planner`、`literature-data-manager`、`method-critic`
     - 执行协调、定制构建与保障：`execution-orchestrator`、`agent-builder`、`env-deployer`、`data-analyst`、`acceptance-auditor`、`project-recorder`
     - 呈现、收尾与迭代优化：`result-presenter`、`project-archiver`、`team-optimizer`
   - 针对本项目的特定学科需求，仅在满足触发条件时规划个性化角色，交由 `agent-builder` 规范构建与存档：
     - **临时会话型角色**：用毕退役，并将完整定义快照存档至当前项目 `02_execution/specialists_archive/`（不自动加载，供后续同项目调用）。
     - **项目固化型角色**：写入**当前项目的 `.agents/agents/`** 目录，严禁写入全局 `~/.gemini/config/`。
4. **登记路径映射并约定唯一写入目录**：
   - 在启动并行协作前，通知 `project-recorder` 在 `03_records/path_registry.md` 登记所有逻辑名称、物理路径、负责智能体与读写属性，确保任意时刻不存在两个智能体同时写入同一文件。
5. **选择协作方式**：
   - 需要多角色横向讨论或交叉核验时，配合 `/swarm`。
   - 长周期多里程碑课题（付费方案），配合 `/teamwork` 并为每个课题指定唯一项目名称。
   - 出现稳定、可重复的批量核查步骤后，再考虑配合 `/run-workflow`。
6. **严守关键审批与审查门禁**：
   - 《执行方案书》移交执行前须经 `method-critic` 审查并获用户同意。
   - 公共原始数据下载、大体积文件下载与第三方 GitHub 绘图技能选用前须经用户确认。
   - 终稿报告与演示文稿须经 `acceptance-auditor` 与 `method-critic` 复核。
   - 项目收尾归档与脱敏通用技能草案交由 `project-archiver` 汇总，未经用户批准不得迁入全局配置。
