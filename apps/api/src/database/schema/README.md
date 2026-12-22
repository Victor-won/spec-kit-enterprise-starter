# Drizzle schema

业务 schema 按领域拆分，例如 `identity.schema.ts`、`projects.schema.ts`。
所有表必须包含主键、创建/更新时间；涉及多租户的数据必须明确 tenant/org 隔离键。
Migration 由 `drizzle-kit generate` 生成，必须审查 SQL 后提交。
