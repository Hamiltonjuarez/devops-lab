# random_id gives us a stable suffix that survives re-applies (it lives in state).
# Same idea as needing globally-unique names in the cloud — here it just keeps
# container names from colliding if you run several copies.
resource "random_id" "suffix" {
  byte_length = 2
}

# Resource #1: pull the image. This is a real piece of "infrastructure"
# Terraform now tracks — it knows it pulled it, and `destroy` can remove it.
resource "docker_image" "web" {
  name         = var.image
  keep_locally = true # don't delete the cached image on destroy (faster re-runs)
}

# Resource #2: the running container. It DEPENDS on the image above —
# Terraform reads `docker_image.web.image_id` and figures out the order itself.
# This implicit dependency graph is the heart of Terraform.
resource "docker_container" "web" {
  name  = "${var.container_prefix}-${random_id.suffix.hex}"
  image = docker_image.web.image_id

  ports {
    internal = 80            # the port nginx listens on inside the container
    external = var.host_port # the port exposed on your machine
  }

  # Labels are arbitrary metadata — a safe thing to tweak when you want to
  # see an "in-place update" in `terraform plan` (see Experiment 2).
  labels {
    label = "project"
    value = "devops-lab"
  }
  labels {
    label = "managed-by"
    value = "terraform"
  }
  labels {
    label = "owner"
    value = "hamilton"
  }

  restart = "no"
}
