output "repository" {
  value = {
    name = local.ecr_name
    url  = aws_ecr_repository.this.repository_url
  }
}

output "repository_name" {
  value = local.ecr_name
}

output "repository_url" {
  value = aws_ecr_repository.this.repository_url
}
