# Eks-bluegreen-terraform-repo

This repository provides Terraform configs to create an ALB, two target groups (blue & green), listener,
and Route53 alias. It also includes Kubernetes manifests (Deployment/Service/Ingress) and a helper script
to register EKS node IPs into the target groups.

**Important:** This repo does NOT create EKS clusters. Create your EKS clusters (eks-blue & eks-green) using your preferred method (eksctl, Terraform EKS module, or AWS Console) and ensure their worker nodes are in the same VPC and public/private subnets you specify.

## Quick start

1. Copy this repo to your machine and `cd` into it.
2. Update `terraform/variables.tf` or pass variables during `terraform apply`:
   - aws_region
   - vpc_id
   - public_subnet_ids (list)
   - domain_name (example.com)
   - subdomain (app)

3. Initialize and apply Terraform:
```bash
cd terraform
terraform init
terraform apply -var='vpc_id=YOUR_VPC' -var='public_subnet_ids=["subnet-aaa","subnet-bbb"]' -var='domain_name=example.com' -var='subdomain=bluegreen'
```

4. Deploy the Kubernetes manifests to both clusters (after switching kubectl context):
```bash
kubectl config use-context eks-blue
kubectl apply -f ../k8s/

kubectl config use-context eks-green
kubectl apply -f ../k8s/
```

5. Register node IPs with target groups (run per-cluster):
```bash
# Replace with terraform outputs or ARNs
TG_BLUE_ARN=$(terraform output -raw tg_blue_arn)
TG_GREEN_ARN=$(terraform output -raw tg_green_arn)

./scripts/register_targets.sh eks-blue $TG_BLUE_ARN
./scripts/register_targets.sh eks-green $TG_GREEN_ARN
```

6. Switch traffic between blue/green by modifying listener default action (example using AWS CLI):
```bash
aws elbv2 modify-listener --listener-arn <listener_arn> --default-actions Type=forward,TargetGroupArn=<tg-green_arn>
```

## Files included
- terraform/: Terraform configs (ALB, target groups, listener, Route53)
- k8s/: Kubernetes manifests (deployment, service, ingress)
- scripts/: register_targets.sh helper script
