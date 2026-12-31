# 全局探索式科研多智能体套件（本地与远程服务器通用）

一套**跨项目无状态、零记忆污染、核心底线与个人风格分离、支持持续演进与回滚**的 Antigravity 全局科研智能体底座，适用于探索性、非固定流程的生物学及其他科学研究项目。

---

## 一、目录结构

```text
global-research-agents/
├── .gitignore                        # 排除本机环境配置（rules/host-env.md）、备份与误放的科研数据
├── AGENTS.md                         # 核心全局底线规则（低频修改，小于 24 千字节）
├── CHANGELOG.md                      # 脱敏变更记录（版本号、日期、原因与验证状态）
├── README.md                         # 部署、同步、回滚、远程沙箱提示与维护说明
├── install.sh                        # 一键安装/卸载脚本（默认软链接模式）
├── rules/
│   └── user-preferences.md           # 独立个人风格偏好（随时可调，不含任何项目信息）
├── templates/
│   └── host-env.md.example           # 每台服务器独立配置模板（复制为 rules/host-env.md，不入库）
├── agents/                           # 13 个通用智能体（目录唯一归属，无跨项目记忆）
│   ├── prompt-refiner.md             # 0. 需求规范化与信息补全智能体（纯只读，可选为主智能体）
│   ├── research-planner.md           # 1. 研究方案制定智能体（可选为主智能体）
│   ├── literature-data-manager.md    # 2. 文献与公共数据管理智能体（可选为主智能体）
│   ├── method-critic.md              # 3. 独立方法学审查智能体（严格纯只读，无命令工具）
│   ├── execution-orchestrator.md     # 4. 方案执行拆解打包智能体（可选为主智能体）
│   ├── agent-builder.md              # 5. 智能体构建智能体（可选为主智能体，仅写入项目内目录）
│   ├── env-deployer.md               # 6. 软件环境部署智能体
│   ├── data-analyst.md               # 7. 通用数据分析处理智能体
│   ├── acceptance-auditor.md         # 8. 通用验收智能体（只读文件 + 沙箱轻量校验命令）
│   ├── project-recorder.md           # 9. 通用项目记录智能体（维护路径映射登记表）
│   ├── result-presenter.md           # 10. 通用汇总与结果呈现智能体
│   ├── project-archiver.md           # 11. 通用项目归档与技能提炼智能体
│   └── team-optimizer.md             # 12. 智能体团队迭代优化智能体（可选为主智能体，仅写 06_optimization/）
├── skills/
│   ├── team-builder/
│   │   └── SKILL.md                  # /team-builder 立项初期动态探索组队技能
│   ├── design-interview/
│   │   └── SKILL.md                  # /design-interview 等效 /grill-me 纯只读逐项设计追问技能
│   └── skill-discovery/
│       └── SKILL.md                  # /skill-discovery 技能发现、调用提醒、双重安全审查与增量融合规范
└── tests/
    └── regression-checklist.md       # 脱敏回归自检用例清单（修改规则或智能体后核验）
```

---

## 二、工具权限与模型配置说明

为避免因工具名写错或模型层级不匹配导致子智能体无响应，全部定义均已按 Antigravity 官方字段核对：

