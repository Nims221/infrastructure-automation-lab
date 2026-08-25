$ErrorActionPreference = "Stop"

Write-Host "==> Building target"
docker compose up -d --build target

Write-Host "==> Applying and verifying Ansible configuration"
docker compose run --rm ansible

Write-Host "==> Idempotence check"
$output = docker compose run --rm ansible sh -lc "ansible-playbook ansible/playbooks/site.yml"
$output | Write-Host

$outputText = $output -join "`n"

if ($outputText -notmatch "changed=0") {
    throw "Idempotence check failed: expected changed=0 on second application."
}

Write-Host "==> HTTP health check"
curl.exe --fail http://localhost:8080/health

Write-Host ""
Write-Host "Infrastructure automation lab passed."
