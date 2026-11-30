variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "project_name" {
  description = "Infrastructure project name"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for the application instance"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the application security group"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_security_group" "app" {
  name        = "${var.project_name}-${var.environment}-app-sg"
  description = "Security group for application EC2 instance"
  vpc_id      = var.vpc_id

  # No inbound rules by default.
  # Add only the application access rules required later.

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-app-sg"
  })
}

resource "aws_iam_role" "app" {
  name = "${var.project_name}-${var.environment}-app-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.app.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "app" {
  name = "${var.project_name}-${var.environment}-app-profile"
  role = aws_iam_role.app.name

  tags = local.common_tags
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.app.id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.app.name

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  root_block_device {
    encrypted             = true
    delete_on_termination = true
    volume_type           = "gp3"
    volume_size           = 8
  }

  tags = merge(local.common_tags, {
    Name = "${var.project_name}-${var.environment}-app"
  })

  depends_on = [
    aws_iam_role_policy_attachment.ssm
  ]
}

output "instance_id" {
  description = "EC2 application instance ID"
  value       = aws_instance.app.id
}

output "security_group_id" {
  description = "Application EC2 security group ID"
  value       = aws_security_group.app.id
}

output "instance_private_ip" {
  description = "Private IP address of the application instance"
  value       = aws_instance.app.private_ip
}

output "instance_public_ip" {
  description = "Public IP address of the application instance"
  value       = aws_instance.app.public_ip
}
