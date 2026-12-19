
mock_provider "aws" {}

override_data {
  target = module.network.data.aws_availability_zones.available

  values = {
    names = ["us-east-1a", "us-east-1b"]
  }
}

override_data {
  target = module.web.data.aws_ssm_parameter.ami

  values = {
    value = "ami-0123456789abcdef0"
  }
}

run "validate_network" {
  command = plan

  assert {
    condition     = length(module.network.public_subnet_ids) == 2
    error_message = "The VPC must contain two public subnets."
  }

  assert {
    condition     = length(module.network.private_subnet_ids) == 2
    error_message = "The VPC must contain two private subnets."
  }
}

run "validate_web_infrastructure" {
  command = plan

  assert {
    condition     = length(module.web.instance_ids) == 2
    error_message = "The infrastructure must contain two EC2 instances."
  }
}
