variable "subscription_id" {}
variable "client_id" {}
variable "client_secret" {}
variable "tenant_id" {}

variable "resource_group_name" {
  default = "tf-rg"
}

variable "location" {
  default = "East US"
}

variable "vm_name" {
  default = "tf-vm"
}

variable "vm_size" {
  default = "Standard_B1s"
}

variable "admin_username" {
  default = "azureuser"
}

variable "admin_password" {
  sensitive = true
}

variable "os_disk_size_gb" {
  default = 30
}
