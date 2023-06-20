output "repository_name" {
  value = local.ecr_name
}

output "repository_url" {
  value = aws_ecr_repository.this.repository_url
}
