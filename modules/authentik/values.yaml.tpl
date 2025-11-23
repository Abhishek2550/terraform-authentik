replicaCount: 2

env:
  AUTHENTIK_BOOTSTRAP_PASSWORD:
    existingSecret: """"
    existingSecretKey: "AUTHENTIK_BOOTSTRAP_PASSWORD"
  AUTHENTIK_SECRET_KEY:
    existingSecret: """"
    existingSecretKey: "AUTHENTIK_SECRET_KEY"

postgresql:
  enabled: false
  host: "authentik-postgres..svc.cluster.local"
  port: 5432
  username: authentik
  password:
    existingSecret: """"
    existingSecretKey: "POSTGRES_PASSWORD"
  database: authentik

service:
  type: LoadBalancer
  port: 9000

ingress:
  enabled: false
