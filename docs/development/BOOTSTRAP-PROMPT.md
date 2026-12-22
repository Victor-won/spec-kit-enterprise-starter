# 项目初始化 Prompt

请先阅读 `AGENTS.md`、`.specify/memory/constitution.md`、`docs/product/PRD.md`、`docs/architecture/`。
当前目标是完成 F-001 Repository Bootstrap，不要提前实现认证或业务功能。

请按以下约束执行：
- 使用 pnpm workspace。
- apps/web 使用 React + Next.js App Router + TypeScript strict。
- apps/api 使用 NestJS + TypeScript。
- apps/api 使用 Drizzle ORM + PostgreSQL；migration 必须可生成、可审查、可重放。
- Redis 只建立连接配置与 health/readiness 检查，不提前引入复杂队列业务。
- packages/contracts 存放跨端 schema/type，不耦合 NestJS 或 Drizzle。
- Docker Compose 提供 PostgreSQL 与 Redis。
- 提供 `.env.example` 和启动文档，不提交真实密钥。
- 提供 lint、typecheck、unit test、build 的可执行脚本与 CI。
- Web 不直连 PostgreSQL；业务规则由 NestJS 承载。
- 不擅自添加微服务、Kubernetes、消息总线等非必要基础设施。

先检查仓库现状与脚手架完整性，再实现。完成后执行真实验证，生成 `docs/templates/ACCEPTANCE-REPORT.md` 的本 Feature 记录，明确未执行的检查。
