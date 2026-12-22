# Project Constitution

**Project:** Enterprise Application Starter
**Status:** Active
**Version:** 1.0.0

## 1. Product and architecture principles

- User value first: every feature must identify its user, problem, outcome, and measurable acceptance criteria.
- Modular monolith by default: domain modules have explicit boundaries; introduce distributed services only with documented operational and scaling evidence.
- Contract-first integration: Web/API boundaries use versioned DTOs and stable error contracts.
- Next.js is the presentation/BFF edge only where justified; NestJS owns business rules and authoritative data access.
- PostgreSQL is the system of record. Redis is ephemeral infrastructure unless a feature explicitly documents durability semantics.

## 2. Engineering principles

- TypeScript strict mode is mandatory. Avoid `any`; justify unavoidable unsafe casts.
- Domain logic must not depend on HTTP controllers, framework decorators, or persistence adapters.
- NestJS modules are organized by business domain, not by technical file type alone.
- Drizzle schema and reviewed SQL migrations are the source of truth for database changes.
- No destructive production migration without a reviewed rollout/rollback plan.
- Validate all external input at system boundaries; normalize and encode output safely.
- Secrets must come from environment/secret manager; never commit credentials.
- Use structured logs with request/correlation IDs; never log passwords, tokens, or sensitive payloads.

## 3. API and data principles

- APIs are versioned under `/api/v1`.
- Use consistent pagination, filtering, sorting, error codes, and idempotency semantics.
- Enforce authorization on the server for every protected resource and action.
- Tenant/org-scoped records must be queried with the scope predicate; do not rely on UI filtering.
- Transactions must cover multi-record invariants.
- Redis cache keys require namespace, version, and ownership scope; define TTL and invalidation.
- Queue jobs must be idempotent, observable, retry-bounded, and have a dead-letter strategy.

## 4. Quality principles

- Every acceptance criterion maps to at least one test or an explicitly approved manual test.
- Unit tests cover domain rules; integration tests cover database/cache/queue adapters; E2E tests cover critical user journeys.
- Security-sensitive changes require authentication, authorization, abuse, and negative-path tests.
- No merge with failing lint, typecheck, tests, build, migration validation, or security checks.
- Do not claim a command/test passed unless it was actually executed and its exit status observed.
- Convergence is not a substitute for CI, code review, staging validation, or product acceptance.

## 5. Spec-Driven Development principles

- Project PRD and architecture documents are long-lived project-level sources.
- Each independently deliverable capability has its own Feature Spec, Plan, Tasks, and verification evidence.
- Specify defines what/why; Plan defines how; Tasks define ordered work.
- Resolve material ambiguity before planning. Analyze artifacts before implementation.
- Implement tasks in dependency order. Converge until no material spec/plan/task gap remains.
- Scope changes update the owning artifact first; do not silently drift implementation.
- Keep Feature scope small enough to review, test, and release independently.

## 6. Collaboration and change control

- Claude Code and Codex share the same repository artifacts and must follow `AGENTS.md` and `CLAUDE.md`.
- One active writer per feature branch; parallel agents must use isolated worktrees and non-overlapping file ownership.
- Shared schema/API contracts are changed by an explicitly assigned owner and communicated before dependent implementation.
- Every PR includes scope, linked Feature, test evidence, migration impact, security impact, and rollback notes.
- ADRs record consequential architecture decisions and supersede stale assumptions.

## 7. Definition of Done

A Feature is done only when:
1. Acceptance criteria are implemented.
2. Required tests pass and evidence is recorded.
3. Authorization and negative paths are verified.
4. Database migrations are reviewed and reproducible.
5. Observability and operational behavior are adequate.
6. Documentation and API contracts are updated.
7. `/speckit-converge` reports no remaining gaps.
8. CI, code review, and product acceptance gates pass.
