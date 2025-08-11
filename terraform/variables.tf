variable "aws_region" {
  type    = string
  default = "eu-west-1"
}

variable "vpc_id" {
  type        = string
  description = "VPC id where ALB and target groups will live"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet ids (at least two) for ALB"
}

variable "alb_name" {
  type    = string
  default = "eks-bluegreen-alb"
}

variable "domain_name" {
  type        = string
  description = "Route53 hosted zone name, e.g. example.com"
}

variable "subdomain" {
  type        = string
  default     = "app"
  description = "Subdomain to point to ALB, e.g. app.example.com"
}
