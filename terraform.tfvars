
aws_region    = "ap-south-1"
environment   = "dev"
vpc_cidr      = "10.0.0.0/16"
instance_type = "t3.micro"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

# Replace with your own public IP.
# Example: 203.0.113.10/32
ssh_cidr = "45.251.236.153/32"

project_name = "project03"
