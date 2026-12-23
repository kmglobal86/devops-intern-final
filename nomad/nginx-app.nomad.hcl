variable "image_tag" {
  type        = string
  description = "Docker image tag (commit SHA) to deploy from GHCR"
}

job "nginx-app" {
  datacenters = ["dc1"]
  type        = "service"

  update {
    max_parallel     = 1
    min_healthy_time = "10s"
    healthy_deadline = "2m"
    auto_revert      = true
  }

  group "web" {
    count = 1

    network {
      port "http" {
        to = 8080
      }
    }

    restart {
      attempts = 3
      interval = "5m"
      delay    = "15s"
      mode     = "fail"
    }

    reschedule {
      attempts       = 3
      interval       = "30m"
      delay          = "10s"
      delay_function = "exponential"
      max_delay      = "1m"
      unlimited      = false
    }

    service {
      name = "nginx-app"
      port = "http"

      check {
        type     = "http"
        path     = "/healthz"
        interval = "10s"
        timeout  = "2s"
      }
    }

    task "nginx" {
      driver = "docker"

      env {
        NOMAD_ALLOC_ID = "${NOMAD_ALLOC_ID}"
        SERVICE_NAME   = "nginx-app"
      }

      config {
        image = "ghcr.io/kmglobal86/devops-intern-final:${var.image_tag}"
        ports = ["http"]
        labels = {
          service        = "nginx-app"
          nomad_alloc_id = "${NOMAD_ALLOC_ID}"
        }
      }

      resources {
        cpu    = 100
        memory = 64
      }
    }
  }
}
