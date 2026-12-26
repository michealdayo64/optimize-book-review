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

