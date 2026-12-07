# Security Hub: Block public access settings should be enabled for Amazon EBS snapshots
resource "aws_ebs_snapshot_block_public_access" "this" {
  state = "block-all-sharing"
}
