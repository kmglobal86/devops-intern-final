# DevOps Intern Final Assessment

Candidate: Md Kawsar Mia
Submission Date: 2026-12-22
Release Tag: v1.0.0

[![CI](https://github.com/kmglobal86/devops-intern-final/actions/workflows/ci.yml/badge.svg)](https://github.com/kmglobal86/devops-intern-final/actions/workflows/ci.yml)

## Architecture
Source (GitHub) -> CI (GitHub Actions) -> Registry (GHCR) -> Orchestration (Nomad + Consul) -> Logging (Promtail -> Loki -> Grafana)

## Prerequisites
- Docker 24.x+
- Nomad 1.8.x
- Consul 1.19.x
- ShellCheck 0.10.x

## Quick Start
1. git clone https://github.com/kmglobal86/devops-intern-final.git
2. cd devops-intern-final
3. chmod +x scripts/sysinfo.sh scripts/healthcheck.sh
4. ./scripts/sysinfo.sh
5. docker build --build-arg BUILD_SHA=local -t devops-intern-final:local ./app
6. docker run -d --name nginx-app -p 8080:8080 devops-intern-final:local
7. ./scripts/healthcheck.sh http://localhost:8080/healthz

## Verification & Screenshots
- Container build, `Up (healthy)`, `/healthz` (`200 OK`), root status (`200`), and `docker images` output:
  ![Healthcheck and Docker Verification](docs/screenshots/healthcheck-200.png)

## Task Summary
- Task 1 (Git): feature/devops-pipeline -> PR -> main -> tag v1.0.0
- Task 2 (Scripts): scripts/sysinfo.sh and scripts/healthcheck.sh
- Task 3 (Container): non-root nginx:1.27-alpine on port 8080 with /healthz
- Task 4 (CI/CD): lint, build, test, and GHCR publish in .github/workflows/ci.yml
- Task 5 (Nomad): nomad/nginx-app.nomad.hcl with Consul HTTP check and rolling update
- Task 6 (Loki): monitoring/docker-compose.yaml, configs, and monitoring/loki_setup.md

## Troubleshooting
1. Non-root NGINX PID/temp errors: moved paths to /tmp in app/nginx.conf.
2. Missing executable bit from Windows: ran git update-index --chmod=+x on scripts.
3. Base image pinning: used nginx:1.27-alpine instead of latest.

## Known Limitations
- Single-node local filesystem storage for Loki.
- Default Grafana credentials for evaluation only.
- TLS termination is not enabled in the base spec.
