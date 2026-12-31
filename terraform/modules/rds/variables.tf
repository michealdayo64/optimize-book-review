variable "cluster-name" {
  description = "The name of the cluster"
  type        = string
}

variable "pri-cidr-block" {
  description = "The CIDR blocks for the private subnets"
  type        = list(string)
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

variable "db_username" {
  description = "Database administrator username"
  type        = string
  #default = "admin"
}

variable "db_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}

variable "rds_sg_id" {
  description = "The security group ID for the RDS instance"
  type        = string
}

variable "db-subnet_ids" {
  description = "The subnet IDs for the RDS instance"
  type        = list(string)
}