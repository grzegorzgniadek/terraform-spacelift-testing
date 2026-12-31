# Component: per-user credentials for one app environment.
# Composes the random-password and null-hook modules. Needs the random and
# null providers (downloaded by terraform init) but no cloud credentials.
# Add this folder as a stack in TerraUI.

terraform {
  required_version = ">= 1.4"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2"
    }
  }
}

variable "environment" {
  description = "Environment name, e.g. dev, staging, prod."
  type        = string
  default     = "dev"
}

variable "users" {
  description = "Database users to create a password for."
  type        = set(string)
  default     = ["app", "readonly", "migrator"]
}

variable "password_length" {
  type    = number
  default = 24
}

variable "rotation_id" {
  description = "Bump to rotate every password in this component."
  type        = string
  default     = "1"
}

locals {
  prefix = "app-${var.environment}"
}

module "password" {
  source   = "../../modules/random-password"
  for_each = var.users

  name        = "${local.prefix}-${each.key}-test12345"
  length      = var.password_length
  special     = each.key != "readonly"
  rotation_id = var.rotation_id
}

# Re-runs whenever any password is rotated or a user is added/removed.
# Only resource ids go into triggers, never the secrets themselves.
module "notify_rotation" {
  source = "../../modules/null-hook"

  name = "${local.prefix}-rotation"
  triggers = {
    for user, pw in module.password : user => pw.id
  }
}

output "usernames" {
  value = sort([for pw in module.password : pw.name])
}

output "passwords" {
  value     = { for user, pw in module.password : user => pw.password }
  sensitive = true
}

output "bcrypt_hashes" {
  value     = { for user, pw in module.password : user => pw.bcrypt_hash }
  sensitive = true
}

output "rotation_hook_id" {
  value = module.notify_rotation.id
}
