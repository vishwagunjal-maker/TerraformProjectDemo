resource "oci_core_instance" "resize_instance" {
  # Reference the same instance you already created
  id    = oci_core_instance.my_instance.id

  # New shape (CPU/RAM)
  shape = "VM.Standard.E4.2"   # Example: 2 OCPUs, 32 GB RAM
}
