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
  name = "postgres:16-alpine"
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
