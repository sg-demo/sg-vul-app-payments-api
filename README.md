# sg-vul-app-payments-api

Payments api: a service in the fictional sg-vul-app platform (Sourcegraph demo data).

- Owner: `team-payments`
- Version: 3.2.0
- Release branch: `release/3.1`

## Build

```
docker build -t payments-api .
```

## Local development

Use `Dockerfile.dev` (or the devcontainer) for a hot-reload JVM with a debug port on 5005.
