# Phase 3 · Terraform → Kubernetes

**Goal:** use Terraform (Phase 1) to deploy into the kind cluster (Phase 2).
This is the moment the two halves of the lab connect.

You'll recreate the **exact same** Deployment + Service from Phase 2 — but
instead of `kubectl apply -f`, Terraform manages them: with a plan diff before
every change and state tracking the result. Same objects, different manager.

## The big idea

```
Phase 1: Terraform  + Docker provider     →  containers
Phase 2: kubectl    + YAML                →  pods/services in a cluster
Phase 3: Terraform  + Kubernetes provider →  pods/services in a cluster   ← you are here
```

The `init → plan → apply → destroy` loop is **identical to Phase 1**. Only the
provider changed (Docker → Kubernetes). That's the whole point: the workflow
transfers, the provider is just a plugin.

## 0. Make sure the cluster exists

Phase 3 deploys *into* a cluster; it doesn't create one. If you deleted your
Phase 2 cluster, recreate it (reusing Phase 2's config):

```bash
kind create cluster --name devops-lab \
  --config ../../02-kubernetes/01-hello-kind/kind-config.yaml
kubectl config current-context     # should print: kind-devops-lab
```

**If Phase 2's app is still running**, remove it first so Terraform starts with
a clean slate and cleanly *owns* these objects:

```bash
kubectl delete -f ../../02-kubernetes/01-hello-kind/ --ignore-not-found
```

## 1. Run it (notice: same commands as Phase 1)

```bash
cd ~/devops-lab/03-terraform-kubernetes/01-deploy-to-kind

terraform init                  # downloads the kubernetes provider
terraform plan                  # "Plan: 2 to add" — the Deployment + Service
terraform apply -auto-approve   # creates them in the cluster
```

Verify — and notice Terraform and kubectl now see the *same* objects:

```bash
terraform output                # deployment_name, replicas, url
kubectl get deployments,pods,svc   # kubectl sees what Terraform made
curl localhost:8090             # nginx — served by Terraform-managed pods
```

## 2. Scale by editing code (the payoff)

This connects Phase 1's "in-place update" to Phase 2's "scaling". Bump the
replica count and let Terraform reconcile:

```bash
terraform apply -var replicas=4 -auto-approve
```

Watch the plan: it's a **`~` in-place update** (`1 to change`), not a replace —
Terraform patches the existing Deployment. Then:

```bash
kubectl get pods                # now 4 pods
```

> Compare the two ways you've now scaled: `kubectl scale` (imperative, Phase 2)
> vs. changing `replicas` and `apply` (declarative, tracked in state). The
> second is what real teams do — the desired count lives in code, in git.

## 3. State — Terraform is now the source of truth

```bash
terraform state list            # kubernetes_deployment_v1.web, kubernetes_service_v1.web
```

Try this to *feel* the difference from Phase 2: delete the Deployment behind
Terraform's back, then run `plan`:

```bash
kubectl delete deployment web
terraform plan                  # Terraform notices it's GONE → "1 to add"
terraform apply -auto-approve   # puts it back
```

Terraform compares your code against *state* and the *real cluster*, and
restores the difference. (Kubernetes self-heals pods; Terraform "self-heals"
whole declared objects on the next apply.)

## 4. Clean up

```bash
terraform destroy -auto-approve     # removes the Deployment + Service
# the cluster itself stays — delete it too if you're done for the day:
# kind delete cluster --name devops-lab
```

## What you learned

- One Terraform workflow, any provider — Docker or Kubernetes, same loop.
- Terraform can manage Kubernetes objects as code, with plan diffs + state.
- Declarative scaling: change `replicas` in code, `apply`, done.
- The full stack: **Terraform provisions/declares → Kubernetes runs/heals.**

## Next

Phase 4: **ArgoCD / GitOps** — instead of *you* running `terraform apply` or
`kubectl apply`, a controller in the cluster watches a git repo and applies
changes automatically when you push. The logical end of "declare it in code".
Say "ready for Phase 4".
