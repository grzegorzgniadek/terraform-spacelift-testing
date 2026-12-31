variable "name" {
  description = "Name of the hook, shown in the command output."
  type        = string
}

variable "triggers" {
  description = "Map of values; any change re-runs the hook."
  type        = map(string)
  default     = {}
}

variable "command" {
  description = "Local command to run on create. HOOK_NAME is set in its environment."
  type        = string
  default     = "echo \"hook $HOOK_NAME ran at $(date -u +%Y-%m-%dT%H:%M:%SZ)\""
}

variable "destroy_command" {
  description = "Local command to run on destroy."
  type        = string
  default     = "echo \"hook $HOOK_NAME destroyed\""
}
