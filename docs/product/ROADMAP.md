# Feature Roadmap

> 下列顺序是建议依赖关系，不代表必须一次性全部实现。

| ID | Feature | 优先级 | 依赖 | 交付结果 |
|---|---|---:|---|---|
| F-001 | Repository Bootstrap | P0 | - | Monorepo、Web/API、基础 CI、Docker |
| F-002 | Health & Observability | P0 | F-001 | Health、日志、request-id |
| F-003 | Database Foundation | P0 | F-001 | Drizzle、migration 流程 |
| F-004 | Authentication | P0 | F-003 | 登录、刷新、退出、会话撤销 |
| F-005 | User Profile & Management | P1 | F-004 | 用户资料与管理 |
| F-006 | Organization & Membership | P1 | F-004 | 组织、成员、邀请 |
| F-007 | RBAC Authorization | P1 | F-006 | 角色、权限、资源级授权 |
| F-008 | Core Domain CRUD | P1 | F-007 | 项目实际核心业务对象 |
| F-009 | Search & Filtering | P2 | F-008 | 搜索、筛选、分页 |
| F-010 | Audit Log | P1 | F-004 | 关键操作审计 |
| F-011 | Notifications | P2 | F-004 | 站内/邮件等通知 |
| F-012 | Background Jobs | P2 | F-001 | Redis 队列、重试、死信 |
| F-013 | Admin Console | P2 | F-005,F-007 | 平台运营界面 |
| F-014 | Production Readiness | P0 | 全部 | 安全、压测、部署、备份恢复 |

Feature ID 是项目路线图标识；Spec Kit 生成的目录名/编号以工具实际输出为准。
