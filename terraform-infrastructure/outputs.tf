output "vpc_id" {
  description = "Network VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_id" {
  description = "Public subnet ID"
  value       = module.network.public_subnet_id
}

output "private_subnet_id" {
  description = "Private subnet ID"
  value       = module.network.private_subnet_id
}

output "instance_id" {
  description = "Compute instance ID"
  value       = module.compute.instance_id
}

output "database_endpoint" {
  description = "Database endpoint"
  value       = module.database.database_endpoint
}

output "cloudfront_domain_name" {
  description = "CDN domain name"
  value       = module.cdn.cloudfront_domain_name
}
