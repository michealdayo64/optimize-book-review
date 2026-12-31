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

variable "pub-cidr-block" {
  description = "The CIDR blocks for the public subnets"
  type        = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "pub-sub-name" {
  description = "The name of the public subnets"
  type        = string
  default = "book-review-pub-sub"
}

variable "pri-cidr-block" {
  description = "The CIDR blocks for the private subnets"
  type        = list(string)
  default = ["10.0.4.0/24", "10.0.5.0/24", "10.0.6.0/24"]
}

variable "pri-sub-name" {
  description = "The name of the private subnets"
  type        = string
  default = "book-review-pri-sub"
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