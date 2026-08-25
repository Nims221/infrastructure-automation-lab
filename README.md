<div align="center">

# Infrastructure Automation Lab

### Ansible • Linux • Nginx • Users • Security • Idempotence • CI

A practical infrastructure automation project that provisions a Linux target
with **Ansible**, validates the result, and checks automation quality in CI.

[![Automation CI](https://github.com/Nims221/infrastructure-automation-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/Nims221/infrastructure-automation-lab/actions/workflows/ci.yml)

</div>

---

## Objective

This repository demonstrates how to move from manual server administration to
**repeatable, version-controlled infrastructure configuration**.

The automation configures a disposable Linux target with:

- baseline packages;
- hostname and timezone facts;
- managed admin group and user;
- SSH hardening settings;
- Nginx installation and configuration;
- a custom landing page;
- validation checks;
- idempotence verification;
- CI validation with `ansible-lint` and `yamllint`.

The operating principle is:

**Describe → Apply → Verify → Re-apply → Confirm idempotence**

---

## Architecture

```mermaid
flowchart LR
    A[Ansible Controller] -->|SSH| B[Ubuntu Target]
    B --> C[Common Baseline]
    B --> D[Users & Groups]
    B --> E[Nginx]
    B --> F[Security Baseline]
    E --> G[HTTP :8080]
    H[GitHub Actions] --> I[Lint + Syntax]
    H --> J[Integration Test]
    J --> B
```

---

## What gets automated

### Common baseline

- essential packages;
- useful administration tools;
- deterministic package state.

### Users

- `opsadmin` group;
- managed `devops` user;
- sudo access through `/etc/sudoers.d/devops`.

### Nginx

- Nginx package;
- custom virtual host;
- generated landing page;
- configuration test;
- process startup/reload;
- HTTP validation.

### Security baseline

- hardened SSH options:
  - root login disabled;
  - empty passwords disabled;
  - X11 forwarding disabled;
  - authentication attempts limited;
  - idle client controls configured.

> The disposable Docker target keeps password authentication available for the lab bootstrap
> account so repeated Ansible runs remain testable. A production implementation should use
> SSH keys or another managed authentication mechanism and then disable password authentication.

---

## Repository structure

```text
infrastructure-automation-lab/
├── .github/workflows/ci.yml
├── ansible/
│   ├── ansible.cfg
│   ├── group_vars/all.yml
│   ├── inventory/hosts.ini
│   ├── playbooks/
│   │   ├── site.yml
│   │   └── verify.yml
│   └── roles/
│       ├── common/
│       ├── users/
│       ├── nginx/
│       └── security/
├── docker/
│   ├── controller/
│   │   └── Dockerfile
│   └── target/
│       └── Dockerfile
├── docs/
│   ├── architecture.md
│   └── idempotence.md
├── scripts/
│   ├── run-lab.ps1
│   └── run-lab.sh
├── compose.yaml
├── requirements.txt
└── README.md
```

---

## Prerequisites

Local Windows workflow:

- Docker Desktop;
- PowerShell;
- Git.

You do **not** need Ansible installed directly on Windows. The controller runs in a container.

---

## Run locally on Windows

From PowerShell:

```powershell
docker compose up -d --build target
docker compose run --rm ansible
```

Then verify:

```powershell
curl.exe http://localhost:8080
```

For the full automated workflow:

```powershell
.\scripts\run-lab.ps1
```

---

## Run locally on Linux / WSL

```bash
chmod +x scripts/run-lab.sh
./scripts/run-lab.sh
```

---

## Idempotence

A core infrastructure-as-code property is that applying the same desired state twice
should not keep changing the server.

The lab runs the main playbook twice.

The second run should finish with:

```text
changed=0
failed=0
```

See [`docs/idempotence.md`](docs/idempotence.md).

---

## CI pipeline

On every push and pull request, GitHub Actions performs:

```text
YAML lint
    ↓
Ansible lint
    ↓
Syntax check
    ↓
Build disposable Linux target
    ↓
Apply playbook
    ↓
Verify configuration
    ↓
Apply playbook again
    ↓
Check idempotence
```

This proves that the automation is not only syntactically valid, but can configure a real Linux target.

---

## Engineering choices

- roles split by responsibility;
- variables centralized in `group_vars`;
- no production secrets committed;
- disposable Docker target;
- SSH-based automation instead of local-only execution;
- handlers for Nginx changes;
- explicit verification playbook;
- idempotence check;
- linting in CI;
- no claim of cloud deployment without real cloud infrastructure.

---

## Next production improvements

A production evolution could add:

- Ansible Vault;
- SSH key rotation;
- real inventory per environment;
- dynamic cloud inventory;
- firewall policy;
- TLS certificates;
- monitoring agent;
- log forwarding;
- Molecule testing;
- Terraform provisioning before Ansible configuration.

---

## Author

**Abdou Nimaga**

Infrastructure • DevOps • Application Development

[Portfolio](https://nims221.github.io/) · [LinkedIn](https://www.linkedin.com/in/abdou-nimaga/)
