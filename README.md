# Spec Kit Enterprise Starter

企业级 Spec-Driven Development 模板：React + Next.js + NestJS + Drizzle ORM + PostgreSQL + Redis。

## 1. 初始化

```bash
# 需要 uv、Node.js LTS、pnpm、Docker
uv tool install specify-cli
specify init . --here --integration claude
specify check

# 若同时使用 Codex，按当前 Specify CLI 支持的 integration 方式添加/切换；
# 不要手工复制 Spec Kit 生成的技能文件覆盖现有版本。
pnpm install
cp .env.example .env
docker compose up -d postgres redis
pnpm db:generate
pnpm db:migrate
pnpm dev
```

> Spec Kit 命令在 Claude Code/Codex 对话中执行，不是在终端执行。不同 Agent 的命令前缀可能不同，以 `specify check` 和当前 integration 生成的技能为准。

## 2. 第一次运行顺序

1. 阅读并确认 `.specify/memory/constitution.md`。
2. 完善 `docs/product/PRD.md`、`docs/product/ROADMAP.md`。
3. 完善 `docs/architecture/` 下的架构决策。
4. 使用 `docs/development/FEATURE-BACKLOG.md` 选择首个 Feature。
5. 在 Agent 对话中运行 `/speckit-specify`，按完整流程推进：Clarify → Plan → Checklist → Tasks → Analyze → Implement → Converge。
6. 通过 CI 与人工验收后合并。

## 3. 常用命令

```bash
pnpm dev
pnpm build
pnpm lint
pnpm typecheck
pnpm test
pnpm test:e2e
pnpm db:generate
pnpm db:migrate
pnpm db:studio
pnpm verify
```

## 4. 仓库分层

- `apps/web`: Next.js App Router + React。
- `apps/api`: NestJS HTTP API。
- `packages/contracts`: 跨端 DTO / schema / API contract（不放业务实现）。
- `packages/config-*`: 共享配置。
- `docs/product`: 项目级 PRD、路线图、术语表。
- `docs/architecture`: 总体架构、数据、安全、ADR。
- `specs`: 每个 Feature 的 Spec Kit 工件。
- `.specify/memory`: Constitution。

## 5. 关键约定

- 优先模块化单体，不因技术栈天然拆微服务。
- Next.js 不直接访问业务数据库；浏览器与 Next.js 通过 NestJS API 访问业务数据。
- Drizzle schema 与 migration 是数据库结构事实来源；生产环境只执行已审查 migration。模板含示例 schema/连接模块，真实项目需按领域扩展并注册生命周期关闭逻辑。
- Redis 不作为唯一持久化来源；缓存可重建，队列任务需幂等。
- 每个 Feature 必须有验收标准、负向用例、权限用例和可执行测试。
- 不允许 Agent 声称执行了未实际运行的命令或测试。
- `.specify/feature.json` 是 Spec Kit 当前 Feature 状态；切换 Git 分支不等于切换活动 Feature。

## 6. 技术版本

本模板使用宽松的兼容版本范围作为起点。项目初始化时应锁定 Node/pnpm 与依赖版本，并通过 lockfile 固化。升级框架、ORM 或数据库驱动时，先做兼容性验证。
