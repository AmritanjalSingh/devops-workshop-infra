output "repository_name" {
  description = "Name of the ECR repository."
  value       = module.canteen_api_ecr.repository_name
}

output "repository_url" {
  description = "Repository URL used to tag and push images from Jenkins."
  value       = module.canteen_api_ecr.repository_url
}

output "repository_arn" {
  description = "ARN of the ECR repository for Jenkins IAM permissions."
  value       = module.canteen_api_ecr.repository_arn
}

output "registry_id" {
  description = "AWS account ID of the private registry."
  value       = module.canteen_api_ecr.registry_id
}
