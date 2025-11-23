module "vpc" {
  source = "./modules/vpc"
  region = var.aws_region
  name   = var.cluster_name
}

module "eks" {
  source = "./modules/eks"
  cluster_name = var.cluster_name
  region       = var.aws_region
  vpc_id       = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  private_subnets = module.vpc.private_subnets
  node_instance_type = var.node_instance_type
  node_desired = var.node_desired
}

provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(module.eks.cluster_ca)
  token                  = module.eks.cluster_token
  load_config_file       = false
}

provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(module.eks.cluster_ca)
    token                  = module.eks.cluster_token
    load_config_file       = false
  }
}

module "secret" {
  source = "./modules/secret"
  namespace = "authentik"
  postgres_password = var.postgres_password
  authentik_admin_password = var.authentik_admin_password
  authentik_secret_key = var.authentik_secret_key
}

module "storage" {
  source = "./modules/storage"
  namespace = "authentik"
}

module "postgres" {
  source = "./modules/postgres"
  namespace = "authentik"
  postgres_secret_name = module.secret.postgres_secret_name
}

module "authentik" {
  source = "./modules/authentik"
  namespace = "authentik"
  postgres_secret_name = module.secret.postgres_secret_name
  admin_secret_name = module.secret.authentik_admin_secret_name
  auth_key_secret_name = module.secret.authentik_key_secret_name
  domain = var.authentik_domain

  depends_on = [module.postgres, module.storage]
}
