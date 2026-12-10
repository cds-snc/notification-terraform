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

# EKS node AMIs are built and patched by AWS/our AMI pipeline; findings cannot be remediated in place.
resource "aws_inspector2_filter" "suppress_eks_node_findings" {
  name        = "suppress-eks-node-ami-findings"
  description = "Suppress package vulnerability findings on EKS worker nodes; remediation is only possible via a new upstream AMI."
  action      = "SUPPRESS"

  filter_criteria {
    resource_type {
      comparison = "EQUALS"
      value      = "AWS_EC2_INSTANCE"
    }
    finding_type {
      comparison = "EQUALS"
      value      = "PACKAGE_VULNERABILITY"
    }
    resource_tags {
      comparison = "EQUALS"
      key        = "aws:eks:cluster-name"
      value      = var.eks_cluster_name
    }
  }

  depends_on = [aws_inspector2_enabler.ca_central_1]
}
