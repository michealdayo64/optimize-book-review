

/**resource "random_integer" "random_suffix" {
  min = 1000
  max = 9999
}**/

module "vpc" {
  source = "./modules/vpc"

  cluster-name       = var.cluster-name
  cidr-block          = var.cidr-block
  vpc-name            = var.vpc-name
  public-cidr-block     = var.public-cidr-block
  pub-sub-name       = var.pub-sub-name
  private-cidr-block     = var.private-cidr-block
  pri-sub-name       = var.pri-sub-name
  public-rt-name     = var.public-rt-name
  igw-name           = var.igw-name
  eip-name           = var.eip-name
  ngw-name           = var.ngw-name
  private-rt-name    = var.private-rt-name
  db-subnet-cidr-block = var.db-subnet-cidr-block
  db-sub-name        = var.db-sub-name
  db-rt-name         = var.db-rt-name
  env                = var.env
}

module "sgr" {
  source = "./modules/sgr"

  cluster-name = module.vpc.cluster-name
  cidr-block_id = module.vpc.cidr_block_id
  eks-sg = var.eks-sg
  rds-sg = var.rds-sg
}

module "eks" {
  source = "./modules/eks"
  cluster-name = module.vpc.cluster-name
  endpoint-private-access = var.endpoint-private-access
  private_subnet_ids = module.vpc.private_subnet_ids
  eks_iam_cluster_role_arn = module.iam.eks_iam_cluster_role_arn
  is_eks_cluster_enabled = var.is_eks_cluster_enabled
  min_capacity_on_demand = var.min_capacity_on_demand
  max_capacity_on_demand = var.max_capacity_on_demand
  ondemand_instance_types = var.ondemand_instance_types
  env = var.env
  addons = var.addons
  endpoint-public-access = var.endpoint-public-access
  eks_cluster_sg_id = module.sgr.eks_cluster_sg_id
  desired_capacity_on_demand = var.desired_capacity_on_demand
}

module "iam" {
  source = "./modules/iam"

  cluster-name = module.vpc.cluster-name
  aws_region = var.aws_region
  is_eks_role_enabled = var.is_eks_role_enabled
  is_eks_nodegroup_role_enabled = var.is_eks_nodegroup_role_enabled
  rds_resource_id = module.rds.rds_resource_id
  rds_db_username = module.rds.rds_db_username
  tls_certificate_url = module.eks.tls_certificate_url
  tls_certificate_fingerprint = module.eks.tls_certificate_fingerprint
}



module "rds" {
  source = "./modules/rds"

  cluster-name = module.vpc.cluster-name
  rds_sg_id = module.sgr.rds_sg_id
  aws_region = var.aws_region
  rds_resource_id = module.rds.rds_resource_id
  rds_db_username = module.rds.rds_db_username
}


