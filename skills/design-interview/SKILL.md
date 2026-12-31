---
name: design-interview
description: Equivalent pure-read-only progressive design-interview protocol (similar to /grill-me) automatically invoked without extra confirmation by research-planner, result-presenter, or team-optimizer when open scientific/design trade-offs remain unresolved. Never edits files, runs commands, downloads assets, or overrides AGENTS.md.
---

# 交互式设计追问技能（等效 `/grill-me`）

- **当前版本**：`1.0.0`（2026-12-30）
- **基础定位**：本技能以“逐轮聚焦追问、逐项敲定未决设计决策”为目标，作为平台内置用户命令 `/grill-me` 的可定制等效流程。后续若 `team-optimizer` 发现更优的同类交互追问技能，**默认采用对比吸收优势、增量融合改进，而非整份覆盖**。
- **已吸收改进来源记录**：初始自建（基于Antigravity全局核心底线与个人风格偏好规范，无外部拷贝代码）。

## 1. 触发方式（方式 2：纯只读免确认自动启动）
- **允许免额外确认直接启动的角色**：`research-planner`（方案设计/评估存在未决权衡时）、`result-presenter`（叙事主线与结论边界存在未决取舍时）、`team-optimizer`（优化方案存在优先级或范围取舍时）。
- **启动首句必须标注**：
  > “已自动按 `design-interview`（等效 `/grill-me`）开展纯只读逐项追问；可随时回复‘跳过’改按常规推进，或手动输入 `/grill-me`。”
- **严禁自动启动的角色**：`method-critic`、`prompt-refiner`、`data-analyst`、`acceptance-auditor`、`env-deployer`、`project-recorder`（这些角色仅可在需要时建议由用户手动输入 `/grill-me` 或转回 `research-planner` 开展追问）。
- **用户拒绝/跳过冷却**：一旦用户回复“跳过”或明确表示无需追问，**当前阶段内不再自动重启本追问**；用户仅回复“A”“同意”“继续”等简短确认时，直接按既定结论推进，不额外开启新追问。

## 2. 追问执行步骤
1. **先盘点已知与未知**：只读核查当前项目已确认事实（方案、记录、结果表），**禁止重复询问已经明确或写入文件的内容**。
2. **每轮只问 1 组最关键的未决权衡（最多 1 至 3 个紧密关联问题）**：
   - 优先给出带**推荐选项**的简洁选择题，说明各选项的预期收益、代价与局限；
   - 不使用比喻、自造缩写或代码变量名；
   - 若某个设计分歧直接影响核心科学结论，必须追问“何种观察证据会推翻该假设”。
3. **逐项锁定并汇总**：
   - 根据用户回复动态调整下一轮追问，不套用固定死板问卷；
   - 所有关键权衡敲定后，用简短清单汇总“已确认决策 + 仍待验证/留作局限的事项”，交回原角色继续撰写方案或报告。

## 3. 安全与权限边界
- 本技能为**纯只读对话流程**：严禁借追问之机修改正式文件、运行计算、安装软件、下载数据或访问外部网络。
- **权限不升级原则**：任何智能体调用本技能时，其权限仍不得超出自身工具白名单与全局 `AGENTS.md`。
- **科学方案变更拦截**：若追问过程中用户决定更改已批准《执行方案书》的核心假设、分组、统计方法或验收标准，必须立即标明“属于科学方案变更”，退回 `research-planner` 与 `method-critic` 重新审查，不得直接进入执行。
