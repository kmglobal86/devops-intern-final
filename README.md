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
8. SHA=$(git rev-parse HEAD)
9. nomad job validate -var="image_tag=${SHA}" ./nomad/nginx-app.nomad.hcl
10. nomad job plan -var="image_tag=${SHA}" ./nomad/nginx-app.nomad.hcl
11. nomad job run -check-index 152 -var="image_tag=${SHA}" ./nomad/nginx-app.nomad.hcl
12. nomad job status nginx-app

## Verification & Screenshots
- Container build, Up (healthy), /healthz (200 OK), root status (200), and docker images output:
  ![Healthcheck and Docker Verification](docs/screenshots/healthcheck-200.png)

- Consul passing health check:
  ![Consul Health Check](docs/screenshots/consul-health-check.png)

- Grafana Explore 404 logs (LogQL: {job="nginx-app"} |= "404"):
  ![Grafana Loki 404 Logs](docs/screenshots/grafana-loki-404.png)

- Sample sysinfo.sh output:
  User: kawsar (EUID:1002), Hostname: DESKTOP-RIHSF5U, Kernel: 6.18.58.1-microsoft-standard-WSL2, Date: 2026-12-23T12:45:38Z
  Disk: /dev/sdf 1007G total, 4.3G used, 952G avail (1%)
  Memory: 3.7Gi total, 1.1Gi used, 2.7Gi available, Swap: 1.0Gi free

- Nomad job plan output (SHA: 2ca08738b277bee1e08760f42bdb265584ec6d5c):
  Job: nginx-app, Task Group: web, Task: nginx -> All tasks successfully allocated (Job Modify Index: 152)

- CI ShellCheck version pin:
  .github/workflows/ci.yml:23: uses: ludeeus/action-shellcheck@2.0.0

### Nomad Deployment Health & Immutability
- **SHA-only image tags:** CI publishes `ghcr.io/<owner>/<repo>:<github.sha>` without `:latest` to enforce immutable deployments.
- **Nomad deployment health check:** Verify `nomad job status nginx-app` shows `Status = running`, allocations in `running` state with `Healthy = true`, and matching Consul service health before promoting a release.
- **Log verification doc:** Consolidated in `monitoring/loki_setup.md`.

## Task Summary
- Task 1 (Git): feature/devops-pipeline -> PR -> main -> tag v1.0.0
- Task 2 (Scripts): scripts/sysinfo.sh and scripts/healthcheck.sh
- Task 3 (Container): non-root nginx:1.27-alpine on port 8080 with /healthz
- Task 4 (CI/CD): lint, build, test, and GHCR publish in .github/workflows/ci.yml
- Task 5 (Nomad): nomad/nginx-app.nomad.hcl with Consul HTTP check and rolling update
- Task 6 (Loki): monitoring/docker-compose.yaml, configs, and loki_setup.md

## Troubleshooting
1. Non-root NGINX PID/temp errors: moved paths to /tmp in app/nginx.conf.
2. Missing executable bit from Windows: ran git update-index --chmod=+x on scripts.
3. Base image pinning: used nginx:1.27-alpine instead of latest.

## Known Limitations
- Single-node local filesystem storage for Loki.
- Default Grafana credentials for evaluation only.
- TLS termination is not enabled in the base spec.
