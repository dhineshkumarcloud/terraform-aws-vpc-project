# Terraform AWS VPC Project

## Overview

This project provisions a production-style AWS VPC using Terraform modules.

## Resources Created

- VPC
- 2 Public Subnets
- 2 Private Subnets
- Internet Gateway
- Elastic IP
- NAT Gateway
- Public Route Table
- Private Route Table
- Route Table Associations
- Security Group

## Architecture

```
                    Internet
                        │
                        ▼
                Internet Gateway
                        │
              Public Route Table
                        │
         ┌──────────────┴──────────────┐
         │                             │
         ▼                             ▼
 Public Subnet 1                 Public Subnet 2
 10.0.1.0/24                     10.0.2.0/24
         │
         ▼
     NAT Gateway
         │
     Private Route Table
         │
     ┌───┴────────┐
     ▼            ▼
Private 1     Private 2
10.0.101.0    10.0.102.0
```

## Folder Structure

```
terraform-aws-vpc-project/
├── provider.tf
├── versions.tf
├── main.tf
├── modules/
│   ├── vpc/
│   └── security-group/
├── README.md
└── .gitignore
```

## Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Preview changes:

```bash
terraform plan
```

Create infrastructure:

```bash
terraform apply
```

Delete infrastructure:

```bash
terraform destroy
```

## Concepts Learned

- Terraform Modules
- Variables
- Outputs
- AWS Provider
- VPC
- Public and Private Subnets
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
- Route Table Associations
- Security Groups
- Resource Dependencies
- Default Tags