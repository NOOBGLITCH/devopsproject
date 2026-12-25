variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "iam_user_name" {
  description = "IAM user name with ECR read/write permissions"
  type        = string
  default     = "devopsproject-ecr-user"
}

variable "ecr_repository_name" {
  description = "Amazon ECR repository name"
  type        = string
  default     = "devopsproject"
}

variable "apprunner_service_name" {
  description = "AWS App Runner service name"
  type        = string
  default     = "devopsproject-service"
}
