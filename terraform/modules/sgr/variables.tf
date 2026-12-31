variable "eks-sg" {
  description = "The name of the EKS security group"
  type        = string
}

variable "cidr-block_id" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "rds-sg" {
  description = "The name of the RDS security group"
  type        = string
}

variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
}
