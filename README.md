# devopsproject

An end-to-end DevOps CI/CD project demonstrating automated AWS infrastructure provisioning, containerization, and cloud deployment using **Terraform**, **Docker**, **Amazon ECR**, **AWS App Runner**, and **GitHub Actions**.

## Tech Stack
- **CI/CD:** GitHub Actions
- **Infrastructure as Code:** Terraform (AWS Provider)
- **Cloud & Compute:** AWS IAM, Amazon ECR, AWS App Runner
- **Containerization:** Docker (Multi-stage `node:alpine`)
- **Application:** React (Vite) Frontend + Node.js (Express) Backend

## Architecture & CI/CD Flow

<img src="./assets/architecture.gif" width="100%" alt="CI/CD Cloud Workflow" />

1. **Remote State & Provisioning (`terraform/`):**
   - Stores the Terraform state file in an existing S3 bucket (`backend.tf`) so infrastructure is tracked and not recreated on every CI/CD run.
   - Creates an IAM user with Amazon ECR read/write permissions.
   - Provisions an Amazon ECR repository for container images.
2. **Build & Push Container (`dockerfile/Dockerfile`):**
   - Uses a multi-stage `node:alpine` build to compile the React frontend (`app/Frontend`) and bundle it into the Express backend (`app/Backend`).
   - Authenticates to Amazon ECR and pushes the `:latest` image.
3. **Deploy & Expose (`AWS App Runner`):**
   - Provisions and updates the AWS App Runner service using the ECR image.
   - Outputs the live public App Runner URL.

## Repository Structure
```text
devopsproject/
├── .dockerignore
├── README.md
├── .github/
│   └── workflows/
│       └── deploy.yml          # Automated CI/CD pipeline
├── terraform/
│   ├── backend.tf              # Remote state backend (prevents recreating infra)
│   ├── provider.tf             # AWS provider configuration
│   ├── variables.tf            # Input variables
│   ├── iam.tf                  # IAM user with ECR read/write permissions
│   ├── ecr.tf                  # Amazon ECR repository
│   ├── apprunner.tf            # AWS App Runner service
│   └── outputs.tf              # ECR URL & App Runner public URL outputs
├── dockerfile/
│   └── Dockerfile              # Multi-stage node:alpine Dockerfile
└── app/
    ├── Frontend/               # Vite + React frontend
    └── Backend/                # Node.js + Express backend
```

## Setup & Usage

### Prerequisites
Configure the following **GitHub Actions Secrets** in your repository:
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION`

### Local Docker Build
```bash
docker build -f dockerfile/Dockerfile -t devopsproject:latest .
```

### Automated Deployment
Push to `main` or `master` (or trigger manually via **Actions → Run workflow**) to execute the full pipeline.
