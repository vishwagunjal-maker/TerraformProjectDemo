# OCI VDI Terraform Project

This project demonstrates how to create and manage a **Virtual Desktop Infrastructure (VDI)** environment in **Oracle Cloud Infrastructure (OCI)** using **Terraform**.  
It is designed to run entirely within **Always Free resources**, making it safe for learning and experimentation without incurring costs.

---

## 📂 Project Structure

oci-vdi-terraform/
│
├── terraform.tfvars          # Authentication and compartment values (tenancy OCID, compartment OCID, SSH key)
├── variables.tf              # Centralized variable definitions (VCN CIDR, OS image, shapes, LB bandwidth)
├── network.tf                # Networking setup: VCN, Internet Gateway, Route Table, Subnet, Security List
├── datasources.tf            # Data lookups: availability domains, latest OS images
├── compute.tf                # Compute instances (Always Free micro VMs) with SSH and cloud-init
├── loadbalancer.tf           # Flexible load balancer (Always Free, 10 Mbps) with backend set and listener
├── resize_instance.tf        # (Optional) Resize instance shape — Always Free compliant
└── resize_boot_volume.tf     # (Optional) Resize boot volume — within Always Free storage quota

---

## 🔑 terraform.tfvars
Stores sensitive values and environment‑specific configuration:
- Tenancy OCID
- Compartment OCID
- Path to SSH public key

---

## ⚙️ variables.tf
Defines reusable variables with defaults:
- VCN CIDR and DNS labels
- OS image (Oracle Linux 7.9)
- Instance shape (`VM.Standard.E2.1.Micro`, Always Free)
- Load balancer bandwidth (10 Mbps min/max)

---

## 🌐 network.tf
Builds the networking foundation:
- Virtual Cloud Network (VCN)
- Internet Gateway for public access
- Route Table with default route to IGW
- Regional Subnet (Always Free compliant)
- Security List allowing:
  - SSH (22)
  - HTTP (80)
  - Optional RDP (3389) / VNC (5900) for desktop access

---

## 📊 datasources.tf
Fetches dynamic OCI data:
- Availability Domains (ADs)
- Latest compatible OS images for chosen shape and OS version

---

## 🖥 compute.tf
Creates two Always Free compute instances:
- Shape: `VM.Standard.E2.1.Micro`
- Boot volumes: 50 GB each (within free quota)
- Public IP assignment
- SSH key injection
- Optional cloud‑init script (`web-script.sh`) for automation

---

## ⚖️ loadbalancer.tf
Deploys an Always Free flexible load balancer:
- Shape: flexible, 10 Mbps bandwidth
- Listener on port 80 (HTTP)
- Backend set with round‑robin policy
- Health checker on `/`
- Registers both compute instances as backends

---

## 🔄 resize_instance.tf
Resizes the compute instance shape.  
This file is **for learning purposes only** — Always Free instances cannot be resized in place, but the configuration demonstrates how to modify the shape attribute.

Example:
```hcl
resource "oci_core_instance" "resize_instance" {
  id    = oci_core_instance.web-01.id
  shape = "VM.Standard.E2.1.Micro"  # Always Free eligible shape
}
