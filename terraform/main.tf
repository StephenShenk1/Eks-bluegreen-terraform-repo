# main.tf - includes modules or resources (kept minimal because many environments differ)
terraform {
  required_version = ">= 1.0"
}
# The other resource files (alb.tf, route53.tf) define the infrastructure.
