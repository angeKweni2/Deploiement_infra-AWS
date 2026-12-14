#!/bin/bash
set -e

REGION="us-east-1"

aws s3api create-bucket \
    --bucket heh-tfstate-dev-ktad \
    --region $REGION

aws s3api create-bucket \
    --bucket heh-tfstate-staging-ktad \
    --region $REGION

aws s3api create-bucket \
    --bucket heh-tfstate-prod-ktad \
    --region $REGION

echo "Buckets créés."