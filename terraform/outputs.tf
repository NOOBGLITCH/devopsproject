output "ecr_repository_url" {
  description = "URL of the Amazon ECR repository"
  value       = aws_ecr_repository.app.repository_url
}

output "apprunner_service_url" {
  description = "Public URL of the AWS App Runner service"
  value       = "https://${aws_apprunner_service.app.service_url}"
}
