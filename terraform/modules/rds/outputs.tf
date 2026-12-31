output "rds_resource_id" {
  value = aws_db_instance.rds-instance.resource_id
}

output "rds_db_username" {
  value = aws_db_instance.rds-instance.username
}