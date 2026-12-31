variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
}

variable "cidr-block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "vpc-name" {
  description = "The name of the VPC"
  type        = string
}

variable "env" {
  description = "The environment"
  type        = string
}

variable "igw-name" {
  description = "The name of the internet gateway"
  type        = string
}

variable "public-cidr-block" {
  description = "The CIDR blocks for the public subnets"
  type        = list(string)
}

variable "pub-sub-name" {
  description = "The name of the public subnets"
  type        = string
}

variable "private-cidr-block" {
  description = "The CIDR blocks for the private subnets"
  type        = list(string)
}

variable "pri-sub-name" {
  description = "The name of the private subnets"
  type        = string
}

variable "public-rt-name" {
  description = "The name of the public route table"
  type        = string
}

variable "eip-name" {
  description = "The name of the EIP"
  type        = string
}

variable "ngw-name" {
  description = "The name of the NAT gateway"
  type        = string
}

variable "private-rt-name" {
  description = "The name of the private route table"
  type        = string
}

variable "db-subnet-cidr-block" {
  description = "The CIDR blocks for the database subnets"
  type        = list(string)
  
}

variable "db-sub-name" {
  description = "The name of the database subnets"
  type        = string
}

variable "db-rt-name" {
  description = "The name of the database route table"
  type        = string
}