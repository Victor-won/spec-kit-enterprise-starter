# 自动化验收规范

## 1. Quality gates
最低门禁：
1. Dependency install reproducible（lockfile）。
2. Lint。
3. Typecheck。
4. Unit tests。
5. Integration tests（涉及 DB/Redis/外部适配器）。
6. E2E tests（关键用户旅程）。
7. Production build。
8. Migration validation/replay。
9. Dependency/container/security scan（按组织 CI 策略）。

## 2. Feature traceability
每个 FR/AC 必须映射：
`Requirement → Task → Test case → CI evidence → Review decision`。

## 3. 测试分层
- Unit：纯领域规则、权限策略、状态机。
- Integration：Drizzle repository、事务、Redis、队列适配器。
- Contract：API request/response schema 与兼容性。
- E2E：登录、关键业务流程、权限拒绝、异常路径。
- Manual：只用于自动化成本过高的体验/运营验证，必须记录步骤和证据。

## 4. 必测负向场景
- 未认证访问受保护 API。
- 已认证但无权限访问。
- 跨用户/跨组织访问资源（IDOR/tenant escape）。
- 非法输入、重复提交、并发更新。
- 依赖超时、Redis 不可用、队列重试/重复消费。
- 过期/撤销会话、资源已删除或状态不允许操作。

## 5. PR 验收要求
PR 描述包含 Feature、需求范围、迁移影响、权限影响、测试命令/结果、风险和回滚方案。
不允许以“AI 已检查”替代可重复的测试证据。
