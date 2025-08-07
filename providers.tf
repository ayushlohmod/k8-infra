provider "civo" {
  token  = var.civo_token
  region = var.region
}

locals {
  kubeconfig_path = "${path.module}/kubeconfig-${var.cluster_name}.yaml"
}

resource "local_file" "kubeconfig" {
  content         = civo_kubernetes_cluster.k8s.kubeconfig
  filename        = local.kubeconfig_path
  file_permission = "0600"
}

provider "kubernetes" {
  config_path = "~/.kube/config"
}

provider "helm" {
  kubernetes {
    config_path = "~/.kube/config"
  }
}
