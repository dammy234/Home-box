#!/usr/bin/env bash
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
for d in "$ROOT"/stacks/*; do
  [ -d "$d" ] || continue
  [ -f "$d/docker-compose.yml" ] || continue
  echo "==> Starting $(basename "$d")"
  (cd "$d" && "$ROOT/scripts/compose.sh" up -d)
done
