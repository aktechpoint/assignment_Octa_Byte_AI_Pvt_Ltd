# 1. aws-credentials-id
#    - Type: AWS Credentials
#    - Access Key + Secret Key OR IAM role for ECR/EKS access
#
# 2. git-credentials-id
#    - Type: Username/Password or SSH key
#    - For pushing kustomization image tag updates
#
# 3. argocd-token
#    - Type: Secret text
#    - ArgoCD API token for sync commands
#
# 4. SLACK_WEBHOOK_URL (optional)
#    - Type: Secret text
#    - For failure notifications

# Required Jenkins plugins:
# - Pipeline
# - Git
# - Docker Pipeline
# - Kubernetes
# - AWS Steps
# - OWASP Dependency-Check (optional)
# - Slack Notification (optional)


# Pipeline jobs to create:
#   1. productservice-ci  -> jenkins/Jenkinsfile.ci
#   2. productservice-cd  -> jenkins/Jenkinsfile.cd
