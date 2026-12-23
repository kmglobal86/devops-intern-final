# Loki, Promtail, and Grafana Setup

## Overview
Aggregates NGINX container logs into Grafana Loki via Promtail and visualizes them in Grafana.

## 1. Starting the Stack
From the repository root:
- cd monitoring
- docker compose up -d
- docker compose ps

Endpoints:
- Loki: http://localhost:3100
- Grafana: http://localhost:3000 (admin / admin)
- Grafana Data Source: loki (http://loki:3100, connected)

## 2. Labels Applied & Observed
Configured labels:
- job: nginx-app
- container: Docker container name (stripped of leading /)
- service: Docker Compose service name
- nomad_alloc_id: mapped from __meta_docker_container_label_nomad_alloc_id in monitoring/promtail-config.yaml

Observed in Grafana Explore:
- container: nginx-dc5763a0-985e-b056-19c1-3ac796f2742b
- service: grafana, loki, promtail
- service_name: nginx-dc5763a0-985e-b056-19c1-3ac796f2742b

## 3. Verifying Ingestion with LogQL
1. Add Loki datasource in Grafana using http://loki:3100.
2. Send sample traffic:
   - curl -i http://localhost:8080/
   - curl -i http://localhost:8080/missing-path
3. Run in Explore:
   - {job="nginx-app"}
   - {job="nginx-app"} |= "404"

Sample 404 Log Result:
2026-12-23 18:05:10.623  172.17.0.1 - - [23/Dec/2026:12:05:10 +0000] "GET /does-not-exist-check HTTP/1.1" 404 153 "-" "curl/8.5.0"

Evidence Screenshot:
- docs/screenshots/grafana-loki-404.png

## 4. Issues Encountered & Resolutions
- Permission denied on /var/run/docker.sock: verified volume mount and docker group membership.
- Grafana could not reach Loki: switched datasource URL to internal Docker hostname http://loki:3100.