variable "is-eks-cluster-enabled" {
  description = "For enabling or disabling the creation of the EKS cluster"
  type        = bool
}

variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
}

variable "cluster-version" {
  description = "The version of the EKS cluster"
  type        = string
}

variable "endpoint-private-access" {
  description = "Whether or not the EKS cluster endpoint is accessible privately"
  type        = bool
}

variable "endpoint-public-access" {
  description = "Whether or not the EKS cluster endpoint is accessible publicly"
  type        = bool
}

variable "env" {
  description = "The environment"
  type        = string
}

variable "addons" {
  description = "List of addons to be deployed on the EKS cluster"
  type = list(object({
    name    = string
    version = string
  }))
}

variable "desired_capacity_on_demand" {
  description = "The desired capacity of the on-demand node group"
  type        = number
}

variable "min_capacity_on_demand" {
  description = "The minimum capacity of the on-demand node group"
  type        = number
}

variable "max_capacity_on_demand" {
  description = "The maximum capacity of the on-demand node group"
  type        = number
}

variable "ondemand_instance_types" {
  description = "On demand instance type"
  type = string
}

variable "eks-sg" {
  description = "The name of the EKS security group"
  type        = string
}


variable "private-subnet" {
  description = "The private subnet IDs for the EKS cluster"
  type        = list(string)
}

variable "eks_iam_cluster_role" {
  description = "The EKS Iam Role"
  type = string
}

variable "aws_region" {
  description = "The AWS region"
  type        = string
}