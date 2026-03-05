#!/usr/bin/env bash
set -e
if docker compose version >/dev/null 2>&1; then
  exec docker compose "$@"
elif command -v docker-compose >/dev/null 2>&1; then
  exec docker-compose "$@"
else
  echo "No compose found. Install docker compose plugin or docker-compose." >&2
  exit 1
fi
