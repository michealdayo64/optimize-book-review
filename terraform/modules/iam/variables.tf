variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
}


variable "is_eks_role_enabled" {
  description = "Flag to enable or disable the creation of the EKS IAM role"
  type        = bool
}

variable "is_eks_nodegroup_role_enabled" {
  description = "Flag to enable or disable the creation of the EKS Node Group IAM role"
  type        = bool
}

variable "tls_certificate_fingerprint" {
  description = "The SHA1 fingerprint of the TLS certificate for the EKS cluster"
  type        = string
}

variable "tls_certificate_url" {
  description = "The URL of the TLS certificate for the EKS cluster"
  type        = string
}

variable "aws_region" {
  description = "The AWS region"
  type        = string
}

variable "rds_resource_id" {
  description = "The resource ID of the RDS instance"
  type        = string
}

variable "rds_db_username" {
  description = "The username for the RDS database"
  type        = string
}

