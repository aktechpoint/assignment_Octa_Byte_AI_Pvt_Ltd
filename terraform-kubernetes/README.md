# Terraform Kubernetes (EKS) Infrastructure

Provisions AWS EKS cluster with PostgreSQL RDS, ALB Ingress, Secrets Manager, Jenkins, and ArgoCD.



## Prerequisites

- AWS CLI configured
- Terraform >= 1.5
- S3 state backend bootstrapped 





## State Management

Uses separate S3 state key




## Security

- RDS in private subnets, encrypted at rest
- DB credentials in AWS Secrets Manager (synced to K8s via External Secrets Operator)
- IRSA for pod-level AWS permissions (no static credentials in pods)
- EKS nodes in private subnets

## Backup Strategy

- RDS automated backups (7-day retention, configurable) and we have lambda to schedule corn event  backup also 
- Production: Multi-AZ, deletion protection, final snapshot on destroy
