# EKS cluster creation is environment-specific and typically complex (nodegroups, IAM, OIDC, etc).
# For safety and reliability we recommend creating EKS clusters separately (via eksctl or a dedicated Terraform module).
# This repo focuses on ALB/Route53 and providing the k8s manifests plus helper scripts to register node IPs.
