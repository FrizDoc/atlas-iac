locals {
  public_subnets  = ["10.30.0.0/24", "10.30.1.0/24"]
  app_subnets     = ["10.30.10.0/24", "10.30.11.0/24"]
  data_subnets    = ["10.30.20.0/24", "10.30.21.0/24"]
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.21.0"

  name = "${var.project_name}-${var.environment}"
  cidr = var.vpc_cidr
  azs  = var.availability_zones

  public_subnets  = local.public_subnets
  private_subnets = local.app_subnets
  database_subnets = local.data_subnets

  enable_dns_support   = true
  enable_dns_hostnames = true

  # Lab cost optimization only: one NAT Gateway is an AZ-level dependency.
  # Production design should evaluate one NAT per AZ and/or VPC endpoints.
  enable_nat_gateway     = true
  single_nat_gateway     = true
  one_nat_gateway_per_az = false
  create_database_subnet_group = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }
  private_subnet_tags = {
    "ecs" = "private"
  }
}