| 智能体 | 可作为主智能体 | 工具限制 | 默认模型 | 核心职责 |
| --- | :---: | --- | --- | --- |
| `prompt-refiner` | 是 | `view_file`, `send_message`（**纯只读**） | `inherit` | 规范化模糊/开放式需求表述并提出最多 3 个补充问题（不编造细节） |
| `research-planner` | 是 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | 需求对齐、受控检查压缩包、制定多套方案与两份独立交付文件 |
| `literature-data-manager` | 是 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | 单篇文献独立子目录、手动文献规范化、增量更新、下载清单审批 |
| `method-critic` | 否 | `view_file`, `send_message`（**纯只读**） | `inherit` | 移交前方案科学审查、终稿因果与表述规范复核、高风险修订只读核查 |
| `execution-orchestrator` | 是 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | 拆解 4+1 份任务单、工程重试（最多 3 次）、科学回退归档、封装数据包 |
| `agent-builder` | 是 | `view_file`, `write_to_file`, `replace_file_content`, `send_message` | `inherit` | 接收第 5 类任务单：防重、只问增量、生成并干运行自检个性化智能体、存档临时角色 |
| `env-deployer` | 否 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | 独立环境部署、中文字体与绘图依赖核验、全部外部技能代码与指令双重安全审查 |
| `data-analyst` | 否 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | 仅写工作目录、小样本测试先行、固定随机种子、反静默清洗 |
| `acceptance-auditor` | 否 | `view_file`, `run_command`, `send_message` | `inherit` | 执行合规验收（含个性化角色产物）、终稿数值原图一致性与 SVG/PNG 技术核验 |
| `project-recorder` | 否 | `view_file`, `write_to_file`, `replace_file_content`, `send_message` | `inherit` | 唯一写入 `03_records/`，维护总日志、角色修订与《项目路径映射登记表》 |
| `result-presenter` | 否 | `view_file`, `write_to_file`, `replace_file_content`, `run_command`, `send_message` | `inherit` | GitHub 技能只读预览、可编辑 SVG、不低于 300 DPI PNG、简洁清晰 PPT |
| `project-archiver` | 否 | `view_file`, `write_to_file`, `replace_file_content`, `send_message` | `inherit` | 终期三层分流归档、项目专属/临时角色封存、脱敏方法与通用技能草案 |
| `team-optimizer` | 是 | `view_file`, `write_to_file`, `replace_file_content`, `send_message` | `inherit` | 仅写 `06_optimization/`：中期/收尾缺陷分流、防过拟合、脱敏全局修订草案与回归用例 |

> 全部智能体默认 `model: inherit`，在任何账号层级下均可正常启动。如配额充足，可在审查类智能体（如 `method-critic`）按需改为 `model: pro`，在基础检索类按需改为 `model: flash`。

---

## 三、部署到远程 Linux 服务器与本地电脑

### 1. SSH 远程服务器 / 命令行客户端（`agy`）/ 网页工作区（`agy --hub`）/ 本地电脑

Antigravity 会自动读取当前机器 `~/.gemini/config/` 下的 `AGENTS.md`、`rules/*.md`、`agents/*.md` 与 `skills/*/SKILL.md`。

推荐将本目录作为**独立的私有版本控制工具（Git）仓库**管理（与所有具体科研项目分开）：

```bash
# 首次部署到任意本地电脑或远程服务器
git clone <你的私有仓库地址> ~/global-research-agents
cd ~/global-research-agents
./install.sh --init-host-env
```

然后按当前服务器实际情况编辑 `rules/host-env.md`（填写共享公共数据盘只读查询路径、作业调度系统、推荐环境工具、是否联网等）。该文件已被 `.gitignore` 排除，跨机器同步时不会互相覆盖。

- **日常更新**：在任意机器执行 `git pull`（软链接模式下立即生效）。
- **复制模式**：若某台服务器不便使用软链接，可执行 `./install.sh --copy`。
- **覆盖已有文件**：加上 `--force` 会自动以 `.bak.<时间戳>` 形式备份原文件后再安装。
- **卸载**：执行 `./install.sh --uninstall`（仅移除指向本仓库的软链接）。

### 2. 云端托管的远程对话环境（`antigravity.google.com` / `agy --remote-agent`）

云端托管环境不会读取你本地电脑的 `~/.gemini/config/`。如需在云端使用：
- 通过界面中的 **Plugins > Skills** 上传技能；
- 或将所需的规则与智能体文件放入关联 GitHub 仓库的 `.agents/` 目录中。

### 3. 远程无图形界面服务器的沙箱回退提示

