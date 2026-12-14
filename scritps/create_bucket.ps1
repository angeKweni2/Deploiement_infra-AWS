$ErrorActionPreference = "Stop"

$region = "us-east-1"
$buckets = @(
    "heh-tfstate-dev-ktad",
    "heh-tfstate-staging-ktad",
    "heh-tfstate-prod-ktad"
)

if (-not (Get-Command aws -ErrorAction SilentlyContinue)) {
    throw "AWS CLI introuvable. Installez AWS CLI et vérifiez qu'il est disponible dans PATH."
}

foreach ($bucket in $buckets) {
    & aws s3api create-bucket --bucket $bucket --region $region
    if ($LASTEXITCODE -ne 0) {
        throw "Échec de création du bucket '$bucket' (code de sortie AWS CLI : $LASTEXITCODE)."
    }
}

Write-Host "Buckets créés."
