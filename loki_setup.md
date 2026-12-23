# Loki & Grafana Setup (Log Verification)

## Data Source Configuration
- Grafana Data Source: loki
- URL: http://loki:3100
- Status: Data source successfully connected.

## Labels Observed in Grafana Explore
- job: nginx-app
- container: nginx-dc5763a0-985e-b056-19c1-3ac796f2742b
- service: grafana, loki, promtail
- service_name: nginx-dc5763a0-985e-b056-19c1-3ac796f2742b

## LogQL Query for 404 Verification
{job="nginx-app"} |= "404"

## Sample 404 Log Result
2026-12-23 18:05:10.623  172.17.0.1 - - [23/Dec/2026:12:05:10 +0000] "GET /does-not-exist-check HTTP/1.1" 404 153 "-" "curl/8.5.0"

## Evidence Screenshot
- Grafana Explore 404 logs: docs/screenshots/grafana-loki-404.png
