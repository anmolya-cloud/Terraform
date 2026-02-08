# Terraform AWS S3 Setup

This project uses Terraform to provision AWS infrastructure.

## Resources Created
- 2 S3 buckets with unique names
- Public access blocked on all buckets

## Prerequisites
- Terraform
- AWS CLI
- AWS IAM user with permissions

## Usage
```bash
terraform init
terraform plan
terraform apply