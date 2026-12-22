#!/usr/bin/env bash
set -euo pipefail

echo "== Feature verification =="
pnpm lint
pnpm typecheck
pnpm test
pnpm build

echo "Verification commands completed successfully."
echo "Run integration/E2E tests and migration checks for features that require them."
