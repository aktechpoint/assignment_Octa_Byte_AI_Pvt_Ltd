#!/bin/bash
# Patch Kubernetes overlay placeholders with Terraform outputs
# Usage: ./kubernetes/scripts/setup-overlays.sh staging|production
set -euo pipefail

ENV="${1:-staging}"
OVERLAY_DIR="kubernetes/overlays/${ENV}"
TF_DIR="terraform-kubernetes"

echo "Reading Terraform outputs from ${TF_DIR}..."
cd "$(dirname "$0")/../.."

BACKEND_IRSA=$(terraform -chdir="${TF_DIR}" output -raw backend_app_role_arn)
EXTERNAL_SECRETS_IRSA=$(terraform -chdir="${TF_DIR}" output -raw external_secrets_role_arn)
ECR_BACKEND=$(terraform -chdir="${TF_DIR}" output -raw ecr_backend_repository_url)
ECR_FRONTEND=$(terraform -chdir="${TF_DIR}" output -raw ecr_frontend_repository_url)
DB_SECRET=$(terraform -chdir="${TF_DIR}" output -raw db_secret_name)
AWS_REGION=$(terraform -chdir="${TF_DIR}" output -raw 2>/dev/null || echo "us-east-1")

# Read region from tfvars if output not available
if [ -z "${AWS_REGION}" ] || [ "${AWS_REGION}" = "null" ]; then
  AWS_REGION="us-east-1"
fi

for file in "${OVERLAY_DIR}/kustomization.yaml" \
            kubernetes/base/backend/serviceaccount.yaml \
            kubernetes/base/secrets/external-secret.yaml; do
  if [ -f "$file" ]; then
    sed -i.bak \
      -e "s|BACKEND_IRSA_ROLE_ARN|${BACKEND_IRSA}|g" \
      -e "s|EXTERNAL_SECRETS_IRSA_ROLE_ARN|${EXTERNAL_SECRETS_IRSA}|g" \
      -e "s|ECR_BACKEND_REPO|${ECR_BACKEND}|g" \
      -e "s|ECR_FRONTEND_REPO|${ECR_FRONTEND}|g" \
      -e "s|DB_SECRET_NAME|${DB_SECRET}|g" \
      -e "s|AWS_REGION|${AWS_REGION}|g" \
      "$file"
    rm -f "${file}.bak"
  fi
done

cd "${OVERLAY_DIR}"
kustomize edit set image "BACKEND_IMAGE=${ECR_BACKEND}:latest"
kustomize edit set image "FRONTEND_IMAGE=${ECR_FRONTEND}:latest"

echo "Patched ${OVERLAY_DIR} with Terraform outputs."
echo "Apply with: kubectl apply -k ${OVERLAY_DIR}"
echo "Or via ArgoCD: argocd app sync productservice-${ENV}"
