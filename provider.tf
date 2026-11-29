terraform {
  required_version = ">= 1.10.0"

  backend "s3" {
    bucket       = "workshop-tfstate-20261129133855-6888-24593"
    key          = "msis/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
    profile      = "dev-terraform"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}
