variable "name" {
  description = "Logical name of the credential (used in outputs and keepers)."
  type        = string
}

variable "length" {
  description = "Password length."
  type        = number
  default     = 24

  validation {
    condition     = var.length >= 12 && var.length <= 128
    error_message = "length must be between 12 and 128."
  }
}

variable "special" {
  description = "Include special characters."
  type        = bool
  default     = true
}

variable "override_special" {
  description = "Set of special characters allowed when special = true."
  type        = string
  default     = "!#$%&*()-_=+[]{}<>:?"
}

variable "rotation_id" {
  description = "Change this value to force a new password (rotation)."
  type        = string
  default     = "1"
}
