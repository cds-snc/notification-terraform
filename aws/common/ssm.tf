# Prevent SSM documents from being shared publicly (Security Hub SSM.7)
resource "aws_ssm_service_setting" "block_public_document_sharing" {
  setting_id    = "arn:aws:ssm:${var.region}:${var.account_id}:servicesetting/ssm/documents/console/public-sharing-permission"
  setting_value = "Disable"
}
