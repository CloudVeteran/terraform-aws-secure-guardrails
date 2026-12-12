terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "workload_guardrails" {
  source = "../../modules/secure-storage-and-network"

  name_prefix           = "demo-workload"
  vpc_id                = "vpc-0123456789abcdef0"
  allowed_ingress_cidrs = ["10.0.10.0/24"]
  allowed_egress_cidr   = "10.0.0.0/16"

  tags = {
    Environment = "lab"
    ManagedBy   = "terraform"
    ControlSet  = "cis-aws-soc2"
  }
}