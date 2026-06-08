# Inputs — same idea as Phase 1. Change `replicas` and re-apply to watch
# Terraform perform an in-place update (~) that scales the Deployment.
variable "app_name" {
  description = "Name for the Deployment and Service"
  type        = string
  default     = "web"
}

variable "image" {
  description = "Container image to run"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "replicas" {
  description = "How many copies (pods) to keep running"
  type        = number
  default     = 2
}

variable "node_port" {
  description = "NodePort to expose — matches hostPort 8090 in the kind cluster config"
  type        = number
  default     = 30090
}
