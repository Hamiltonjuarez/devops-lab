# Phase 2 · Hello, Kubernetes (with kind)

**Goal:** create a real Kubernetes cluster locally, learn the core `kubectl`
verbs, and deploy an app — then watch Kubernetes' two superpowers in action:
**load balancing** across copies and **self-healing** when one dies.

No Terraform in this phase. This is pure Kubernetes so you learn the moving
parts directly. Phase 3 brings Terraform back to *provision* all of this.

## Mental model (read this first)

| Thing | What it is |
|-------|-----------|
| **kind** | runs a Kubernetes cluster as Docker containers on your machine |
| **Node** | a machine in the cluster (here: one Docker container) |
| **Pod** | the smallest unit — one (or more) containers running together |
| **Deployment** | "keep N copies of this pod running" — recreates them if they die |
| **Service** | a stable address that load-balances across the pods |
| **kubectl** | the CLI you use to talk to the cluster's API |

You *declare* desired state in YAML; Kubernetes continuously works to **make
reality match and keep it that way.** Same philosophy as Terraform, but
*always-on* — there's a controller constantly reconciling, not a one-shot apply.

## 1. Create the cluster

```bash
cd ~/devops-lab/02-kubernetes/01-hello-kind

kind create cluster --name devops-lab --config kind-config.yaml
# first run pulls the node image (~1 min). kubectl is auto-pointed at it.
# The k8s version is pinned in kind-config.yaml (see "Note on cgroups" below).

kubectl cluster-info        # the cluster is up
kubectl get nodes           # one node, STATUS Ready
```

## 2. Deploy the app

```bash
kubectl apply -f deployment.yaml   # create the Deployment (2 pods)
kubectl apply -f service.yaml      # expose it on nodePort 30090 → localhost:8090

kubectl get deployments            # READY 2/2
kubectl get pods                   # two pods, STATUS Running
kubectl get service web            # the Service and its ports
```

Hit it from your machine (kind maps localhost:8090 → the service):

```bash
curl localhost:8090                # nginx welcome page — served by Kubernetes
```

## 3. See Kubernetes do its job

**Self-healing** — delete a pod and watch it come back:
```bash
kubectl get pods                                   # note the names
kubectl delete pod <one-of-the-pod-names>          # kill one
kubectl get pods                                   # a replacement is already being created
```
You asked for 2 replicas; the Deployment refuses to let you have fewer.

**Scaling** — change how many copies are running, instantly:
```bash
kubectl scale deployment/web --replicas=4
kubectl get pods           # now 4 pods, load-balanced by the Service
kubectl scale deployment/web --replicas=2
```

**Declarative scaling** — the better habit: edit `replicas:` in
`deployment.yaml`, then `kubectl apply -f deployment.yaml`. The file stays the
source of truth (this is what Phase 4's GitOps automates).

## 4. Inspect & debug (the kubectl verbs you'll use daily)

```bash
kubectl describe deployment web    # events, status, full spec — start here when stuck
kubectl describe pod <pod-name>
kubectl logs <pod-name>            # a container's stdout/stderr
kubectl logs -l app=web --tail=20  # logs from all pods matching a label
kubectl get all                    # everything in the current namespace at a glance
```

## 5. Clean up

```bash
kubectl delete -f service.yaml -f deployment.yaml   # remove the app...
# ...or nuke the whole cluster (faster, fully clean):
kind delete cluster --name devops-lab
```

> Tip: the cluster is cheap to recreate. Deleting it when you stop and
> recreating next session is a fine workflow — and great `kind` practice.

## What you learned

- A Service load-balances across pods; pods are disposable, the Service is stable.
- A Deployment keeps your desired replica count alive (self-healing).
- `kubectl apply -f` is declarative — the YAML is the source of truth, just like
  Terraform's `.tf` files.
- `get` / `describe` / `logs` are your everyday inspection trio.

## Note on cgroups (why k8s is pinned to v1.30)

This machine's Docker uses **cgroup v1**. Kubernetes **v1.32+** ships a kubelet
that *refuses to start* on cgroup v1, so `kind-config.yaml` pins the node image
to `kindest/node:v1.30.4`, which runs fine. Everything you learn here is
version-independent — the API and `kubectl` verbs are identical.

Want the newest Kubernetes instead? Switch the host to **cgroup v2** (one-time,
needs sudo + a reboot):

```bash
# add this kernel flag, then reboot:
#   GRUB_CMDLINE_LINUX="... systemd.unified_cgroup_hierarchy=1"
sudo nano /etc/default/grub      # append the flag inside the quotes
sudo update-grub && sudo reboot
# after reboot: `docker info | grep -i cgroup` should say "Cgroup Version: 2"
```

Then you can delete the `image:` line in `kind-config.yaml` to get the latest.

## Next

Phase 3: use **Terraform's `kubernetes` and `helm` providers** to create this
Deployment + Service *from Terraform* instead of `kubectl apply` — connecting
Phase 1's workflow to Phase 2's cluster. Say "ready for Phase 3".
