terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

variable "port" {
  default = 8080
}

data "docker_image" "app" {
  name = "my-app:latest"
}

resource "docker_container" "web" {
  name  = "web"
  image = data.docker_image.app.id

  ports {
    internal = 3000
    external = var.port
  }
}

output "url" {
  value = "http://localhost:${var.port}"
}
