variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
  default = "book-review"
}

variable "cidr-block" {
  description = "The CIDR block for the VPC"
  type        = string
  default = "10.0.0.0/16"
}

variable "vpc-name" {
  description = "The name of the VPC"
  type        = string
  default = "book-review-vpc"
}

variable "env" {
  description = "The environment"
  type        = string
  default = "dev"
}

variable "igw-name" {
  description = "The name of the internet gateway"
  type        = string
  default = "book-review-igw"
}

variable "public-cidr-block" {
  description = "The CIDR blocks for the public subnets"
  type        = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "pub-sub-name" {
  description = "The name of the public subnets"
  type        = string
  default = "book-review-pub-sub"
}

variable "private-cidr-block" {
  description = "The CIDR blocks for the private subnets"
  type        = list(string)
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "pri-sub-name" {
  description = "The name of the private subnets"
  type        = string
  default = "book-review-pri-sub"
}

variable "db-subnet-cidr-block" {
  description = "The CIDR blocks for the database subnets"
  type        = list(string)
  default = ["10.0.5.0/24", "10.0.6.0/24"]
}

variable "db-sub-name" {
  description = "The name of the database subnets"
  type        = string
  default = "book-review-db-sub"
}

variable "public-rt-name" {
  description = "The name of the public route table"
  type        = string
  default = "book-review-public-rt"
}

variable "eip-name" {
  description = "The name of the EIP"
  type        = string
  default = "book-review-eip"
}

variable "ngw-name" {
  description = "The name of the NAT gateway"
  type        = string
  default = "book-review-ngw"
}

variable "private-rt-name" {
  description = "The name of the private route table"
  type        = string
  default = "book-review-private-rt"
}

variable "db-rt-name" {
  description = "The name of the database route table"
  type        = string
  default = "book-review-db-rt"
}

variable "eks-sg" {
  description = "The eks security group"
  type = string
  default = "book-review-eks-sg"
}

variable "rds-sg" {
  description = "The rds security group"
  type = string
  default = "book-review-rds-sg"
}

variable "is_eks_role_enabled" {
  type = bool
  default = true
}

variable "is_eks_nodegroup_role_enabled" {
  type = bool
  default = true
}

variable "aws_region" {
  type = string
  default = "us-east-1"
}

variable "is_eks_cluster_enabled" {
  description = "For enabling or disabling the creation of the EKS cluster"
  type        = bool
  default     = true
} 

variable "endpoint-private-access" {
  description = "Whether or not the EKS cluster endpoint is accessible privately"
  type        = bool
  default     = true
}

variable "min_capacity_on_demand" {
  description = "The minimum capacity of the on-demand node group"
  type        = number
  default     = 1
}

variable "max_capacity_on_demand" {
  description = "The maximum capacity of the on-demand node group"
  type        = number
  default     = 3
}

variable "ondemand_instance_types" {
  default = ["t3a.medium"]
}

variable "addons" {
  description = "List of addons to be deployed on the EKS cluster"
  type = list(object({
    name    = string
    version = string
  }))
  default = [ {
    name    = "vpc-cni",
    version = "v1.20.0-eksbuild.1"
  },
  {
    name    = "coredns"
    version = "v1.12.2-eksbuild.4"
  },
  {
    name    = "kube-proxy"
    version = "v1.33.0-eksbuild.2"
  },
  {
    name    = "aws-ebs-csi-driver"
    version = "v1.46.0-eksbuild.1"
  }
  # Add more addons as needed ]
  ]

}

variable "endpoint-public-access" {
  description = "Whether or not the EKS cluster endpoint is accessible publicly"
  type        = bool
  default     = false
}

variable "desired_capacity_on_demand" {
  description = "Node desired capacity"
  type = string
  default = "1"
}

