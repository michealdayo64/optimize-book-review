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