# The Docker provider needs no credentials — it connects to your local
# Docker daemon (the same one `docker ps` uses). On Linux that's the
# /var/run/docker.sock unix socket, which it finds automatically.
provider "docker" {}
