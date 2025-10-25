terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 2.21.0"
    }
  }
  required_version = ">= 1.0.0"
}

provider "docker" {
  # Use Docker Desktop named pipe on Windows
  host = "npipe:////./pipe/docker_engine"
}

resource "docker_image" "nginx_image" {
  name = "nginx:latest"
}

resource "docker_container" "nginx" {
  name  = "terraform-nginx-demo"
  image = docker_image.nginx_image.image_id

  ports {
    internal = 80
    external = 8080
  }

  restart = "unless-stopped"
}
