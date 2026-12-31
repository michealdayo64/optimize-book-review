output "aws_cluster_endpoint" {
  value = aws_eks_cluster.eks[0].endpoint
}

output "cluster_name" {
  value = aws_eks_cluster.eks[0].name
}

output "referenced_security_group_id" {
  value = aws_eks_cluster.eks[0].vpc_config[0].security_group_ids[0]
}

output "aws_iam_openid_connect_provider_arn" {
  value = aws_iam_openid_connect_provider.eks-oidc.arn
}

output "aws_iam_openid_connect_provider_url" {
  value = aws_iam_openid_connect_provider.eks-oidc.url
}

output "tls_certificate_fingerprint" {
  value = data.tls_certificate.eks-certificate.certificates[0].sha1_fingerprint
}

output "tls_certificate_url" {
  value = data.tls_certificate.eks-certificate.url
}

