# Same Terraform you learned in Phase 1 — only the PROVIDER changes.
# Instead of the Docker provider, we use the Kubernetes provider, which talks
# to a cluster's API. The init→plan→apply→destroy loop is identical.
terraform {
  required_version = ">= 1.6"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
  }
}
