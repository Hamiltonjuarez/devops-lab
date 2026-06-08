# Outputs surface useful values after apply (and to other configs/modules).
output "container_name" {
  description = "The generated container name"
  value       = docker_container.web.name
}

output "container_id" {
  description = "Docker's ID for the running container"
  value       = docker_container.web.id
}

output "url" {
  description = "Open this in your browser / curl it to see nginx"
  value       = "http://localhost:${var.host_port}"
}
