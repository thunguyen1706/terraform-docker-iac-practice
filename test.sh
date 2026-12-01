#!/usr/bin/env bash
set -euo pipefail

response=$(docker exec test-client wget -T 5 -qO- http://web/)
printf '%s\n' "$response"
if ! grep -Fq '<h1>IaC validation passed</h1>' <<< "$response"; then
  echo 'FAIL: web did not serve the bind-mounted page.' >&2
  exit 1
fi
echo 'PASS: test-client reached web by name and received the bind-mounted page.'
