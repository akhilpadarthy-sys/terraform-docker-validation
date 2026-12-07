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

resource "docker_image" "nginx" {
  name = "nginx:1.28-alpine"
}

resource "docker_image" "alpine" {
  name = "alpine:3.22"
}

resource "docker_container" "web" {
  name  = "web"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.lab.name
  }

  mounts {
    type      = "bind"
    source    = abspath("${path.module}/index.html")
    target    = "/usr/share/nginx/html/index.html"
    read_only = true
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
