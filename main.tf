terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

# Connect to remote Docker daemon via SSH
provider "docker" {
  host = "ssh://ubuntu@${var.host}"
}

# Pull the trading212 container image
resource "docker_image" "trading212" {
  name         = "ghcr.io/yachi/trading212:latest"
  keep_locally = false
}

# Run the container
resource "docker_container" "trading212" {
  name  = "trading212"
  image = docker_image.trading212.image_id

  # Auto-restart on failure
  restart = "unless-stopped"

  # Expose ports - accessible from remote host
  ports {
    internal = 3000           # MCP server runs on port 3000 inside container
    external = var.external_port  # Configurable external port
    ip       = "0.0.0.0"      # Allow external access
  }

  # Uncomment if you need environment variables
  # env = [
  #   "ENV_VAR=value"
  # ]

  # Uncomment if you need volume mounts
  # volumes {
  #   host_path      = "/path/on/host"
  #   container_path = "/path/in/container"
  # }
}
