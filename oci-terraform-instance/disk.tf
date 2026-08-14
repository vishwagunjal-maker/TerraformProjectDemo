resource "oci_core_boot_volume" "resize_boot_volume" {
  # Reference the boot volume attached to your instance
  id = oci_core_instance.my_instance.boot_volume_id

  # New size in GB (must be larger than current)
  size_in_gbs = 100   # Example: increase to 100 GB
}
