# Multi-Environment Cloud Infrastructure with Terraform and Terragrunt

A modular Infrastructure as Code (IaC) project for organizing AWS infrastructure across Development, Staging, and Production environments.

## Project Overview

This project uses Terraform modules and Terragrunt environment configurations to organize reusable cloud infrastructure.

### Infrastructure Modules

| Module | Description |
|---|---|
| Network | VPC, public and private subnets, Internet Gateway, and route tables |
| Compute | EC2 application instance, security group, and IAM instance profile |
| Database | Amazon RDS MySQL database configuration |
| CDN | Amazon CloudFront distribution |

## Technologies

- Terraform
- Terragrunt
- Amazon Web Services (AWS)
- Git and GitHub
- Linux

## Project Structure

```text
Multi-Environment-Cloud-Infrastructure-with-Terraform/
├── main.tf
├── outputs.tf
├── .gitignore
├── .terraform.lock.hcl
├── README.md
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

```
## Validation Evidence

The Terraform configuration was initialized successfully, and Terraform validation confirmed that the configuration is valid.

![Terraform validation screenshot](./proofs/terraform-validation.png)

The screenshot provides terminal evidence of successful initialization and validation. AWS infrastructure has not been deployed.
