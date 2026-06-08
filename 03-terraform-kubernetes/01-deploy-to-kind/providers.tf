# The Kubernetes provider needs to know WHICH cluster to talk to.
# `kind` wrote a context named "kind-devops-lab" into your ~/.kube/config when
# you created the cluster. We point the provider at exactly that context, so
# Terraform manages the same cluster your `kubectl` commands target.
#
# (This is the Terraform equivalent of `kubectl config use-context`.)
provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "kind-devops-lab"
}
