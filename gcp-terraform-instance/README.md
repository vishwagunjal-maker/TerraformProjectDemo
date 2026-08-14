# GCP Terraform Instance Setup

This project provisions a Google Cloud Compute Engine VM using Terraform.  
It is modularized into separate `.tf` files for provider configuration, variables, base instance definition, hardware changes, and disk resizing.

---

## 📂 Project Structure

├── provider.tf         # Provider configuration (uses variables)
├── variables.tf        # Centralized variable definitions
├── terraform.tfvars    # Actual values for variables
├── main.tf             # Base instance definition
├── CPUs&RAMChanges.tf  # Hardware (CPU/RAM/shape) overrides
└── disk.tf             # Boot volume resize overrides


---

## ⚙️ Step‑by‑Step Setup

### 1. Provider Configuration (`provider.tf`)
```hcl
provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}



Variables (`variables.tf`)

variable "project_id"   { type = string }
variable "region"       { type = string; default = "us-central1" }
variable "zone"         { type = string; default = "us-central1-a" }
variable "instance_name"{ type = string }
variable "machine_type" { type = string; default = "e2-medium" }
variable "disk_size"    { type = number; default = 20 }

Values (`terraform.tfvars`)

project_id    = "your-gcp-project-id"
region        = "us-central1"
zone          = "us-central1-a"
instance_name = "my-terraform-instance"
machine_type  = "e2-medium"
disk_size     = 30

Base Instance (`main.tf`)

resource "google_compute_instance" "vm" {
  name         = var.instance_name
  machine_type = var.machine_type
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
