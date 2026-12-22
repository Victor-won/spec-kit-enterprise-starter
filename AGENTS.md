# Instructions for coding agents

Read in this order before changing code:
1. `.specify/memory/constitution.md`
2. `docs/product/PRD.md` and relevant roadmap section
3. `docs/architecture/OVERVIEW.md` and relevant ADRs
4. Current `specs/<feature>/spec.md`, `plan.md`, `tasks.md`, checklists

Rules:
- Do not implement a feature without an approved current Feature Spec and Tasks.
- Do not infer missing product behavior. Ask a focused clarification question or record an explicit assumption.
- Keep changes inside the Feature scope. Do not opportunistically refactor unrelated modules.
- Before editing, inspect current code, package scripts, tests, and git diff.
- Never overwrite user changes. Never reset, clean, force-push, or run destructive commands without explicit approval.
- Do not edit generated migration SQL to hide schema drift. Generate, inspect, and test migrations.
- Do not expose secrets in output, logs, fixtures, screenshots, or commits.
- Run the narrowest relevant tests during development, then required verification before completion.
- Report exact commands, pass/fail status, skipped checks, known risks, and changed files.
- If blocked, stop and explain; do not fabricate completion.
