output "cluster_endpoint" { value = module.eks.cluster_endpoint }
output "cluster_ca" { value = module.eks.cluster_ca }
output "cluster_token" { value = module.eks.cluster_token }
output "cluster_name" { value = module.eks.cluster_name }

output "authentik_service" {
  value = {
    svc_name = "authentik"
    namespace = "authentik"
  }
}
