provider "aws" {
  region = var.aws_region
}

module "jenkins_ec2" {
  source = "git::file:///home/darshan/msis/devops-workshop-terraform-modules//ec2?ref=ec2-module"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  ssh_cidr      = var.ssh_cidr
}
