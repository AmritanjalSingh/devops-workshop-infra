terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "workshop-tfstate-20261205043500-519-1942"
    key          = "msis/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
    profile      = "dev-terraform"
  }

  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = "dev-terraform"
}
