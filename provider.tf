
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "Project-03"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}
