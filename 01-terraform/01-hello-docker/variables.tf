# Inputs to this config. Override at the CLI (-var), in a *.tfvars file,
# or via env vars (TF_VAR_host_port). Defaults make it runnable as-is.
variable "container_prefix" {
  description = "Prefix for the container name (a random suffix is appended so re-runs don't collide)"
  type        = string
  default     = "devops-lab-web"
}

variable "image" {
  description = "Container image to run"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "host_port" {
  description = "Port on your machine that maps to the container's port 80"
  type        = number
  default     = 8088
}
