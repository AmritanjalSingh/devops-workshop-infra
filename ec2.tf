
module "jenkins_ec2" {
  source        = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//ec2?ref=ec2-module"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  ssh_cidr      = var.ssh_cidr
}

module "jenkins_ssh_key" {
  source         = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//local-file?ref=local-file"
  fileName       = var.fileName
  content        = "${chomp(module.jenkins_ec2.private_key)}\n"
  filePermission = var.filePermission
}
