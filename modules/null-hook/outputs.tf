output "id" {
  description = "Id of the null_resource; changes each time the hook re-runs."
  value       = null_resource.this.id
}

output "triggers" {
  description = "Trigger values the hook last ran with."
  value       = null_resource.this.triggers
}
