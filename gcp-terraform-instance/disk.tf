resource "google_compute_disk" "boot_disk" {
  name  = "${var.instance_name}-disk"
  type  = "pd-standard"
  zone  = var.zone
  size  = var.disk_size
}
