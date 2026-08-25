# Idempotence

Idempotence means that once a host already matches the desired configuration, applying the
same automation again should make no unnecessary changes.

## Manual check

First run:

```bash
ansible-playbook ansible/playbooks/site.yml
```

Second run:

```bash
ansible-playbook ansible/playbooks/site.yml
```

The second recap should ideally show:

```text
changed=0
failed=0
```

## Why it matters

Without idempotence:

- pipelines create configuration drift;
- repeated deployments become risky;
- troubleshooting becomes harder;
- automation behaves like a script instead of desired-state management.

This lab uses Ansible modules whenever possible and only uses commands where the container
environment does not expose a normal init system.
