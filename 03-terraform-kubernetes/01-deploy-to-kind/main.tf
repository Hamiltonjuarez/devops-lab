# This is the SAME Deployment + Service from Phase 2's YAML, rewritten as
# Terraform HCL. Compare it side-by-side with:
#   02-kubernetes/01-hello-kind/deployment.yaml
#   02-kubernetes/01-hello-kind/service.yaml
# Same fields, same nesting — just HCL syntax instead of YAML. The difference
# is that NOW Terraform tracks these objects in state and shows you a plan
# diff before every change.

resource "kubernetes_deployment_v1" "web" {
  metadata {
    name   = var.app_name
    labels = { app = var.app_name }
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = { app = var.app_name }
    }

    template {
      metadata {
        labels = { app = var.app_name }
      }
      spec {
        container {
          name  = "nginx"
          image = var.image
          port {
            container_port = 80
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "web" {
  metadata {
    name = var.app_name
  }

  spec {
    type     = "NodePort"
    selector = { app = var.app_name }
    port {
      port        = 80
      target_port = 80
      node_port   = var.node_port
    }
  }
}
