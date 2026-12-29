resource "aws_db_subnet_group" "epicbook" {
  name        = "${var.cluster-name}-db-subnet-group"
  description = "DB subnet group for EpicBook RDS"

  subnet_ids = var.pri-cidr-block

  tags = {
    Name = "${var.cluster-name}-db-subnet-group"
  }
}

resource "aws_db_instance" "epicbook_db" {
  identifier = "${var.cluster-name}-mysql"

  # Database engine
  engine = "mysql"

  # Small instance suitable for the lab
  instance_class = var.db_instance_class

  # Database storage
  allocated_storage = 20
  storage_type      = "gp2"

  # Database credentials
  username = var.db_username
  password = var.db_password

  iam_database_authentication_enabled = true

  # Database networking
  db_subnet_group_name   = aws_db_subnet_group.epicbook.name
  vpc_security_group_ids = [var.rds_security_group_id]

  # Keep database private
  publicly_accessible = false

  # Lab-friendly settings
  multi_az            = false
  skip_final_snapshot = true

  tags = {
    Name = "${var.cluster-name}-mysql"
  }
}