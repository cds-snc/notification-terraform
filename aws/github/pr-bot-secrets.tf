resource "github_actions_secret" "pr_bot_notify_dev_slack_webhook" {
  count            = var.env == "staging" ? 1 : 0
  repository       = data.github_repository.notification_pr_bot.name
  secret_name      = "NOTIFY_DEV_SLACK_WEBHOOK"
  plaintext_value  = var.notify_dev_slack_webhook
  destroy_on_drift = false
}
