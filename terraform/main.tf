

/**resource "random_integer" "random_suffix" {
  min = 1000
  max = 9999
}**/

module "vpc" {
  source = "./modules/vpc"

  cluster-name       = var.cluster-name
  cidr-block          = var.cidr-block
  vpc-name            = var.vpc-name
  pub-cidr-block     = var.pub-cidr-block
  pub-sub-name       = var.pub-sub-name
  pri-cidr-block     = var.pri-cidr-block
  pri-sub-name       = var.pri-sub-name
  public-rt-name     = var.public-rt-name
  igw-name           = var.igw-name
  eip-name           = var.eip-name
  ngw-name           = var.ngw-name
  private-rt-name    = var.private-rt-name
  env                = var.env
}

module "sgr" {
  source = "./modules/sgr"

  cluster-name = module.vpc.cluster-name
  cidr-block_id = module.vpc.cidr_block_id
  eks-sg = var.eks-sg
  rds-sg = var.rds-sg
}

module "iam" {
  source = "./modules/iam"

  cluster-name = module.vpc.cluster-name
  aws_region = var.aws_region
  is_eks_role_enabled = var.is_eks_role_enabled
  is_eks_nodegroup_role_enabled = var.is_eks_nodegroup_role_enabled
  iam_openid_connect_provider_url = module.eks.aws_iam_openid_connect_provider_url
  aws_iam_openid_connect_provider_arn = module.eks.aws_iam_openid_connect_provider_arn
  rds_resource_id = module.rds.rds_resource_id
  rds_db_username = module.rds.rds_db_username
}

module "eks" {
  source = "./modules/eks"

  eks_iam_cluster_role = module.iam.eks_iam_cluster_role
  
}

module "rds" {
  source = "./modules/rds"

  cluster-name = module.vpc.cluster-name
  aws_region = var.aws_region
  rds_resource_id = module.rds.rds_resource_id
  rds_db_username = module.rds.rds_db_username
}


