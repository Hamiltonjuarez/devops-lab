output "deployment_name" {
  description = "The Deployment Terraform created"
  value       = kubernetes_deployment_v1.web.metadata[0].name
}

output "replicas" {
  description = "Desired replica count Terraform is enforcing"
  value       = kubernetes_deployment_v1.web.spec[0].replicas
}

output "url" {
  description = "Reachable from your machine (kind maps 8090 → nodePort)"
  value       = "http://localhost:8090"
}
