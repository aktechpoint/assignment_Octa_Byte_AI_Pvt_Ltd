output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.main.name
}

output "eks_cluster_endpoint" {
  description = "EKS API endpoint"
  value       = aws_eks_cluster.main.endpoint
}

output "eks_cluster_ca_certificate" {
  description = "EKS cluster CA certificate"
  value       = aws_eks_cluster.main.certificate_authority[0].data
  sensitive   = true
}

output "configure_kubectl" {
  description = "Command to configure kubectl"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.main.name}"
}

output "rds_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = aws_db_instance.postgres.endpoint
  sensitive   = true
}

output "db_secret_arn" {
  description = "Secrets Manager ARN for DB credentials"
  value       = aws_secretsmanager_secret.db_credentials.arn
}

output "db_secret_name" {
  description = "Secrets Manager secret name for External Secrets"
  value       = aws_secretsmanager_secret.db_credentials.name
}

output "ecr_backend_repository_url" {
  description = "ECR URL for backend images"
  value       = aws_ecr_repository.backend.repository_url
}

output "ecr_frontend_repository_url" {
  description = "ECR URL for frontend images"
  value       = aws_ecr_repository.frontend.repository_url
}

output "aws_lb_controller_role_arn" {
  description = "IAM role ARN for AWS Load Balancer Controller"
  value       = aws_iam_role.aws_lb_controller.arn
}

output "external_secrets_role_arn" {
  description = "IAM role ARN for External Secrets app namespace SA"
  value       = var.install_external_secrets ? aws_iam_role.external_secrets_app[0].arn : null
}

output "backend_app_role_arn" {
  description = "IAM role ARN for backend pods (IRSA)"
  value       = aws_iam_role.backend_app.arn
}

output "infrastructure_dashboard_name" {
  description = "CloudWatch EKS infrastructure dashboard"
  value       = aws_cloudwatch_dashboard.eks_infrastructure.dashboard_name
}

output "application_dashboard_name" {
  description = "CloudWatch EKS application dashboard"
  value       = aws_cloudwatch_dashboard.eks_application.dashboard_name
}

output "sns_alerts_topic_arn" {
  description = "SNS topic for alerts"
  value       = aws_sns_topic.alerts.arn
}

output "argocd_namespace" {
  description = "ArgoCD Kubernetes namespace"
  value       = var.install_argocd ? "argocd" : null
}

output "jenkins_namespace" {
  description = "Jenkins Kubernetes namespace"
  value       = var.install_jenkins ? "jenkins" : null
}
