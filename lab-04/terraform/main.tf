terraform {
  required_version = "~> 1.9.8"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.6.2"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

resource "docker_network" "lab" {
  name   = "lab-04"
  driver = "bridge"
}

resource "docker_volume" "postgres" {
  name = "lab-04-postgres-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "random_password" "postgres" {
  length = 32
}

resource "docker_container" "postgres" {
  name  = "lab-04-postgres"
  image = docker_image.postgres.image_id
  env   = ["POSTGRES_PASSWORD=${random_password.postgres.result}"]

  networks_advanced {
    name = docker_network.lab.name
  }

  volumes {
    volume_name    = docker_volume.postgres.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_container" "web" {
  count = var.replicas

  name     = "web-${count.index}"
  hostname = "web-${count.index}"
  image    = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab.name
  }

  upload {
    file    = "/etc/nginx/nginx.conf"
    content = file("${path.module}/web.conf")
  }
}

resource "docker_container" "proxy" {
  name  = "lab-04-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file = "/etc/nginx/nginx.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      web_hosts = docker_container.web[*].name
    })
  }
}
