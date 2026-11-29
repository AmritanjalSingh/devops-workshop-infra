# -------------------------EC2 / Jenkins outputs-------------------
output "public_ip" {
  description = "Public IPv4 address of the Jenkins host."
  value       = module.jenkins_ec2.public_ip
}

output "private_key" {
  description = "SSH private key. Restrict access to Terraform state and exported keys."
  value       = module.jenkins_ec2.private_key
  sensitive   = true
}

output "private_key_path" {
  description = "Path to the local SSH private key file."
  value       = module.jenkins_ssh_key.filename
}

# -------------------------ECR outputs-------------------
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

output "iam_role_name" {
  description = "Jenkins EC2 IAM role name for attaching additional policies."
  value       = module.jenkins_ec2.iam_role_name
}
