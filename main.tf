module "vpc_module" {
  source = "./modules/vpc"
  vpc_cidr_block = var.vpc_cidr_block
  project_name = var.project_name
  pub_sub1_cidr_block = var.pub_sub1_cidr_block
  pub_sub2_cidr_block = var.pub_sub2_cidr_block
  pri_sub1_cidr_block = var.pri_sub1_cidr_block
  pri_sub2_cidr_block = var.pri_sub2_cidr_block
}

module "iam_module" {
  source = "./modules/iam"
  project_name = var.project_name
}

module "eks_module" {
  source = "./modules/eks"
  project_name = var.project_name
  eks_cluster_role_arn = module.iam_module.eks_cluster_role_arn
  pub_sub1_id = module.vpc_module.pub_sub1_id
  pub_sub2_id = module.vpc_module.pub_sub2_id
  pri_sub1_id = module.vpc_module.pri_sub1_id
  pri_sub2_id = module.vpc_module.pri_sub2_id
  eks_node_group_role_arn = module.iam_module.eks_node_group_role_arn
}
