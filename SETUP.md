# Setup

This lab runs **100% locally** — no cloud account, no credit card. You need
four tools, and they're **all installed already** ✅:

| Tool | Version installed | Role |
|------|-------------------|------|
| Docker | 20.10.14 | runs everything (containers + the kind cluster) |
| Terraform | 1.15.5 | provisioning, in every phase |
| kubectl | 1.36.1 | talk to the Kubernetes cluster (Phase 2+) |
| kind | 0.32.0 | local Kubernetes cluster in Docker (Phase 2+) |

`terraform`, `kubectl`, and `kind` live in `~/.local/bin` (already on your PATH).

## Verify

```bash
docker --version
terraform version
kubectl version --client
kind --version
docker ps          # daemon reachable? should list (or show an empty table)
```

If all four print versions and `docker ps` works, you're ready.

## Reinstalling / upgrading (for reference)

These were installed as single binaries into `~/.local/bin` (no sudo needed):

```bash
# Terraform — grab the current version's linux_amd64 zip
#   https://releases.hashicorp.com/terraform/  → unzip → move to ~/.local/bin

# kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
install -m 0755 kubectl ~/.local/bin/kubectl && rm kubectl

# kind (pin to a stable release tag, not "latest" — that can be a pre-release)
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.32.0/kind-linux-amd64
install -m 0755 kind ~/.local/bin/kind && rm kind
```

## Start

Head to [`01-terraform/01-hello-docker`](./01-terraform/01-hello-docker) and
follow its README.

---

### Going to the cloud later (optional)

Nothing here needs it, but if you eventually want to practice against real AWS:
install the AWS provider's prerequisites, run `aws configure` with an IAM user
(never root), and add an `aws` provider block. Your Terraform/K8s skills carry
over unchanged — only the provider and resource names differ.
