#!/usr/bin/env sh
set -eu
docker compose up -d --build
echo "Open http://localhost:8080 in your browser."
docker compose ps
