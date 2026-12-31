output "name" {
  description = "Logical name of the credential."
  value       = var.name
}

output "password" {
  description = "Generated password."
  value       = random_password.this.result
  sensitive   = true
}

output "bcrypt_hash" {
  description = "Bcrypt hash of the password, safe to hand to apps that verify it."
  value       = random_password.this.bcrypt_hash
  sensitive   = true
}

output "id" {
  description = "Resource id; changes on every rotation."
  value       = random_password.this.id
}
