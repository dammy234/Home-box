#!/usr/bin/env bash
set -e
name="$1"
echo "== docker ps =="; docker ps --filter "name=^/${name}$" --format "table {{.Names}}\t{{.Image}}\t{{.Status}}\t{{.Ports}}"
echo
echo "== ports =="; docker port "$name" 2>/dev/null || true
echo
echo "== mounts =="; docker inspect -f '{{range .Mounts}}{{println .Type .Source "->" .Destination}}{{end}}' "$name" 2>/dev/null || true
echo
echo "== networks =="; docker inspect -f '{{range $k,$v := .NetworkSettings.Networks}}{{println $k}}{{end}}' "$name" 2>/dev/null || true
