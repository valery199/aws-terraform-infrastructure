
# AWS Terraform Infrastructure

![Terraform](https://img.shields.io/badge/Terraform-7B42BC?logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-232F3E?logo=amazonaws&logoColor=white)
![GitHub Actions](https://img.shields.io/badge/GitHub_Actions-2088FF?logo=githubactions&logoColor=white)
![Terraform CI](https://github.com/valery199/aws-terraform-infrastructure/actions/workflows/terraform.yml/badge.svg)

## Project Overview

This project demonstrates how to design and provision
a modular, multi-AZ AWS infrastructure using Terraform.

The architecture implements network segmentation,
load balancing, infrastructure security, automated
testing, and continuous integration.

## Architecture

```mermaid
flowchart TD
    U[Internet Users] --> IGW[Internet Gateway]

    subgraph VPC["AWS VPC - 10.0.0.0/16"]
        IGW --> ALB[Application Load Balancer]

        subgraph AZ1["Availability Zone 1"]
            PUB1[Public Subnet - 10.0.0.0/24]
            PRIV1[Private Subnet - 10.0.10.0/24]
            PRIV1 --- EC1[EC2 Web Server 1]
        end

        subgraph AZ2["Availability Zone 2"]
            PUB2[Public Subnet - 10.0.1.0/24]
            PRIV2[Private Subnet - 10.0.11.0/24]
            PRIV2 --- EC2[EC2 Web Server 2]
        end

        ALB --- PUB1
        ALB --- PUB2
        ALB -->|HTTP 8080| EC1
        ALB -->|HTTP 8080| EC2
    end
```

## AWS Services

- Amazon VPC
- Amazon EC2
- Application Load Balancer
- Amazon EBS
- AWS Systems Manager Parameter Store
- Internet Gateway
- Security Groups
- Route Tables

## Key Features

- Modular and reusable Terraform configuration
- Multi-Availability Zone architecture
- Two public and two isolated private subnets
- EC2 instances without public IP addresses
- Application Load Balancer with health checks
- Encrypted EBS volumes
- IMDSv2 enforcement
- Restricted security group communication
- Automated infrastructure testing
- GitHub Actions continuous integration

## Repository Structure

```text
aws-terraform-infrastructure/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── modules/
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── web/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── tests/
│   └── network.tftest.hcl
├── main.tf
├── variables.tf
├── outputs.tf
├── providers.tf
├── terraform.tfvars.example
├── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Prerequisites

- Terraform 1.7 or newer
- Git
- AWS account and credentials (deployment only)

## Getting Started

Clone the repository:

```bash
git clone https://github.com/valery199/aws-terraform-infrastructure.git
cd aws-terraform-infrastructure
```

Initialize Terraform:

```bash
terraform init
```

Format and validate:

```bash
terraform fmt -recursive
terraform validate
```

## Automated Testing

```bash
terraform test
```

Local test results:

| Test | Status |
|------|--------|
| Network configuration | Passed |
| Web infrastructure | Passed |

Tests use a mocked AWS provider and do not
provision real AWS resources.

## CI Pipeline

GitHub Actions automatically performs:

1. Terraform installation
2. Formatting verification
3. Provider and module initialization
4. Configuration validation
5. Automated infrastructure testing

The pipeline runs on pushes and pull requests
targeting the main branch.

## Optional AWS Deployment

Configure AWS credentials before deployment.

```bash
terraform plan
terraform apply
```

Review the execution plan before approving.

To remove deployed resources:

```bash
terraform destroy
```

## Cost and Security Considerations

This project is a demonstration environment.

- EC2, EBS and ALB resources may incur charges.
- Private subnets have no direct internet access.
- No NAT Gateway is provisioned.
- HTTP is used for demonstration purposes.
- Production deployments should include HTTPS,
  monitoring, remote state and additional controls.

Local validation and mock tests have passed.
Live AWS deployment has not been performed.

## Author

**Valery Nyandja Chuimi**

Cloud Engineer | DevOps Engineer | AWS | Azure |
Terraform | Linux | Infrastructure Automation

- GitHub: https://github.com/valery199
- LinkedIn: https://www.linkedin.com/in/valery-nyandja-831a07173/
