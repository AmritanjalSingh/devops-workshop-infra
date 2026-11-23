variable "aws_region" {
  description = "AWS region for the EKS cluster."
  type        = string
  default     = "ap-south-1"
  nullable    = false
}

variable "aws_profile" {
  description = "AWS CLI profile used by the AWS provider."
  type        = string
  default     = "dev-terraform"
  nullable    = false
}

variable "cluster_name" {
  description = "Unique EKS cluster name for the workshop team."
  type        = string
}

variable "subnet_ids" {
  description = "Existing private subnets in the same VPC and at least two Availability Zones."
  type        = list(string)
}

variable "public_access_cidrs" {
  description = "IPv4 CIDRs allowed to reach the public Kubernetes API endpoint."
  type        = list(string)
}

variable "kubernetes_version" {
  description = "EKS Kubernetes version. Leave null to use the AWS default."
  type        = string
  default     = null
}

variable "instance_type" {
  description = "x86-64 EC2 instance type for the managed nodes."
  type        = string
  default     = "t3.medium"
}
