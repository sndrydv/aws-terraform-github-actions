# aws-terraform-github-actions
aws-terraform-github-actions

Project-03: AWS Infrastructure Automation Using Terraform & GitHub Actions

This project will help build a complete AWS infrastructure automation pipeline using Terraform and GitHub Actions.
Provision the infrastructure automatically, configure an EC2 web server, secure the AWS resources, store Terraform state remotely, and implement a manual approval process before applying changes.
Overall Workflow
GitHub → GitHub Actions → Format → Init → Validate → Plan → Plan Artifact → Approval → Apply → AWS Infrastructure → Outputs → Validation

Infrastructure architecture:
![alt text](image-1.png)
CI/CD workflow:
![alt text](image.png)
 
Prerequisites:
Before starting, prepare the following.
•	An AWS account with permission to create VPC, EC2, S3, IAM, and related resources.
•	A GitHub account and repository.
•	Terraform CLI version 1.11 or later.
•	AWS CLI installed on your local computer.
•	Git installed.
•	A public IPv4 address for restricting SSH access.
