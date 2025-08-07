output "cluster_name" {
  description = "Name of the Kubernetes cluster"
  value       = civo_kubernetes_cluster.k8s.name
}

output "cluster_id" {
  description = "ID of the Kubernetes cluster"
  value       = civo_kubernetes_cluster.k8s.id
}

output "api_endpoint" {
  description = "API endpoint for the Kubernetes cluster"
  value       = civo_kubernetes_cluster.k8s.api_endpoint
}

output "dns_entry" {
  description = "DNS entry for the cluster"
  value       = civo_kubernetes_cluster.k8s.dns_entry
}

output "kubeconfig_command" {
  description = "Command to configure kubectl"
  value       = "civo kubernetes config ${civo_kubernetes_cluster.k8s.name} --save"
}

output "argocd_initial_password_command" {
  description = "Command to get ArgoCD initial admin password"
  value       = "kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
}

output "argocd_loadbalancer_ip_command" {
  description = "Command to get ArgoCD LoadBalancer IP"
  value       = "kubectl get svc -n argocd argocd-server -o jsonpath='{.status.loadBalancer.ingress[0].ip}'"
}

output "cluster_status" {
  description = "Status of the cluster"
  value       = civo_kubernetes_cluster.k8s.status
}