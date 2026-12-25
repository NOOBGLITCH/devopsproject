# IAM User with ECR Read/Write permissions
resource "aws_iam_user" "ecr_user" {
  name = var.iam_user_name
}

resource "aws_iam_user_policy_attachment" "ecr_power_user" {
  user       = aws_iam_user.ecr_user.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

# IAM Role for AWS App Runner to pull images from ECR
resource "aws_iam_role" "apprunner_ecr_access" {
  name = "${var.apprunner_service_name}-ecr-access"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "build.apprunner.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "apprunner_ecr_access" {
  role       = aws_iam_role.apprunner_ecr_access.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSAppRunnerServicePolicyForECRAccess"
}
