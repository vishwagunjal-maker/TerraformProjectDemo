# Override disk size if needed
variable "override_os_disk_size_gb" {
  default = null
}

locals {
  effective_disk_size = var.override_os_disk_size_gb != null ? var.override_os_disk_size_gb : var.os_disk_size_gb
}

# Use local.effective_disk_size in main.tf instead of var.os_disk_size_gb
