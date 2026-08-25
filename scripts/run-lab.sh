#!/usr/bin/env bash
set -euo pipefail

echo "==> Building target"
docker compose up -d --build target

echo "==> Applying and verifying Ansible configuration"
docker compose run --rm ansible

echo "==> Idempotence check"
output="$(docker compose run --rm ansible sh -lc \
  "ansible-playbook ansible/playbooks/site.yml")"
printf '%s\n' "$output"

if ! grep -q "changed=0" <<<"$output"; then
  echo "Idempotence check failed."
  exit 1
fi

echo "==> HTTP health check"
curl --fail http://localhost:8080/health

echo
echo "Infrastructure automation lab passed."
