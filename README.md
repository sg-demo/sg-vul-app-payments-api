# sg-vul-app-payments-api

![ci](https://github.com/sg-demo/sg-vul-app-payments-api/actions/workflows/ci.yml/badge.svg) ![license](https://img.shields.io/badge/license-internal-lightgrey)

Payments api: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-payments`
- Version: 3.2.0

## Build

```
docker build -t payments-api .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.

## Operations

Helm values live in `deploy/values.yaml`. Page `team-payments` for incidents.
