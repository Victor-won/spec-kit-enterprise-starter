# Feature Backlog Template

每个 Feature 必须填写：
- 用户/角色与业务问题
- 目标与非目标
- 用户故事与优先级
- 可验证验收标准（Given/When/Then）
- 数据/API/权限/审计影响
- 失败场景与边界条件
- 依赖、风险、迁移和回滚
- 测试策略与发布策略

拆分原则：
1. 一个 Feature 应形成可验证的用户价值或基础能力。
2. 避免按 Controller/表/页面机械拆分；按业务能力拆分。
3. Setup/Foundational 与用户故事阶段清晰分离。
4. 跨 Feature 的共享契约先形成基础 Feature 或 ADR。
5. 每个 Feature 尽量能独立测试、审查和发布。
