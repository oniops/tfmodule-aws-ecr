locals {
  ecr_name           = var.ecr_name != null ? var.ecr_name : "${var.context.name_prefix}-${var.app_name}-ecr"
  enabled_encryption = var.kms_key != null ? true : false
  encryption_type    = local.enabled_encryption ? var.encryption_type : null
}

resource "aws_ecr_repository" "this" {
  name                 = local.ecr_name
  image_tag_mutability = var.image_tag_mutability
  force_delete         = var.force_delete_enabled

  dynamic "image_tag_mutability_exclusion_filter" {
    for_each = (var.image_tag_mutability == "IMMUTABLE_WITH_EXCLUSION" || var.image_tag_mutability == "MUTABLE_WITH_EXCLUSION") && var.image_tag_mutability_exclusion_filter != null ? var.image_tag_mutability_exclusion_filter : []
    content {
      filter      = image_tag_mutability_exclusion_filter.value.filter
      filter_type = image_tag_mutability_exclusion_filter.value.filter_type
    }
  }

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  dynamic "encryption_configuration" {
    for_each = local.enabled_encryption ? [true] : []
    content {
      encryption_type = local.encryption_type
      kms_key         = var.kms_key
    }
  }

  tags = merge(var.context.tags, {
    Name = local.ecr_name
  })
}

resource "aws_ecr_lifecycle_policy" "this" {
  count      = var.image_limit > 0 ? 1 : 0
  repository = aws_ecr_repository.this.name
  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = format("keep last %s images", var.image_limit)
        action = {
          type = "expire"
        }
        selection = {
          tagStatus   = var.expire_tag_status
          countType   = var.expire_count_type
          countNumber = var.image_limit
        }
      }
    ]
  })
}
