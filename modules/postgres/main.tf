resource "helm_release" "postgres" {
  name = "authentik-postgres"
  repository = "https://charts.bitnami.com/bitnami"
  chart = "postgresql"
  namespace = var.namespace
  create_namespace = false

  values = [ templatefile("/values.yaml.tpl", { postgres_secret_name = var.postgres_secret_name }) ]
}
