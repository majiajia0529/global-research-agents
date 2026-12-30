# 规则与智能体变更记录

本文件仅记录全局智能体套件自身的通用版本演进。**严禁在此写入任何具体研究项目的名称、路径、数据、参数或结论。**

## 记录格式说明
每次调整规则、个人风格偏好、智能体定义或技能时，按以下字段追加一条记录（倒序排列）：
- **版本号与日期**
- **修改文件**
- **修改原因**（基于哪类通用问题或习惯需求，须完全脱敏）
- **具体变更摘要**
- **回归验证情况**（参照 `tests/regression-checklist.md`）

---

## v1.3.1 — 2026-12-30
- **修改文件**：`AGENTS.md`（第 8 节）、`agents/method-critic.md`、`agents/execution-orchestrator.md`、`agents/project-recorder.md`、`tests/regression-checklist.md` 及 `CHANGELOG.md`。
- **修改原因**：补齐 `team-optimizer` 与全局底线规则、独立方法学审查、执行协调触发以及结构化缺陷记录之间的跨角色联动闭环。
- **具体变更摘要**：
  - `AGENTS.md` 第 8 节：明确全局优化修订草案可交由 `team-optimizer` 产出，并写入高风险修订须先经 `method-critic` 只读核查的底线；
  - `method-critic.md`：新增“阶段三：高风险全局修订草案只读核查（按需）”，保持严格纯只读权限（`read_file`、`send_message`）；
  - `execution-orchestrator.md`：在工程迭代达到 3 次上限或出现重复跨角色缺陷时，补充委派 `team-optimizer`（项目中期模式）诊断起草的衔接条款（严禁任务中途直接改动全局配置）；
  - `project-recorder.md`：在 `failures_and_negatives.md` 中补充结构化缺陷观察条目要素（发生阶段、涉及角色、问题类别、证据文件路径、临时处理方式）；
  - `tests/regression-checklist.md`：在用例 9 中补充 `method-critic` 阶段三只读核查的验证点。
- **回归验证情况**：已通过规则 24 千字节体积上限、全部 13 个智能体的前置元数据与工具白名单检查，以及软链接一致性检查。

---

## v1.3.0 — 2026-12-30
- **修改文件**：新增 `agents/team-optimizer.md`；更新 `agents/agent-builder.md`、`agents/project-archiver.md`、`agents/project-recorder.md`、`skills/team-builder/SKILL.md`、`.gitignore`、`install.sh`、`README.md`、`tests/regression-checklist.md` 及 `CHANGELOG.md`。
- **修改原因**：增加专门的智能体团队迭代优化角色，在项目中期或收尾时基于客观记录分流缺陷、防止将科学问题或单项目特例误写入全局配置，并以脱敏草案形式规范化演进。
- **具体变更摘要**：
  - 新增第 13 个通用智能体 `team-optimizer`（仅写入当前项目 `06_optimization/`，禁止直接改写 `~/.gemini/config/`、全局仓库或活跃 `.agents/agents/`）；
  - 区分项目中期模式（仅向 `agent-builder` 提交项目内个性化角色修补建议，计入 3 次工程重试上限；全局缺陷仅留草案）与收尾模式（去重汇总并生成脱敏修订草案、规则体积检查、回归用例草案与回退说明）；
  - 增加防过拟合分流（排除科学/数据问题、服务器环境问题与单项目特例）与防自改守卫（涉及核心底线、审查验收门禁、权限或本智能体自身的改动须标注高风险并先经 `method-critic` 只读核查）；
  - 同步更新 `project-archiver`（移交全局缺陷至 `team-optimizer`）、`agent-builder`（区分项目内修补与全局草案，更新总数至 13）、`project-recorder`（登记 `06_optimization/`）、`.gitignore`（忽略 `06_optimization/`）、`install.sh`（修正过时注释并更新安装摘要）、`README.md` 及 `tests/regression-checklist.md`（新增用例 9）。
- **回归验证情况**：已通过全部 13 个智能体的前置元数据、工具名白名单、规则体积上限校验及软链接更新检查。

---

