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

output "iam_role_name" {
  description = "Jenkins EC2 IAM role name for attaching additional policies."
  value       = module.jenkins_ec2.iam_role_name
}
