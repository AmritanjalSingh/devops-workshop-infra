module "eks" {
  source = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//eks?ref=5272525ef96c2994b385f6a7d64c2fabb35631b0"

  cluster_name        = var.cluster_name
  subnet_ids          = var.subnet_ids
  public_access_cidrs = var.public_access_cidrs
  kubernetes_version  = var.kubernetes_version
  instance_type       = var.instance_type
}
