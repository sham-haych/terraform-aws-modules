# Terraform AWS Modules

This repository contains reusable, production-ready Terraform modules for core AWS services.

## Modules Included

- VPC
- EC2
- S3
- Lambda
- ECR

## Structure

modules/
├── vpc
├── ec2
├── s3
├── lambda
└── ecr


## Usage

Each module can be used independently or together from the root `main.tf`.

## Testing

Before applying any changes:

terraform fmt -recursive
terraform validate
terraform plan


## Requirements

- Terraform >= 1.0
- AWS Provider >= 5.0
- Configured AWS credentials