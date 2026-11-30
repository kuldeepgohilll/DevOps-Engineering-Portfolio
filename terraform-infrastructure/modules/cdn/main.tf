
variable "environment" {
  description = "Environment name"
  type        = string
}

variable "project_name" {
  description = "Infrastructure project name"
  type        = string
  default     = "terraform-cloud-starter"
}

variable "origin_domain_name" {
  description = "Domain name of the origin server"
  type        = string
  default     = "example.com"
}

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}


resource "aws_cloudfront_distribution" "main" {
  enabled             = true
  comment             = "${var.project_name}-${var.environment}-cdn"
  default_root_object = "index.html"

  origin {
    domain_name = var.origin_domain_name
    origin_id   = "application-origin"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"

      origin_ssl_protocols = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = "application-origin"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-cdn"
    Environment = var.environment
  }
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain"
  value       = aws_cloudfront_distribution.main.domain_name
}