## v1.2.0 — 2026-12-30
- **修改文件**：新增 `agents/agent-builder.md`；更新 `agents/execution-orchestrator.md`、`agents/data-analyst.md`、`agents/acceptance-auditor.md`、`agents/project-recorder.md`、`agents/project-archiver.md`、`skills/team-builder/SKILL.md`、`install.sh`（完成摘要）、`README.md`、`tests/regression-checklist.md` 及 `CHANGELOG.md`。
- **修改原因**：支持在《执行方案书》批准后按需规范化构建个性化领域智能体，同时保证目录隔离、不重复造角色、不绕过审查与验收门禁，并将不需要升格为通用的临时智能体存档至当前项目供后续调用。
- **具体变更摘要**：
  - 新增第 12 个通用智能体 `agent-builder`（仅写入当前项目 `.agents/agents/` 与 `02_execution/specialists_archive/`，禁止写入全局配置，禁止递归派生，构建与正式执行分离）；
  - `execution-orchestrator` 增加第 5 类可选任务单（仅在满足 3 项触发条件之一时派发），统一将个性化角色修订计入 3 次工程重试上限，科学回退时一并归档 `02_execution/work/specialists/` 并停用旧角色；
  - `data-analyst`、`acceptance-auditor`、`project-recorder` 与 `project-archiver` 同步补齐 `specialists/` 隔离交接、产物验收、修订记录及非升格临时/固化角色在 `05_archive/project_agents/` 的永久项目内存档与重新调用指南；
  - `tests/regression-checklist.md` 新增用例 8 验证 `agent-builder` 的防重、增量提问、禁改科学方案与项目内存档约束。
- **回归验证情况**：已通过全部 12 个智能体的前置元数据、工具名白名单、规则体积上限校验及软链接更新检查。

---

## v1.1.0 — 2026-12-28
- **修改文件**：新增 `agents/prompt-refiner.md`；更新 `AGENTS.md`（第 2 节）、`skills/team-builder/SKILL.md`、`install.sh`（完成摘要）、`README.md`、`tests/regression-checklist.md` 及 `CHANGELOG.md`。
- **修改原因**：在用户提出新的模糊或开放式需求时，增加专门的纯只读规范化与补充提问角色，避免主智能体重复追问或擅自补全未确认信息。
- **具体变更摘要**：
  - 新增第 11 个通用智能体 `prompt-refiner`（严格纯只读：`read_file` 与 `send_message`，可作为主智能体直接选中或按需委派）；
  - 在 `AGENTS.md` 第 2 节增加需求规范化协同条款，明确跳过简短确认、选择回复与明确放行指令；
  - 在 `tests/regression-checklist.md` 增加针对 `prompt-refiner` 的脱敏回归自检用例。
- **回归验证情况**：已通过 YAML 前置元数据、工具名白名单、规则文件 24 千字节上限校验及软链接更新检查。

---

## v1.0.0 — 2026-12-28
- **修改文件**：全部初始套件文件（`AGENTS.md`、`rules/user-preferences.md`、`templates/host-env.md.example`、`agents/*.md` 共 10 个、`skills/team-builder/SKILL.md`、`tests/regression-checklist.md`、`install.sh`、`README.md`、`.gitignore`）。
- **修改原因**：建立面向本地电脑与远程 Linux 服务器的跨项目无状态、零记忆污染、探索式科研多智能体全局底座。
- **具体变更摘要**：
  - 将硬性核心底线（`AGENTS.md`）与个人风格偏好（`rules/user-preferences.md`）分离存放；
  - 将每台服务器独有的共享公共数据只读路径与调度信息独立为不入库的 `rules/host-env.md`（由模板生成并写入 `.gitignore`）；
  - 定义 10 个职责互斥且目录唯一归属的通用智能体，包含严格纯只读审查角色与轻量沙箱验收角色；
  - 明确双轨迭代（工程重试上限 3 次 / 科学方案变更须排除原始数据归档回退并重审）、每篇文献独立子目录、小体积补充表格（小于 50 兆字节）直接下载与大文件审批清单、GitHub 绘图技能只读预览选型与安全核查、SVG 文字可编辑与 PNG 不低于每英寸 300 点、以及项目收尾三层分流归档与脱敏审批流程；
  - 附带全局优化修订草案入口与脱敏回归自检用例清单。
- **回归验证情况**：已通过文件结构、YAML Frontmatter 字段、精确工具名称、规则文件 24 千字节上限及临时目录安装/卸载幂等测试；智能体行为级回归待用户正式启用后按需执行。
