
data "aws_availability_zones" "available" {
  state = "available"
}

data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

data "aws_caller_identity" "current" {}

module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = data.aws_availability_zones.available.names
  ssh_cidr            = var.ssh_cidr
}

module "compute" {
  source = "./modules/compute"

  project_name         = var.project_name
  environment          = var.environment
  instance_type        = var.instance_type
  subnet_id            = module.networking.public_subnet_ids[0]
  security_group_id    = module.networking.security_group_id
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name
  ami_id               = data.aws_ssm_parameter.amazon_linux_2023.value
}
