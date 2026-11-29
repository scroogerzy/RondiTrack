#!/usr/bin/env bash
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT/mobile"

# Freezed does not remove generated output for removed models. Recreate this
# isolated API DTO output from source before checking the committed snapshot.
rm -f lib/core/network/data/api_contract_models.freezed.dart \
      lib/core/network/data/api_contract_models.g.dart

dart run build_runner build --delete-conflicting-outputs

cd "$ROOT"
GENERATED_STATUS="$(git status --short --untracked-files=all | grep -E '\.(g|freezed)\.dart$' || true)"
if [[ -n "$GENERATED_STATUS" ]]; then
  echo "Generated Dart files are stale, missing, or uncommitted. Regenerate and commit all generated output:" >&2
  printf '%s\n' "$GENERATED_STATUS" >&2
  exit 1
fi
