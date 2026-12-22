# 数据库与 API 规范

## API
- Prefix：`/api/v1`。
- JSON 字段使用 camelCase。
- 列表接口统一 `page`、`pageSize`、`sort`、`filter`，并限制最大 pageSize。
- 成功响应优先使用 `{ data, meta? }`；错误响应使用 `{ code, message, requestId? }`。
- DTO 与持久化模型分离；禁止将 Drizzle row 直接作为公共 API 契约。
- 变更遵循兼容优先：先新增可选字段，再迁移消费者，最后移除旧字段。

## PostgreSQL / Drizzle
- 主键策略按业务统一（UUID/ULID 二选一并记录 ADR）。
- 外键、唯一约束、检查约束尽量下沉数据库。
- 时间统一存 UTC；展示层转换时区。
- 所有索引需对应查询场景；避免无依据堆索引。
- Migration 需包含升级影响、锁表风险、数据回填、回滚/前滚策略。
- 大表变更采用 expand-migrate-contract。

## Redis
- Key 格式：`<app>:<env>:<domain>:<resource>:<id>:v<version>`。
- 设置 TTL；避免无界缓存。
- 缓存失效策略与写入流程同 Feature 设计。
