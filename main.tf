# main.tf - COMPLETE AND CORRECTED

# Create a firewall for the cluster
resource "civo_firewall" "k8s_firewall" {
  name   = "${var.cluster_name}-firewall"
  region = var.region
  create_default_rules   = false
  count  = var.firewall_rules ? 1 : 0

  ingress_rule {
    protocol   = "tcp"
    port_range = "6443"
    cidr       = ["0.0.0.0/0"]
    label      = "kubernetes-api"
    action     = "allow"
  }

  ingress_rule {
    protocol   = "tcp"
    port_range = "80"
    cidr       = ["0.0.0.0/0"]
    label      = "http"
    action     = "allow"
  }

  ingress_rule {
    protocol   = "tcp"
    port_range = "443"
    cidr       = ["0.0.0.0/0"]
    label      = "https"
    action     = "allow"
  }

  ingress_rule {
    protocol   = "tcp"
    port_range = "30000-32767"
    cidr       = ["0.0.0.0/0"]
    label      = "nodeport"
    action     = "allow"
  }
}

# Create the Kubernetes cluster
resource "civo_kubernetes_cluster" "k8s" {
  name        = var.cluster_name
  region      = var.region
  firewall_id = var.firewall_rules ? civo_firewall.k8s_firewall[0].id : null

  pools {
    label      = "worker-pool"
    size       = var.node_size
    node_count = var.node_count
  }

  cni  = var.cni_plugin
  #tags = "argocd kubernetes"
}

# Create ArgoCD namespace
resource "kubernetes_namespace" "argocd" {
  metadata {
    name = "argocd"
  }

  depends_on = [local_file.kubeconfig]
}

# Deploy ArgoCD using Helm
resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  version    = "5.51.6"

  set {
    name  = "server.service.type"
    value = "LoadBalancer"
  }
  set {
    name  = "server.resources.requests.memory"
    value = "256Mi"
  }
  set {
    name  = "server.resources.requests.cpu"
    value = "100m"
  }
  set {
    name  = "repoServer.resources.requests.memory"
    value = "256Mi"
  }
  set {
    name  = "repoServer.resources.requests.cpu"
    value = "100m"
  }

  depends_on = [kubernetes_namespace.argocd]

  wait    = true
  timeout = 600
}