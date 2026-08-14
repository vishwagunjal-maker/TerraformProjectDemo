resource "google_compute_instance" "updated" {
  name         = var.instance_name
  machine_type = "e2-standard-4" # Example: 4 vCPUs, 16 GB RAM
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
      size  = var.disk_size
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }
}
