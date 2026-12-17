terraform {
  required_version = ">= 1.9.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.0"
    }
  }
}

provider "docker" {}

locals {
  config = sensitive({
    for line in split("\n", file("${path.module}/../.env")) :
    split("=", line)[0] => join("=", slice(split("=", line), 1, length(split("=", line))))
    if can(regex("^[A-Za-z_][A-Za-z0-9_]*=", line))
  })
}

resource "docker_network" "taskflow" {
  name   = "terraform-taskflow-net"
  driver = "bridge"
}

resource "docker_volume" "postgres_data" {
  name = "terraform-taskflow-data"
}

resource "docker_container" "postgres" {
  name  = "tf-postgres"
  image = "postgres:16-alpine"

  env = [
    "POSTGRES_DB=${local.config.POSTGRES_DB}",
    "POSTGRES_USER=${local.config.POSTGRES_USER}",
    "POSTGRES_PASSWORD=${local.config.POSTGRES_PASSWORD}"
  ]

  networks_advanced {
    name    = docker_network.taskflow.name
    aliases = ["postgres"]
  }

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }

  upload {
    content = file("${path.module}/../backend/db/init.sql")
    file    = "/docker-entrypoint-initdb.d/init.sql"
  }

  labels {
    label = "project"
    value = "taskflow"
  }
}

resource "docker_container" "redis" {
  name  = "tf-redis"
  image = "redis:7-alpine"

  networks_advanced {
    name    = docker_network.taskflow.name
    aliases = ["redis"]
  }

  labels {
    label = "project"
    value = "taskflow"
  }
}

resource "docker_container" "backend" {
  name    = "tf-backend"
  image   = "taskflow-backend:1.0"
  restart = "unless-stopped"

  env = [
    "DATABASE_URL=${local.config.DATABASE_URL}",
    "REDIS_URL=${local.config.REDIS_URL}",
    "JWT_SECRET=${local.config.JWT_SECRET}",
    "PORT=${local.config.PORT}"
  ]

  networks_advanced {
    name    = docker_network.taskflow.name
    aliases = ["backend"]
  }

  labels {
    label = "project"
    value = "taskflow"
  }

  depends_on = [
    docker_container.postgres,
    docker_container.redis
  ]
}

resource "docker_container" "frontend" {
  name    = "tf-frontend"
  image   = "taskflow-frontend:1.0"
  restart = "unless-stopped"

  ports {
    internal = 80
    external = 8081
    ip       = "127.0.0.1"
  }

  networks_advanced {
    name    = docker_network.taskflow.name
    aliases = ["frontend"]
  }

  labels {
    label = "environment"
    value = "staging"
  }

  depends_on = [docker_container.backend]
}

output "app_url" {
  value = "http://127.0.0.1:8081"
}
