output "cluster_endpoint" { value = module.eks.cluster_endpoint }
output "cluster_ca" { value = module.eks.cluster_certificate_authority_data }
output "cluster_token" { value = module.eks.cluster_token }
output "cluster_name" { value = module.eks.cluster_name }
