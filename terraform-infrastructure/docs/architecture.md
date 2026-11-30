# Infrastructure Architecture

## 1. Project Overview

This project uses Terraform and Terragrunt to organize reusable AWS infrastructure configuration across Development, Staging, and Production environments.

## 2. Architecture Modules

### Network Module

- AWS Virtual Private Cloud (VPC)
- Public and private subnets
- Internet Gateway
- Public and private route tables
- Network segmentation

### Compute Module

- Amazon EC2 application instance configuration
- Amazon Linux AMI lookup
- EC2 security group
- IAM instance role and instance profile
- Systems Manager access policy
- Encrypted root storage

### Database Module

- Amazon RDS MySQL configuration
- Private database subnet group
- Encrypted database storage
- Sensitive database password variable

### CDN Module

- Amazon CloudFront distribution
- Configurable origin domain
- HTTPS redirection
- Default cache behavior

## 3. Environment Management

Terragrunt manages three environment configurations:

| Environment | Directory |
|---|---|
| Development | `environments/dev/` |
| Staging | `environments/stage/` |
| Production | `environments/prod/` |

Each environment references the shared Terraform root configuration and provides environment-specific inputs.

## 4. Project Structure

```text
Multi-Environment-Cloud-Infrastructure-with-Terraform/
├── main.tf
├── outputs.tf
├── README.md
├── .gitignore
├── docs/
│   └── architecture.md
├── environments/
│   ├── dev/
│   │   └── terragrunt.hcl
│   ├── stage/
│   │   └── terragrunt.hcl
│   └── prod/
│       └── terragrunt.hcl
└── modules/
    ├── network/
    │   └── main.tf
    ├── compute/
    │   └── main.tf
    ├── database/
    │   └── main.tf
    └── cdn/
        └── main.tf
