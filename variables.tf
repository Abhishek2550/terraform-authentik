variable "aws_region" { type = string, default = "us-east-1" }
variable "cluster_name" { type = string, default = "authentik-eks" }

variable "aws_access_key" { type = string, default = "" , sensitive = true }
variable "aws_secret_key" { type = string, default = "" , sensitive = true }

variable "node_instance_type" { type = string, default = "t3.medium" }
variable "node_desired" { type = number, default = 2 }

variable "postgres_password" { type = string, sensitive = true }
variable "authentik_admin_password" { type = string, sensitive = true }
variable "authentik_secret_key" { type = string, sensitive = true }

variable "authentik_domain" { type = string, default = "authentik.example.com" }
