module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = ">= 19.0.0"

  cluster_name    = var.cluster_name
  cluster_version = "1.28"
  subnets         = var.private_subnets
  vpc_id          = var.vpc_id

  node_groups = {
    default = {
      desired_capacity = var.node_desired
      min_capacity     = 1
      max_capacity     = var.node_desired + 1
      instance_types   = [var.node_instance_type]
      subnet_ids       = var.private_subnets
    }
  }

  manage_aws_auth = true
}
