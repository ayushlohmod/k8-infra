variable "civo_token" {
  description = "Civo API token"
  type        = string
  sensitive   = true
}

variable "cluster_name" {
  description = "Name of the Kubernetes cluster"
  type        = string
  default     = "argocd-cluster"
}

variable "region" {
  description = "Civo region"
  type        = string
  default     = "mum1"
  # Available regions:
  # - "NYC1" (New York)
  # - "LON1" (London) 
  # - "FRA1" (Frankfurt)
  # - "PHX1" (Phoenix)
  # - "mum1" (Mumbai)
  # Run 'civo region ls' to see current list
}

variable "node_size" {
  description = "Size of the worker nodes"
  type        = string
  default     = "g4s.kube.medium"
  # Common Civo sizes:
  # - "g4s.kube.xsmall"  (1 CPU, 1GB RAM)  ~$5/month
  # - "g4s.kube.small"   (1 CPU, 2GB RAM)  ~$10/month
  # - "g4s.kube.medium"  (2 CPU, 4GB RAM)  ~$20/month (recommended for ArgoCD)
  # - "g4s.kube.large"   (4 CPU, 8GB RAM)  ~$40/month
  # - "g4s.kube.xlarge"  (6 CPU, 16GB RAM) ~$80/month
  # Run 'civo size ls' for full list
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 3
  # Minimum 1, recommended 3 for high availability
  # Civo supports 1-10 nodes per cluster
}

variable "firewall_rules" {
  description = "Create default firewall rules"
  type        = bool
  default     = true
  # Set to true to create standard rules for web traffic
}

variable "cni_plugin" {
  description = "CNI plugin to use"
  type        = string
  default     = "flannel"
  # Options: "flannel" or "cilium"
  # Flannel is simpler, Cilium has more features
}