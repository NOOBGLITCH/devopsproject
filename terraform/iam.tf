# IAM User with ECR Read/Write permissions
resource "aws_iam_user" "ecr_user" {
  name = var.iam_user_name
}

resource "aws_iam_user_policy_attachment" "ecr_power_user" {
  user       = aws_iam_user.ecr_user.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPowerUser"
}

# IAM Role for ECS Task Execution (pulling images from ECR & logging)
resource "aws_iam_role" "ecs_task_execution" {
  name = "${var.apprunner_service_name}-ecs-exec-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution" {
  role       = aws_iam_role.ecs_task_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}
