# Generates a password. Changing name or rotation_id replaces it.
resource "random_password" "this" {
  length           = var.length
  special          = var.special
  override_special = var.special ? var.override_special : null
  min_upper        = 2
  min_lower        = 2
  min_numeric      = 2
  min_special      = var.special ? 2 : 0

  keepers = {
    name        = var.name
    rotation_id = var.rotation_id
  }
}
