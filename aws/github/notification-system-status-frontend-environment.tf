resource "github_repository_environment" "notification_system_status_frontend_production" {
  count = var.env == "production" ? 1 : 0

  repository          = data.github_repository.notification_system_status_frontend.name
  environment         = "production"
  can_admins_bypass   = false
  prevent_self_review = true

  reviewers {
    teams = [3618725] # Platform/SRE Team
  }

  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "notification_system_status_frontend_production_main" {
  count = var.env == "production" ? 1 : 0

  repository     = data.github_repository.notification_system_status_frontend.name
  environment    = github_repository_environment.notification_system_status_frontend_production[0].environment
  branch_pattern = "main"
}

resource "github_repository_environment_deployment_policy" "notification_system_status_frontend_production_tags" {
  count = var.env == "production" ? 1 : 0

  repository  = data.github_repository.notification_system_status_frontend.name
  environment = github_repository_environment.notification_system_status_frontend_production[0].environment
  tag_pattern = "v*"
}
