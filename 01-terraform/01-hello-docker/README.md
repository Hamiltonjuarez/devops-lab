# 01 · Hello, Docker — your first Terraform

**Goal:** understand the core loop (`init → plan → apply → destroy`) and what
*state* is — using a local resource you can actually see: an nginx container.

No cloud account, no credit card. Terraform manages containers on your own
Docker daemon. The *workflow and concepts* here are identical to managing AWS,
GCP, or Kubernetes — only the provider changes.

## Files (read them in this order)

| File | What it teaches |
|------|-----------------|
| `versions.tf`  | Pinning Terraform + provider versions |
| `providers.tf` | Configuring the Docker provider (no credentials needed) |
| `variables.tf` | Inputs with defaults |
| `main.tf`      | Resources: pull an image + run a container that depends on it |
| `outputs.tf`   | Surfacing values after apply |

## Run it

```bash
cd ~/devops-lab/01-terraform/01-hello-docker

terraform init      # downloads the docker + random providers into .terraform/
terraform fmt       # auto-formats your .tf files (good habit)
terraform validate  # checks syntax/types without touching Docker
terraform plan      # shows what WILL happen — read this carefully
terraform apply     # type 'yes' to pull the image and start the container
```

Check it worked:

```bash
terraform output                 # prints container_name, container_id, url
docker ps | grep devops-lab      # the container really is running
curl -s localhost:8088 | head    # nginx answers!
```

## Inspect state (the key concept)

```bash
terraform state list             # resources Terraform is tracking
terraform show                   # full current state, human-readable
cat terraform.tfstate | head -40 # the raw JSON — DON'T edit by hand
```

> **State** is Terraform's record of what it created and the real-world IDs.
> It's how `plan` knows the difference between "create", "update", and "destroy".
> Lose the state file and Terraform forgets it owns these resources.

## Experiments (this is where learning happens)

1. Run `terraform plan` again with no changes → "No changes." (idempotency.)
2. Add or edit a `labels` block in `main.tf`, run `plan` → see an
   **in-place update** (`~`): Docker can change a label without recreating.
3. Change `host_port` (e.g. `-var host_port=8089`) or the container `name`,
   run `plan` → see a **replace** (`-/+`): some changes force destroy-and-recreate.
   Understanding *why* a change replaces vs. updates is core Terraform skill.
4. Run `terraform apply -var host_port=8089`, then `curl localhost:8089`.

## Clean up (do this when done)

```bash
terraform destroy   # type 'yes' — stops/removes the container
```

The image stays cached (`keep_locally = true`) so re-runs are fast. Remove it
by hand with `docker rmi nginx:1.27-alpine` if you want a truly clean slate.

## Next

Phase 2: stand up a local **Kubernetes** cluster with `kind`, then in
Phase 3 use Terraform's `kubernetes`/`helm` providers to deploy into it —
the same loop you just learned, pointed at a cluster instead of Docker.
Tell Claude when you're ready and we'll build it.
