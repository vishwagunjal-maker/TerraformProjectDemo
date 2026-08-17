#Descriptions
• Defines two Always Free compute instances (VM.Standard.E2.1.Micro).
• Attaches them to the subnet with public IPs.
• Injects SSH keys and optional cloud‑init script (web-script.sh).
• Boot volumes sized at 50 GB each (within Always Free quota).

data "template_file" "user_data" {
  template = file("web-script.sh")
}

resource "oci_core_instance" "web-01" {
  availability_domain = data.oci_identity_availability_domains.ADs.availability_domains[var.AD -1]["name"]
  compartment_id      = var.compartment_ocid
  display_name        = "Web-Server-01"
  shape               = var.instance_shape

  create_vnic_details {
    subnet_id    = oci_core_subnet.subnet.id
    assign_public_ip = true
    display_name = "web-server-01"
  }

  source_details {
    source_type             = "image"
    source_id               = lookup(data.oci_core_images.compute_images.images[0], "id")
    boot_volume_size_in_gbs = "50"
  }

  metadata = {
    ssh_authorized_keys = chomp(file(var.ssh_public_key))
    user_data           = base64encode(data.template_file.user_data.rendered)
  }
}

resource "oci_core_instance" "web-02" {
  availability_domain = data.oci_identity_availability_domains.ADs.availability_domains[var.AD -1]["name"]
  compartment_id      = var.compartment_ocid
  display_name        = "Web-Server-02"
  shape               = var.instance_shape

  create_vnic_details {
    subnet_id    = oci_core_subnet.subnet.id
    assign_public_ip = true
    display_name = "web-server-02"
  }

  source_details {
    source_type             = "image"
    source_id               = lookup(data.oci_core_images.compute_images.images[0], "id")
    boot_volume_size_in_gbs = "50"
  }

  metadata = {
    ssh_authorized_keys = chomp(file(var.ssh_public_key))
  }
}
