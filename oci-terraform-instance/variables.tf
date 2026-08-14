variable "tenancy_ocid" {
  description = "OCI Tenancy OCID"
}

variable "user_ocid" {
  description = "OCI User OCID"
}

variable "fingerprint" {
  description = "API Key Fingerprint"
}

variable "private_key_path" {
  description = "Path to private API key"
  default     = "C:\\Users\\<YourName>\\.oci\\oci_api_key.pem"
}

variable "region" {
  description = "OCI Region"
  default     = "ap-hyderabad-1"
}

variable "compartment_ocid" {
  description = "Compartment OCID"
}

variable "availability_domain" {
  description = "Availability Domain"
}

variable "subnet_ocid" {
  description = "Subnet OCID"
}

variable "image_ocid" {
  description = "Image OCID (OS image)"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  default     = "C:/Users/<YourName>/.ssh/id_rsa.pub"
}
