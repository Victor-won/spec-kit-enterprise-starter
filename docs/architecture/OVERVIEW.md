# 总体技术架构

## 1. 架构风格
采用 pnpm Monorepo + 模块化单体。Next.js 提供用户界面；NestJS 承载业务用例与领域规则；PostgreSQL 持久化；Redis 提供缓存、限流、分布式协调和后台任务基础设施。

## 2. 请求链路
Browser → Next.js → NestJS `/api/v1` → Application/Domain → Repository(Drizzle) → PostgreSQL
                                             ↘ Redis / Queue / External Providers

浏览器不得直连数据库。Next.js Server Components 如需服务端取数，也应通过明确的服务端 API client 访问 NestJS，避免绕过授权与审计。

## 3. 目录边界
- `apps/web`: 页面、组件、前端状态、API client。
- `apps/api`: NestJS composition root、领域模块、HTTP adapter。
- `packages/contracts`: 共享 DTO/schema/type；避免导出服务端实体或 ORM schema。
- `packages/config-*`: 共享工具配置。
- `docs`: 产品、架构、ADR、运维手册。
- `specs`: Feature 规格与实施证据。

## 4. NestJS 模块内部结构（建议）
```text
src/modules/<domain>/
  domain/          # entities, value objects, policies, domain services
  application/     # use cases, ports, command/query handlers
  infrastructure/  # Drizzle repositories, external adapters
  presentation/    # controllers, request/response DTOs
  <domain>.module.ts
```
简单 CRUD 可适度简化，但不能让 Controller 直接承载复杂业务规则。

## 5. 数据与事务
- Drizzle schema 按领域拆分。
- Migration 必须提交版本控制，CI 执行 migration check。
- 多步骤业务写入通过事务维护一致性。
- 对并发更新定义乐观锁/唯一约束/幂等策略。
- 软删除、租户隔离、审计字段按业务要求显式设计。

## 6. Redis 使用边界
- Cache-aside：明确 key namespace、TTL、失效策略。
- Rate limit：按用户/IP/组织等维度定义策略。
- Queue：明确 job idempotency key、attempts、backoff、dead-letter、监控。
- 不把 Redis 当作业务主数据库。

## 7. 安全
- 所有输入在边界校验。
- 授权在 API 服务端执行，拒绝默认优先。
- 密码使用成熟密码哈希算法；Token/Session 生命周期在认证 Feature 中定义。
- Cookie、CORS、CSRF、XSS、SQL injection、SSRF、文件上传风险逐项评估。
- 日志脱敏，密钥通过部署环境注入。

## 8. 可观测性
- 每个请求生成/传播 request-id。
- 结构化日志包含 service、env、requestId、actorId（可用时）、duration、errorCode。
- 指标至少覆盖请求量、错误率、延迟、队列积压、DB 连接池。
- 关键业务动作写审计事件。

## 9. 部署拓扑
开发：Docker Compose 提供 PostgreSQL + Redis，Web/API 本地热更新。
生产：Web 与 API 可独立构建部署；PostgreSQL/Redis 使用托管或高可用服务；migration 作为受控发布步骤。
