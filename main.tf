terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {
  host = "ssh://ubuntu@192.168.0.21"
}

# Build a Docker image from the Dockerfile
resource "docker_image" "nginx_custom" {
  name = "nginx-ricerestaurant:latest"
  build {
    context    = "${path.module}"
    dockerfile = "${path.module}/Dockerfile"
  }
}

# Run the container
resource "docker_container" "nginx_server" {
  name  = "nginx-ricerestaurant"
  image = docker_image.nginx_custom.image_id
  ports {
    internal = 80
    external = 8080
  }

}