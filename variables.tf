# AWS Provider Settings
variable "aws_region" {
  description = "AWS region where resources will be deployed"
  type        = string
}

variable "aws_profile" {
  description = "Named AWS CLI profile to use for authentication"
  type        = string
}

# Project / Environment Meta
variable "project_name" {
  description = "Short name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment "
  type        = string
}

# Networking
variable "vpc_cidr" {
  description = "CIDR block for the custom VPC"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid CIDR block (e.g. 10.0.0.0/16)."
  }
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone to place subnets in specific region"
  type        = string
}

# SSH Key Pair
variable "key_name" {
  description = "Name of the AWS Key Pair that will be created"
  type        = string
}

variable "private_key_path" {
  description = "Local filesystem path where the generated private key (.pem) will be saved"
  type        = string
}

# EC2 Instances
variable "ami_id" {
  description = " AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for all instances"
  type        = string
  default     = "t2.micro"
}

variable "public_instance_name" {
  description = "Name tag for the public EC2 instance"
  type        = string
}

variable "private_instance_name" {
  description = "Name tag for the private EC2 instance"
  type        = string
}

variable "bastion_instance_name" {
  description = "Name tag for the bastion host EC2 instance"
  type        = string
}
