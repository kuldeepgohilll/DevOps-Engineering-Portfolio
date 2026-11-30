terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be dev, stage, or prod."
  }
}

variable "project_name" {
  description = "Infrastructure project name"
  type        = string
  default     = "terraform-cloud-starter"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  default     = "appadmin"
}

variable "db_password" {
  description = "Database master password supplied securely"
  type        = string
  sensitive   = true
}

variable "origin_domain_name" {
  description = "Domain name of the application origin for CloudFront"
  type        = string
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source       = "./modules/network"
  environment  = var.environment
  project_name = var.project_name
}

module "compute" {
  source       = "./modules/compute"
  environment  = var.environment
  project_name = var.project_name
  subnet_id    = module.network.public_subnet_id
  vpc_id       = module.network.vpc_id
}

module "database" {
  source       = "./modules/database"
  environment  = var.environment
  project_name = var.project_name

  private_subnet_ids = [
    module.network.private_subnet_id,
    module.network.private_subnet_2_id
  ]

  db_username = var.db_username
  db_password = var.db_password
}

module "cdn" {
  source             = "./modules/cdn"
  environment        = var.environment
  project_name       = var.project_name
  origin_domain_name = var.origin_domain_name
}
