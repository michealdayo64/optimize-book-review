output "aws_cluster_endpoint" {
  value = aws_eks_cluster.eks[0].endpoint
}

