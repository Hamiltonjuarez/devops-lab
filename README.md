# devops-lab

A hands-on path through **Terraform → Kubernetes → ArgoCD**, run **entirely on
your own machine** — no cloud account, no credit card. The concepts and
workflows are the same ones used in production; only the substrate is local.

## Roadmap

| Phase | Topic | Where it runs | Cost |
|-------|-------|---------------|------|
| 1 | Terraform fundamentals | Local (Docker provider) | Free |
| 2 | Kubernetes | Local (kind, in Docker) | Free |
| 3 | Terraform → Kubernetes | Local (kind + `kubernetes`/`helm` providers) | Free |
| 4 | ArgoCD / GitOps | Local (kind) | Free |

> Want to graduate to a real cloud later (EKS/GKE, free tiers)? The Terraform
> and Kubernetes skills transfer directly — you swap the provider, not the
> workflow. That's an optional track for after the fundamentals land.

## Golden rules

1. **`terraform plan` before every `apply`.** Read what will change.
2. **`terraform destroy` when you're done** — keep your machine tidy and your
   state honest.
3. **Never commit `.tfstate` or `*.tfvars` with secrets.** (`.gitignore` handles this.)
4. Work through folders in order. Each has its own `README.md`.

## Start here

See [SETUP.md](./SETUP.md) to install the toolchain, then go to
[`01-terraform/01-hello-docker`](./01-terraform/01-hello-docker).
