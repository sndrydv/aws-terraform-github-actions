terraform {
  required_version = ">= 1.11.0"

  backend "s3" {
    bucket       = "surendra-project03-tfstate-2026"
    key          = "project-03/dev/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}