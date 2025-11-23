variable "namespace" { type = string }
variable "postgres_password" { type = string, sensitive = true }
variable "authentik_admin_password" { type = string, sensitive = true }
variable "authentik_secret_key" { type = string, sensitive = true }
