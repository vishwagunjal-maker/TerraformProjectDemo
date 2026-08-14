# Override VM size if needed
variable "override_vm_size" {
  default = null
}

locals {
  effective_vm_size = var.override_vm_size != null ? var.override_vm_size : var.vm_size
}

# Use local.effective_vm_size in main.tf instead of var.vm_size