本套件中智能体默认设置 `commandExecutionPolicy: sandbox`。在不支持 Linux 命令沙箱的老旧内核或特定高性能计算节点上，Antigravity 命令行客户端会自动回退为**人工审批模式（请求复核）**，保障服务器安全。

---

## 四、单项目标准目录分割（供各智能体遵守）

```text
<单个研究项目根目录>/
├── 00_plan/                              # research-planner（reviews/ 由 method-critic 审查）
├── 01_literature/
│   ├── inbox/                            # 用户手动上传的原始文献（只读保留）
│   ├── normalized/<文献编号>/             # 每篇文献独立子目录（含小于 50 兆字节补充表）
│   ├── public_meta/                      # 公共数据索引、服务器已有映射、下载申请清单
│   └── reports/                          # 文献综述与增量更新报告
├── 02_execution/
│   ├── dispatch/                         # 拆解出的 4 份核心任务单（及可选第 5 份构建任务单）
│   ├── env/                              # 环境配置、版本锁文件、字体与安全检查记录
│   ├── work/                             # data-analyst 专属目录
│   │   └── specialists/<角色标识>/        # 个性化智能体唯一写入子目录（上游对下游只读）
│   ├── specialists_archive/              # 临时或已停用个性化智能体完整定义快照（不自动加载）
│   ├── skills_archive/                   # 已停用或有缺陷的项目级外部技能存档（留作回退快照）
│   ├── acceptance/                       # 验收报告（含个性化角色产物）与终稿一致性校验报告
│   ├── final_package/                    # 经核验封装的最终结果数据包
│   └── archive/<轮次_时间戳>/             # 科学方案回退时的非原始数据归档压缩包与停用角色备份
├── 03_records/                           # project-recorder 唯一写入（含《项目路径映射登记表》）
├── 04_presentation/                      # 图文报告、SVG/PNG 原图、PPT、数据结果清单、绘图脚本
├── 05_archive/                           # project-archiver 唯一写入（终期索引、脱敏方法与技能草案）
│   └── project_agents/                   # 仅在本项目留存的临时与固化智能体及重新调用指南
├── 06_optimization/                      # team-optimizer 唯一写入（问题分流、候选技能与脱敏修订草案）
│   └── skill_candidates/                 # 外部新技能只读候选清单与 5 项对比吸收评估
└── .agents/
    ├── agents/                           # 当前项目活跃的固化型个性化智能体（不进全局）
    └── skills/                           # 本项目专属外部技能与定制（不影响全局）
```

> 项目自有原始数据路径与经用户勾选批准下载的公共原始数据路径在物理上分开，仅记录在当前项目的 `03_records/path_registry.md` 中，不写入全局配置。

---

## 五、后期优化、版本管理与回滚方法

1. **调个人风格**：只改 `rules/user-preferences.md`，不触动 `AGENTS.md` 中的核心安全底线；单个项目有特殊要求（如英文期刊投稿），直接在该项目的 `.agents/rules/` 中覆盖。
2. **先提案、再修改**：在对话中反复纠正某类通用习惯后，或使用 `/learn` 命令及项目收尾时，由智能体先输出修订草案（拟改文件名、修改前后文字对比、脱敏核查结论）；**经你明确批准后才允许写入本仓库或 `~/.gemini/config/`**。
3. **精炼维护**：常驻规则 `AGENTS.md` 严格控制在 24 千字节（KB）以内；特定场景细则下沉为按需加载的技能；新增条款优先合并或替换旧条款。
4. **变更记录与回归自检**：每次提交更新时同步更新 `CHANGELOG.md`，并按 `tests/regression-checklist.md` 做快速脱敏抽检。
5. **一键回退**：若新版本表现不佳，在仓库根目录执行 `git log --oneline` 查看稳定版本编号，使用 `git revert <提交编号>` 回退，其余服务器执行 `git pull` 即可同步恢复。
