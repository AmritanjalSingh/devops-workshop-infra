variable "aws_region" {
  description = "AWS region containing the AMI and subnet."
  type        = string
}

variable "ami_id" {
  description = "Linux AMI ID in the selected region."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins."
  type        = string
  default     = "t3.medium"
}

variable "subnet_id" {
  description = "Existing public subnet ID."
  type        = string
}

variable "ssh_cidr" {
  description = "Your public IPv4 address in /32 CIDR notation."
  type        = string
}
# -------------------------Jenkins file variables-------------------
variable "fileName" { type = string }
variable "filePermission" { type = string }