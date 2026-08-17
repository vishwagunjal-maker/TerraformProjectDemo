# Description:
# Demonstrates how to change the shape (CPU/RAM configuration) of an
# existing compute instance. This references the instance "web-01".
#
# ⚠️ Note:
# - Only the shape "VM.Standard.E2.1.Micro" is Always Free eligible.
# - Larger shapes (E2.2, E4.2, etc.) exceed Free Tier limits and incur cost.
# - Free Tier instances cannot be resized in place; they must be recreated.
# - This file is mainly for learning/demo purposes.


# Resize Instance Shape (Always Free compliant)
resource "oci_core_instance" "resize_instance" {
  id    = oci_core_instance.web-01.id
  shape = "VM.Standard.E2.1.Micro"  # Always Free eligible shape
}
