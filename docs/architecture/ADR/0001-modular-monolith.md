# ADR-0001: Adopt modular monolith

- Status: Accepted
- Context: 初期团队规模和业务边界尚未证明需要微服务。
- Decision: Web/API 分开部署；NestJS 内按领域模块化，数据库优先共享 PostgreSQL schema 并保持领域所有权。
- Consequences: 降低分布式运维复杂度；模块边界必须通过依赖规则与代码审查维护。未来拆分需以独立扩缩容、团队自治或故障隔离证据为依据。
