variable "resource_group_name" {
  description = "Resource group name."
  type        = string
}

variable "location" {
  description = "Location of resources."
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where the NIC will be connected."
  type        = string
}

variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
  default     = "mi-vm-terraform"
}

variable "vm_size" {
  description = "Size (SKU) of the virtual machine."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "VM administrator user."
  type        = string
  default     = "terraformuser"
}

variable "admin_password" {
  description = "Password for the administrator user."
  type        = string
  sensitive   = true
}

variable "disable_password_authentication" {
  description = "Disable password authentication (recommended to use SSH keys)."
  type        = bool
  default     = false
}

variable "source_image_publisher" {
  description = "Publisher of the VM image."
  type        = string
  default     = "Canonical"
}

variable "source_image_offer" {
  description = "Image offer."
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "source_image_sku" {
  description = "Image SKU."
  type        = string
  default     = "22_04-lts-gen2"
}

variable "source_image_version" {
  description = "Image version."
  type        = string
  default     = "latest"
}