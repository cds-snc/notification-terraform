# Security Hub: Amazon Inspector ECR, Lambda and EC2 scanning should be enabled.
# Inspector is enabled once per account and region, so all resource types are managed together here.
resource "aws_inspector2_enabler" "ca_central_1" {
  account_ids    = [var.account_id]
  resource_types = ["ECR", "LAMBDA", "EC2"]

  timeouts {
    create = "20m"
    update = "20m"
    delete = "20m"
  }
}

resource "aws_inspector2_enabler" "us_east_1" {
  provider       = aws.core_services_us_east_1
  account_ids    = [var.account_id]
  resource_types = ["ECR", "LAMBDA", "EC2"]

  timeouts {
    create = "20m"
    update = "20m"
    delete = "20m"
  }
}

resource "aws_inspector2_enabler" "us_west_2" {
  provider       = aws.core_services_us_west_2
  account_ids    = [var.account_id]
  resource_types = ["ECR", "LAMBDA", "EC2"]

  timeouts {
    create = "20m"
    update = "20m"
    delete = "20m"
  }
}
