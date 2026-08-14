provider "oci" {
  tenancy_ocid     = "<your-tenancy-ocid>"
  user_ocid        = "<your-user-ocid>"
  fingerprint      = "<your-api-key-fingerprint>"
  private_key_path = "C:\\Users\\<YourName>\\.oci\\oci_api_key.pem"
  region           = "<your-region>"
}
