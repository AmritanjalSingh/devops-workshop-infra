variable "aws_region" {
  description = "AWS region for the ECR repository."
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

variable "repository_name" {
  description = "Name of the private ECR repository."
  type        = string
  default     = "canteen-api"
  nullable    = false
}

variable "image_tag_mutability" {
  description = "Whether image tags can be overwritten."
  type        = string
  default     = "IMMUTABLE"
  nullable    = false
}

variable "image_tag_mutability_exclusion_filters" {
  description = "Wildcard tag patterns whose mutability is reversed in an exclusion mode."
  type        = set(string)
  default     = []
  nullable    = false
}

variable "scan_on_push" {
  description = "Enable repository-level basic scanning on push. Set to null to omit the scanning block."
  type        = bool
  default     = true
}

variable "encryption" {
  description = "Encryption type and optional customer-managed KMS key ARN for the repository."
  type = object({
    encryption_type = optional(string, "AES256")
    kms_key         = optional(string)
  })
  default  = {}
  nullable = false
}

variable "force_delete" {
  description = "Allow Terraform to delete the repository while it still contains images."
  type        = bool
  default     = false
  nullable    = false
}

variable "lifecycle_policy" {
  description = "Optional ECR image lifecycle policy as a JSON string."
  type        = string
  default     = null
}

variable "repository_policy" {
  description = "Optional ECR repository access policy as a JSON string."
  type        = string
  default     = null
}

variable "tags" {
  description = "AWS tags to assign to the repository."
  type        = map(string)
  default     = {}
  nullable    = false
}
