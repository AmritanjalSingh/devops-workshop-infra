output "cluster_name" {
  description = "Name to pass to aws eks update-kubeconfig."
  value       = module.eks.cluster_name
}
