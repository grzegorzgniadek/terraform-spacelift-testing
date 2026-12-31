# Demo stack for TerraUI. Uses only the built-in terraform_data resource,
# so it needs no provider downloads or cloud credentials.

terraform {
  required_version = ">= 1.4"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "replicas" {
  type    = number
  default = 2
}

variable "api_token" {
  type      = string
  default   = "change-me"
  sensitive = true
}

resource "terraform_data" "app" {
  input = {
    name     = "hello-${var.environment}"
    replicas = var.replicas
  }
}

resource "terraform_data" "replica" {
  count            = var.replicas
  input            = "replica-123${count.index}"
  triggers_replace = [var.environment]
}

resource "terraform_data" "secret" {
  input = var.api_token
}

output "app_name" {
  value = terraform_data.app.output.name
}

output "replica_ids" {
  value = terraform_data.replica[*].id
}

output "api_token" {
  value     = var.api_token
  sensitive = true
}
