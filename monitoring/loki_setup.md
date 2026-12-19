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

## 2. Labels Applied
- job: nginx-app
- container: Docker container name (stripped of leading /)
- service: Docker Compose service name

## 3. Verifying Ingestion with LogQL
1. Add Loki datasource in Grafana using http://loki:3100.
2. Send sample traffic:
   - curl -i http://localhost:8080/
   - curl -i http://localhost:8080/missing-path
3. Run in Explore:
   - {job="nginx-app"}
   - {job="nginx-app"} |= "404"

## 4. Issues Encountered & Resolutions
- Permission denied on /var/run/docker.sock: verified volume mount and docker group membership.
- Grafana could not reach Loki: switched datasource URL to internal Docker hostname http://loki:3100.