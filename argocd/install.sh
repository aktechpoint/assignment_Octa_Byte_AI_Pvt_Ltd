#!/bin/bash
# Apply ArgoCD project and applications to the EKS cluster
set -euo pipefail

echo "Applying ArgoCD project..."
kubectl apply -f argocd/projects/

echo "Applying ArgoCD applications..."
kubectl apply -f argocd/applications/

echo "Done. Staging will auto-sync. Production requires manual sync:"
echo "  argocd app sync productservice-production"
