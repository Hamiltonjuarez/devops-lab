# Pins Terraform and provider versions so `apply` is reproducible.
# `~> 3.0` means "any 3.x, but not 4.0" — lets you get patches, not breaking changes.
terraform {
  required_version = ">= 1.6"

  required_providers {
    # The Docker provider talks to your local Docker daemon over its socket.
    # No cloud, no account, no credit card — it manages containers on your machine.
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}
