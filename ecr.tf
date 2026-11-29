module "canteen_api_ecr" {
  source = "git::https://github.com/Darshanbc/devops-workshop-terraform-modules.git//ecr?ref=ecr-module&depth=1"

  repository_name                        = var.repository_name
  image_tag_mutability                   = var.image_tag_mutability
  image_tag_mutability_exclusion_filters = var.image_tag_mutability_exclusion_filters
  scan_on_push                           = var.scan_on_push
  encryption                             = var.encryption
  force_delete                           = var.force_delete
  lifecycle_policy                       = var.lifecycle_policy
  repository_policy                      = var.repository_policy
  pull_role_name                         = module.jenkins_ec2.iam_role_name
  tags                                   = var.tags
}
