# ECR
variable "app_name" {
  description = "application name"
  type        = string
}

variable "ecr_name" {
  description = "ecr image name"
  type        = string
  default     = null
}

variable "image_tag_mutability" {
  description = "image tag mutability"
  type        = string
  default     = "MUTABLE"
}

variable "image_tag_mutability_exclusion_filter" {
  type        = list(map(string))
  default     = null
  description = <<EOF
Configuration block that defines filters to specify which image tags can override the default tag mutability setting.
Only applicable when image_tag_mutability is set to IMMUTABLE_WITH_EXCLUSION or MUTABLE_WITH_EXCLUSION

[example]
image_tag_mutability_exclusion_filter = [
  {
    filter      = "latest"
    filter_type = "WILDCARD"
  }
]
EOF
}

variable "scan_on_push" {
  description = "image scan on push"
  type        = bool
  default     = true
}

variable "force_delete_enabled" {
  description = "If true, will delete the repository even if it contains images."
  type        = bool
  default     = true
}

variable "encryption_type" {
  description = "The encryption type to use for the repository. Valid values are AES256 or KMS."
  type        = string
  default     = "KMS"
}

variable "image_limit" {
  description = "ECR docker image limit count."
  type        = number
  default     = 12
}

variable "expire_count_type" {
  description = "Valid value is imageCountMoreThan or sinceImagePushed"
  type        = string
  default     = "imageCountMoreThan"
}

variable "expire_tag_status" {
  description = ""
  type        = string
  default     = "any"
}

variable "kms_key" {
  description = "The ARN of the KMS key to use when encryption_type is KMS. If not specified, uses the default AWS managed key for ECR."
  type        = string
  default     = null
}
