terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.6.0"
    }
  }
}

resource "docker_network" "lab" {
  name = "iac-validation"
}

variable "web_image" {
  description = "ID of the locally built web image."
  type        = string
}

resource "docker_image" "alpine" {
  name = "alpine:3.22"
}

resource "docker_container" "web" {
  name  = "web"
  image = var.web_image

  networks_advanced {
    name = docker_network.lab.name
  }
}

resource "docker_container" "client" {
  name    = "test-client"
  image   = docker_image.alpine.image_id
  command = ["tail", "-f", "/dev/null"]

  networks_advanced {
    name = docker_network.lab.name
  }
}
