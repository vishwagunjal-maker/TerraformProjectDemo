resource "oci_core_instance" "my_instance" {
  availability_domain = "<your-availability-domain>"
  compartment_id      = "<your-compartment-ocid>"
  shape               = "VM.Standard.E2.1"

  create_vnic_details {
    subnet_id       = "<your-subnet-ocid>"
    assign_public_ip = true
  }

  source_details {
    source_type = "image"
    image_id    = "<your-image-ocid>"
  }

  metadata = {
    ssh_authorized_keys = file("C:/Users/<YourName>/.ssh/id_rsa.pub")
  }
}
