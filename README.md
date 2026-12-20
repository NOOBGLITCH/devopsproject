# devopsproject

## Overview
This repository outlines a DevOps workflow for provisioning AWS IAM permissions with Terraform, containerizing an application with Docker, pushing the image to Amazon ECR, and deploying it with AWS App Runner.

## Directory Structure
- `terraform/` — Terraform configuration to create an IAM user (using the root account) with Amazon ECR read/write permissions.
- `dockerfile/` — Contains the Dockerfile used to build the application container image.
- `app/` — Contains the application project files to be containerized and pushed to Amazon ECR.

## Workflow
1. **IAM Provisioning (`terraform/`)**: Run Terraform using the root account to create an IAM user with ECR read and write permissions.
2. **Containerization (`dockerfile/` & `app/`)**: Build the Docker image from the `app/` project files using the `dockerfile/` configuration, then push the image to Amazon ECR.
3. **Deployment (AWS App Runner)**: Configure AWS App Runner to select the pushed image from Amazon ECR and run the application.
