# Claude Code / Codex 协作规范

## 1. Single source of truth
- `AGENTS.md` 是仓库通用规则。
- `CLAUDE.md`、`CODEX.md` 只做 Agent 入口说明，不复制另一套冲突规则。
- `.specify/memory/constitution.md` 是工程治理原则。
- 当前 Feature 的 `spec.md`、`plan.md`、`tasks.md` 是该 Feature 的实施事实来源。

## 2. 角色建议
- Product/Tech Lead：需求范围、优先级、验收标准、ADR 审批。
- Claude Code：可负责 Spec/Plan/Tasks 生成、跨模块实现或复杂重构。
- Codex：可负责独立任务实现、测试补齐、静态审查、缺陷复现。
- 人类 Reviewer：批准需求、数据库迁移、安全敏感逻辑和最终合并。

角色是建议，不是工具限制；每个 Feature 必须明确唯一最终责任人。

## 3. 并行规则
- 同一个 Feature 只能有一个 Agent 修改共享文件，除非已明确文件所有权。
- 并行任务使用独立 Git worktree/分支。
- 禁止两个 Agent 同时修改同一 migration、contract、package manifest 或 lockfile。
- 合并前先同步主分支，重新运行相关测试。
- Agent 不得自行切换/覆盖另一个 Agent 的 active feature metadata。

## 4. Handoff 格式
每次交接必须说明：
- Feature ID / branch / worktree
- 已完成任务 ID
- 修改文件与关键决策
- 已运行命令及真实结果
- 未完成任务、风险、阻塞项
- 下一步允许修改的文件范围

## 5. Active Feature 安全
Spec Kit 通过 `.specify/feature.json` 等状态确定当前活动 Feature；Git checkout 本身不保证切换活动 Feature。执行工作流前核对该状态与当前分支。不要在多个 worktree 共享同一可变 Spec Kit 状态目录的情况下并行执行工作流。
