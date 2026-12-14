# Deploiement_infra-AWS
Projet mettant en pratique l'automatisation du deploiement d'une infrastructure AWS avec Terraform et GitHub Actions 

## Création des buckets S3 sous Windows

Le script Bash `scritps/create_bucket.sh` peut être exécuté avec Git Bash ou WSL. Sous PowerShell, utilisez plutôt sa version native :

```powershell
aws configure
.\scritps\create_bucket.ps1
```

Configurez auparavant des identifiants AWS disposant de la permission `s3:CreateBucket`. Les noms de buckets S3 sont uniques à l'échelle mondiale : si l'un des noms définis dans le script est déjà pris, la création échouera. Les buckets sont créés dans la région `us-east-1`.
