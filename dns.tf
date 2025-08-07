# variables.tf

variable "civo_token" {
  description = "Civo API token"
  type        = string
  sensitive   = true
}

variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "domain_name" {
  description = "Your root domain name managed in DigitalOcean (e.g., example.com)"
  type        = string
}

variable "subdomain_name" {
  description = "The subdomain for ArgoCD (e.g., 'argocd')"
  type        = string
  default     = "argocd"
}

# ... (keep all your existing variables for Civo)
variable "cluster_name" {
  description = "Name of the Kubernetes cluster"
  type        = string
  default     = "argocd-cluster"
}

variable "region" {
  description = "Civo region"
  type        = string
  default     = "mum1"
}

variable "node_size" {
  description = "Size of the worker nodes"
  type        = string
  default     = "g4s.kube.medium"
}

variable "node_count" {
  description = "Number of worker nodes"
  type        = number
  default     = 3
}

variable "firewall_rules" {
  description = "Create default firewall rules"
  type        = bool
  default     = true
}

variable "cni_plugin" {
  description = "CNI plugin to use"
  type        = string
  default     = "flannel"
}