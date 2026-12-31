# Runs a local command whenever any trigger value changes.
resource "null_resource" "this" {
  triggers = merge(var.triggers, {
    name            = var.name
    destroy_command = var.destroy_command
  })

  provisioner "local-exec" {
    command = var.command
    environment = {
      HOOK_NAME = var.name
    }
  }

  # Destroy-time provisioners may only read self, so the command is
  # stored in triggers above.
  provisioner "local-exec" {
    when    = destroy
    command = self.triggers.destroy_command
    environment = {
      HOOK_NAME = self.triggers.name
    }
  }
}
