resource "aws_security_group" "eks-cluster-sg" {
  name        = var.eks-sg
  description = "Allow 443 from Jump Server only"

  vpc_id = var.cidr-block.id

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["162.120.188.245/32"] // It should be specific IP range
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = var.eks-sg
  }
}

resource "aws_security_group" "rds_sg" {
  name        = var.rds-sg
  description = "Allow access to RDS instance"

  vpc_id = var.cidr-block.id

  /**ingress {
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    security_groups = ["10.0.0.0/8"] // It should be specific IP range
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }**/

  tags = {
    Name = var.rds-sg
  }
}

resource "aws_vpc_security_group_ingress_rule" "eks_to_rds" {
  security_group_id = aws_security_group.rds_sg.id

  referenced_security_group_id = var.cluster-name.eks[0].vpc_config[0].cluster_security_group_id

  ip_protocol = "tcp"
  from_port   = 3306
  to_port     = 3306

  description = "Allow MySQL from EKS worker nodes"
}
