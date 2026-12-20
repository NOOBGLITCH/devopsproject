# devopsproject

End-to-end DevOps pipeline for provisioning AWS infrastructure with Terraform, containerizing a full-stack Node.js + React application with Docker, pushing the image to Amazon ECR, and deploying it to AWS App Runner via GitHub Actions.

## Architecture & Flow
1. **Infrastructure as Code (`terraform/`)** — Provisions an IAM user (with ECR read/write permissions), an Amazon ECR repository, and an AWS App Runner service.
2. **Containerization (`dockerfile/Dockerfile`)** — Multi-stage `node:alpine` build that compiles the Vite/React frontend (`app/Frontend`) and bundles it into the Express backend (`app/Backend`).
3. **CI/CD (`.github/workflows/deploy.yml`)** — Automatically runs Terraform, builds and pushes the Docker image to ECR, and outputs the live App Runner public URL.

## Repository Structure
```text
devopsproject/
├── .dockerignore
├── README.md
├── .github/
│   └── workflows/
│       └── deploy.yml          # CI/CD pipeline (Terraform + ECR + App Runner)
├── terraform/
│   ├── provider.tf             # AWS provider configuration
│   ├── variables.tf            # Input variables
│   ├── iam.tf                  # IAM user with ECR read/write permissions
│   ├── ecr.tf                  # Amazon ECR repository
│   ├── apprunner.tf            # AWS App Runner service
│   └── outputs.tf              # Outputs (ECR URL, App Runner public URL)
├── dockerfile/
│   └── Dockerfile              # Multi-stage node:alpine Dockerfile
└── app/
    ├── Frontend/               # Vite + React frontend
    └── Backend/                # Node.js Express backend
```

## Prerequisites
- **GitHub Secrets** configured in the repository:
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY`
  - `AWS_REGION`
- **Terraform** & **Docker** (for local runs)

## Local Docker Build
```bash
docker build -f dockerfile/Dockerfile -t devopsproject:latest .
```

## CI/CD Pipeline
Triggered on `push` to `main`/`master` or manually via `workflow_dispatch`:
1. `terraform init` & `terraform apply -auto-approve` in `terraform/`
2. Extract `ecr_repository_url` and `apprunner_service_url` from `terraform output`
3. Authenticate to Amazon ECR, build `dockerfile/Dockerfile`, and push `:latest`
4. Output the AWS App Runner public URL
