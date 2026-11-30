terraform {
  source = "${get_terragrunt_dir()}/../.."
}

inputs = {
  environment  = "prod"
  project_name = "terraform-cloud-starter"
  aws_region   = "ap-south-1"
}