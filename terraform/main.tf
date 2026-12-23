module "ecr" {
  source = "./modules/ecr"
}

module "vpc" {
  source = "./modules/vpc"
}

module "iam" {
  source = "./modules/iam"
}


module "eks" {
  source = "./modules/eks"

  project_name       = "hello-world"
  cluster_role_arn   = module.iam.eks_cluster_role_arn
  private_subnet_ids = module.vpc.private_subnet_ids
}


module "node_group" {
  source = "./modules/node-group"

  project_name       = "hello-world"
  cluster_name       = module.eks.cluster_name
  node_role_arn      = module.iam.eks_node_role_arn
  private_subnet_ids = module.vpc.private_subnet_ids
}
