resource "helm_release" "authentik" {
  name = "authentik"
  repository = "https://charts.goauthentik.io"
  chart = "authentik"
  namespace = var.namespace
  create_namespace = false

  values = [ templatefile("/values.yaml.tpl", {
    namespace = var.namespace,
    postgres_secret_name = var.postgres_secret_name,
    admin_secret_name = var.admin_secret_name,
    auth_key_secret_name = var.auth_key_secret_name,
    domain = var.domain
  }) ]

  depends_on = [module.postgres.helm_release_postgres]
}
