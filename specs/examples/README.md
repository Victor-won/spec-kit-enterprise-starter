# Example Feature seed

建议第一个 Feature 从 `F-001 Repository Bootstrap` 开始。
Feature 示例 Prompt：

`/speckit-specify 建立项目基础工程：pnpm workspace Monorepo，包含 Next.js React Web、NestJS API、contracts package、PostgreSQL + Drizzle migration、Redis 连接配置、Docker Compose、环境变量校验、基础 CI。验收必须覆盖本地启动、health endpoint、数据库迁移可重放、lint/typecheck/test/build。不要在本 Feature 实现登录或业务 CRUD。`

随后依次执行：
`/speckit-clarify` → `/speckit-plan` → `/speckit-checklist` → `/speckit-tasks` → `/speckit-analyze` → `/speckit-implement` → `/speckit-converge`。
