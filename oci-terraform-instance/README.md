# OCI Terraform Project

This project demonstrates how to create and manage an **Oracle Cloud Infrastructure (OCI)** instance using **Terraform**.  
It is organized into separate files for clarity: provider setup, instance creation, hardware upgrades, and disk resizing.

---

## 📂 Project Structure

oci-terraform-instance/
│
├── provider.tf         # Provider configuration (uses variables)
├── variables.tf        # Centralized variable definitions
├── terraform.tfvars    # Actual values for variables
├── main.tf             # Base instance definition
├── CPUs&RAMChanges.tf  # Hardware (CPU/RAM/shape) updates
└── disk.tf             # Boot volume resize



---

## 🔑 provider.tf
Defines the OCI provider and authentication details (tenancy, user, fingerprint, private key, region).

---

## 🖥 main.tf
Creates the initial compute instance with:
- Availability domain
- Compartment ID
- Shape (default VM size)
- Subnet ID
- Image ID (OS image)
- SSH key for login

---

## ⚙️ CPUs&RAMChanges.tf
Updates the **shape** of the existing instance to increase CPU/RAM.  
Example: change from `VM.Standard.E2.1` (1 OCPU, 8 GB RAM) to `VM.Standard.E4.2` (2 OCPUs, 32 GB RAM).

---

## 💾 disk.tf
Resizes the **boot volume** to increase disk size.  
Example: expand from 50 GB to 100 GB.

---

## 🚀 Usage (Windows PowerShell)

1. Initialize Terraform:
   ```powershell
terraform init
terraform validate
terraform plan
terraform apply
terraform plan -target=oci_core_instance.resize_instance
terraform apply -target=oci_core_instance.resize_instance
terraform plan -target=oci_core_boot_volume.resize_boot_volume
terraform apply -target=oci_core_boot_volume.resize_boot_volume
df -h

Here are some frequently used shapes you can set in hardware.tf:

Shape	OCPUs	Memory (GB)	Notes
VM.Standard.E2.1	1	8	Entry-level, low cost
VM.Standard.E2.2	2	16	Balanced small workloads
VM.Standard.E4.2	2	32	Good for medium workloads
VM.Standard.E4.4	4	64	Larger apps, databases
VM.Standard.E4.8	8	128	Heavy workloads, analytics
VM.Standard.E3.Flex	1–64	1–1024	Flexible OCPU & memory scaling