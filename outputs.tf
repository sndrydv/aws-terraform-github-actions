
output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "elastic_ip" {
  description = "EC2 Elastic IP"
  value       = module.compute.instance_public_ip
}

output "application_url" {
  description = "Application URL"
  value       = module.compute.application_url
}

output "s3_bucket_name" {
  description = "Application S3 bucket name"
  value       = aws_s3_bucket.app_bucket.bucket
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.ec2_role.name
}

output "security_group_id" {
  description = "Web Security Group ID"
  value       = module.networking.security_group_id
}
