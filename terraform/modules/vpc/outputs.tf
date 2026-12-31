output "cidr_block_id" {
  value = aws_vpc.vpc.id
}

output "private_subnet_ids" {
  value = aws_subnet.private-subnet[*].id
}

output "db-subnet_ids" {
  value = aws_subnet.db-subnet[*].id
}