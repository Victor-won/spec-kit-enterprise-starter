# 安全基线

- 身份认证与授权分离；认证成功不代表资源访问授权。
- 每个资源访问执行对象级授权（防 IDOR）。
- 默认拒绝；权限校验在服务端。
- 登录、验证码、密码重置等敏感入口实施速率限制与滥用防护。
- Cookie 策略明确 HttpOnly、Secure、SameSite、Domain、Path。
- 处理 CSRF、XSS、CORS、SSRF、注入、开放重定向、文件上传。
- 机密信息禁止进入 Git、日志、测试快照和 Agent 提示词。
- 依赖漏洞、容器镜像、License 在 CI 中按风险策略扫描。
- 安全事件需记录 actor、action、target、result、timestamp、requestId；避免记录凭证。
