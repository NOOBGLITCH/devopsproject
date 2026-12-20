# devopsproject

## Overview
This repository outlines a DevOps workflow for provisioning AWS infrastructure with Terraform, containerizing an application with Docker, pushing the image to Amazon ECR, and deploying it with AWS App Runner via GitHub Actions.

## Directory & Files Structure
```text
devopsproject/
├── .dockerignore
├── README.md
├── .github/
│   └── workflows/
│       └── deploy.yml          # (Planned) GitHub Actions CI/CD workflow
├── terraform/
│   ├── provider.tf             # AWS provider configuration
│   ├── variables.tf            # Input variables (region, repo name, etc.)
│   ├── iam.tf                  # IAM user (created via root account) with ECR read/write permissions
│   ├── ecr.tf                  # Amazon ECR repository
│   ├── apprunner.tf            # AWS App Runner service configuration
│   └── outputs.tf              # Outputs (ECR repository URL, App Runner public URL)
├── dockerfile/
│   └── Dockerfile              # Multi-stage Dockerfile (Frontend build + Backend runtime)
└── app/
    ├── Frontend/               # Vite + React frontend
    └── Backend/                # Node.js Express backend
```

## Terraform Files Flow
1. **`provider.tf`** — Configures the AWS provider and region.
2. **`variables.tf`** — Defines configurable variables (e.g., AWS region, ECR repo name, App Runner service name).
3. **`iam.tf`** — Uses the root account to create an IAM user with Amazon ECR read/write permissions.
4. **`ecr.tf`** — Provisions the Amazon ECR repository to store the Docker image.
5. **`apprunner.tf`** — Configures AWS App Runner to pull the image from ECR and run the service.
6. **`outputs.tf`** — Exports the ECR repository URL and the AWS App Runner public URL.

## GitHub Actions Workflow Flow
1. **Run Terraform (`terraform/`)**:
   - Initialize and apply Terraform (`terraform init` → `terraform apply`) to create the IAM user, ECR repository, and App Runner service.
2. **Build & Push Docker Image**:
   - Authenticate to Amazon ECR using the provisioned IAM credentials.
   - Build the image from the repository root using `dockerfile/Dockerfile`:
     ```bash
     docker build -f dockerfile/Dockerfile -t <ecr-repo-url>:latest .
     ```
   - Push the image to Amazon ECR.
3. **Deploy & Output Public URL**:
   - AWS App Runner pulls the pushed ECR image and runs the application.
   - Grab and display the App Runner public URL from Terraform outputs (`terraform output`).
