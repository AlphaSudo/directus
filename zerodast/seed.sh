#!/usr/bin/env bash
set -euo pipefail

BASE_URL="${1:-http://localhost:8055}"

echo "Waiting for Directus to be ready..."
for i in $(seq 1 60); do
  if curl -sf "${BASE_URL}/server/health" >/dev/null 2>&1; then
    echo "Directus is ready"
    break
  fi
  echo "Waiting... ($i)"
  sleep 3
done

echo "Testing admin login..."
LOGIN_RESPONSE=$(curl -sS "${BASE_URL}/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@zerodast.local","password":"Admin123!"}' 2>&1) || true

if echo "$LOGIN_RESPONSE" | grep -q "access_token"; then
  echo "Admin login verified -- access token obtained"
else
  echo "WARNING: login response: $(echo "$LOGIN_RESPONSE" | head -c 200)"
fi
