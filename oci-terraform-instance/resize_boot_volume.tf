# Description:
# Demonstrates how to increase the boot volume size of an existing
# compute instance. This references the boot volume attached to "web-01".
#
# ✅ Always Free compliant:
# - Expanding from 50 GB to 100 GB is safe.
# - Total block volume quota = 200 GB (this project uses 100 GB).
# - Resizing is cost-free as long as quota is not exceeded.
----------------------------------------------------------

# Resize Boot Volume (Always Free compliant)
resource "oci_core_boot_volume" "resize_boot_volume" {
  id           = oci_core_instance.web-01.boot_volume_id
  size_in_gbs  = 100  # Within Always Free 200 GB limit
  display_name = "web-01-boot-volume-resized"
}
