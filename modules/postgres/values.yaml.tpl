global:
  postgresql:
    postgresqlDatabase: authentik
    postgresqlUsername: authentik

primary:
  persistence:
    enabled: true
    size: 20Gi
    storageClass: "gp3"

auth:
  existingSecret: """"
  existingSecretKey: "POSTGRES_PASSWORD"

primary:
  resources:
    requests:
      cpu: 250m
      memory: 512Mi
