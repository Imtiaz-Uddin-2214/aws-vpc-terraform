# AWS VPC Infrastructure — Terraform IaC
## Public & Private EC2 with Bastion Host
This project demonstrates the deployment of a secure and scalable AWS infrastructure using Terraform following Infrastructure as Code (IaC) principles. The architecture is designed to simulate a real-world cloud environment with properly segmented networking, controlled access management, and automated resource provisioning.

The infrastructure includes a custom Virtual Private Cloud (VPC) containing both public and private subnets, an Internet Gateway, route tables, security groups, and multiple Ubuntu-based EC2 instances. Public-facing resources are deployed within the public subnet, while sensitive internal resources are isolated inside the private subnet without direct internet exposure.

To ensure secure administrative access, a bastion host is implemented within the public subnet, allowing SSH connectivity to the private EC2 instance through controlled security group rules. The project also automates SSH key pair generation and securely stores the private key locally during deployment.

This project highlights best practices for AWS networking, secure infrastructure design, and Terraform-based automation commonly used in modern DevOps and Cloud Engineering workflows.

## Architecture Overview
```text
Internet
    │
    ▼
Internet Gateway
    │
    ▼
┌──────────────────────────────────────────────────┐
│  VPC  10.0.0.0/16                                │
│                                                  │
│  ┌────────────────────┐  ┌──────────────────┐    │
│  │  Public Subnet     │  │  Private Subnet  │    │
│  │  10.0.1.0/24       │  │  10.0.2.0/24     │    │
│  │                    │  │                  │    │
│  │  [Public EC2]  ◄───┼──┼── SSH only from  │    │
│  │  [Bastion Host]  ──┼──►  [Private EC2]   │    │
│  │                    │  │                  │    │
│  └────────────────────┘  └──────────────────┘    │
│         │                       │                │
│    Public RT               Private RT            │
│  (0.0.0.0→IGW)           (local only)            │
└──────────────────────────────────────────────────┘

```

## Project Structure

```text
terraform-aws-vpc/
├── provider.tf            # Provider configuration (AWS, TLS, Local)
├── variables.tf           # Input variable declarations
├── terraform.tfvars       # Environment-specific variable values
├── keypair.tf             # SSH key generation and AWS key pair registration
├── vpc.tf                 # VPC, subnets, Internet Gateway, and route tables
├── security_groups.tf     # Security group configurations
├── ec2.tf                 # Bastion, public, and private EC2 instances
└── outputs.tf             # Infrastructure outputs and connection details
```
