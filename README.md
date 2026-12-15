# aws-terraform-github-actions

# Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

## Project Overview

This project provisions AWS infrastructure using Terraform and automates the Terraform lifecycle through GitHub Actions.

The deployment uses Infrastructure as Code (IaC), reusable Terraform modules, remote state storage, state locking, and GitHub OIDC authentication.

## Architecture

GitHub Repository → GitHub Actions → Terraform Format → Init → Validate → Plan → Plan Artifact → Manual Approval → Apply → AWS Infrastructure → Validation

## AWS Resources

- VPC
- Two Public Subnets
- Internet Gateway
- Route Table and Associations
- Security Group
- EC2 Instance
- Elastic IP
- S3 Application Bucket
- IAM Role
- IAM Instance Profile

Infrastructure architecture:
![alt text](image-1.png)

CI/CD workflow:
![alt text](image-2.png)
 
Prerequisites:

Before starting, prepare the following.
•	An AWS account with permission to create VPC, EC2, S3, IAM, and related resources.
•	A GitHub account and repository.
•	Terraform CLI version 1.11 or later.
•	AWS CLI installed on your local computer.
•	Git installed.
•	A public IPv4 address for restricting SSH access.


## Terraform Modules

### Networking Module

Creates the VPC, public subnets, Internet Gateway, route table, route associations, and Security Group.

### Compute Module

Creates the EC2 instance, Elastic IP, and Elastic IP association.

## Security

- AWS authentication through GitHub OIDC
- No hardcoded AWS credentials
- Restricted SSH access
- IAM role and instance profile for EC2
- S3 encryption and versioning
- S3 Block Public Access
- Remote Terraform state
- Native S3 state locking

## Remote State

Terraform state is stored in an S3 bucket with versioning and encryption enabled.

Native S3 state locking is configured using `use_lockfile = true`.

Terraform state files are excluded from Git using `.gitignore`.

## GitHub Actions Workflow

The workflow automates:

1. Checkout
2. Terraform Format
3. Terraform Init
4. Terraform Validate
5. Terraform Plan
6. Upload Plan Artifact
7. Manual Approval
8. Terraform Apply
9. Terraform Outputs
10. Infrastructure Validation

## Web Server

The EC2 instance installs and starts Nginx using Terraform User Data.

The application is accessible through the EC2 Elastic IP.

## Deployment

A push to the main branch triggers the Terraform workflow.

The Terraform Apply job requires approval through the GitHub Environment named `terraform-apply`.

## Outputs

Terraform provides:

- VPC ID
- EC2 Instance ID
- Elastic IP
- Application URL
- S3 Bucket Name
- IAM Role Name
- Security Group ID

## Validation

The workflow validates the EC2 instance, Elastic IP, S3 bucket, IAM role, Security Group, and Nginx application.

## Technologies

- AWS
- Terraform
- GitHub Actions
- GitHub OIDC
- Amazon EC2
- Amazon VPC
- Amazon S3
- IAM
- Nginx
