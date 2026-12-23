
output "cluster_name" {
  description = "Name of the EKS cluster"
  value       = aws_eks_cluster.hello_world.name
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = aws_eks_cluster.hello_world.endpoint
}

output "cluster_arn" {
  description = "ARN of the EKS cluster"
  value       = aws_eks_cluster.hello_world.arn
}
