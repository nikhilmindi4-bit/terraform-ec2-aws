terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_ami" "linux" {
  count       = var.ami == null ? 1 : 0
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-*-x86_64"]
  }
}

resource "aws_security_group" "demo" {
  name_prefix = "ec2-demo-"
  vpc_id      = data.aws_vpc.default.id

  dynamic "ingress" {
    for_each = var.ssh_cidr == null ? [] : [var.ssh_cidr]
    content {
      protocol    = "tcp"
      from_port   = 22
      to_port     = 22
      cidr_blocks = [ingress.value]
    }
  }
}

resource "aws_instance" "demo" {
  ami                         = var.ami == null ? data.aws_ami.linux[0].id : var.ami
  instance_type               = var.instance_type
  key_name                    = var.key_name
  vpc_security_group_ids      = [aws_security_group.demo.id]
  associate_public_ip_address = var.ssh_cidr != null

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  lifecycle {
    precondition {
      condition     = var.ssh_cidr == null || try(trimspace(var.key_name) != "", false)
      error_message = "SSH requires an existing regional key pair name."
    }
  }

  tags = {
    Name      = "ec2-demo"
    ManagedBy = "Terraform"
  }
}
