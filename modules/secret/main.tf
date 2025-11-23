resource "kubernetes_namespace" "ns" {
  metadata { name = var.namespace }
}

resource "kubernetes_secret" "postgres" {
  metadata { name = "authentik-postgres-secret" namespace = kubernetes_namespace.ns.metadata[0].name }
  string_data = { POSTGRES_PASSWORD = var.postgres_password }
  type = "Opaque"
}

resource "kubernetes_secret" "authadmin" {
  metadata { name = "authentik-admin-secret" namespace = kubernetes_namespace.ns.metadata[0].name }
  string_data = { AUTHENTIK_BOOTSTRAP_PASSWORD = var.authentik_admin_password }
  type = "Opaque"
}

resource "kubernetes_secret" "authkey" {
  metadata { name = "authentik-secret-key" namespace = kubernetes_namespace.ns.metadata[0].name }
  string_data = { AUTHENTIK_SECRET_KEY = var.authentik_secret_key }
  type = "Opaque"
}

output "postgres_secret_name" { value = kubernetes_secret.postgres.metadata[0].name }
output "authentik_admin_secret_name" { value = kubernetes_secret.authadmin.metadata[0].name }
output "authentik_key_secret_name" { value = kubernetes_secret.authkey.metadata[0].name }
