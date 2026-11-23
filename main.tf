terraform {
  required_version = ">= 1.10.0"

  backend "s3" {}

  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "eks" {
  source = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//eks?ref=469d9f1ca20421b6b4afa5da270b111d2e99acfe"

  cluster_name        = var.cluster_name
  subnet_ids          = var.subnet_ids
  public_access_cidrs = var.public_access_cidrs
}

output "cluster_name" {
  value = module.eks.cluster_name
}
