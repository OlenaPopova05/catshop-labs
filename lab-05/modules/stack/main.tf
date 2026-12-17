terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

locals {
  name        = "lab-05-${var.environment}"
  db_password = replace(urlencode(var.db_password), "+", "%20")
}

resource "docker_network" "private" {
  name     = local.name
  driver   = "bridge"
  internal = true
}

resource "docker_volume" "postgres" {
  name = "${local.name}-postgres-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_container" "postgres" {
  name  = "${local.name}-postgres"
  image = docker_image.postgres.image_id
  env   = ["POSTGRES_PASSWORD=${var.db_password}"]

  networks_advanced {
    name = docker_network.private.name
  }

  volumes {
    volume_name    = docker_volume.postgres.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_image" "app" {
  name         = var.image_ref
  keep_locally = true
}

resource "docker_container" "app" {
  count = var.replicas

  name     = "${local.name}-app-${count.index}"
  hostname = "${local.name}-app-${count.index}"
  image    = docker_image.app.image_id

  wait         = true
  wait_timeout = 90

  healthcheck {
    test = [
      "CMD", "python", "-c",
      "from urllib.request import urlopen; urlopen('http://127.0.0.1:8080/ready', timeout=3).close()",
    ]
    interval     = "2s"
    timeout      = "4s"
    retries      = 30
    start_period = "10s"
  }

  networks_advanced {
    name = docker_network.private.name
  }

  env = [
    "APP_ENV=${var.environment}",
    "APP_SECRET=${var.app_secret}",
    "CAT_GREETING=${var.cat_greeting}",
    "DATABASE_URL=postgresql://postgres:${local.db_password}@${docker_container.postgres.name}:5432/postgres",
    "IMAGE_DIGEST=${split("@", var.image_ref)[1]}",
  ]
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "proxy" {
  name  = "${local.name}-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.private.name
  }

  networks_advanced {
    name = "lab-05-edge"
  }

  upload {
    file = "/etc/nginx/nginx.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      app_hosts = docker_container.app[*].name
    })
  }
}
