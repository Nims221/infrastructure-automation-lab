# Architecture

The local lab uses two containers.

## Target

An Ubuntu 24.04 container exposes:

- SSH on container port `22`;
- Nginx on container port `80`.

Host mappings:

```text
localhost:2222 → target:22
localhost:8080 → target:80
```

## Controller

The Ansible controller uses a Python container and mounts the repository at `/workspace`.

It connects to the target over the Compose network using:

```text
target:22
```

The bootstrap account exists only to let configuration management start. The playbook then
applies the managed state.

## Why containers?

They make the target:

- disposable;
- reproducible;
- safe to rebuild;
- suitable for CI integration tests.

This is a configuration-management lab, not a claim that Docker containers should replace
virtual machines for normal server administration.
