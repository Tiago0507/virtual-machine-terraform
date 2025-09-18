variable "resource_group_name" {
  description = "Name for the resource group."
  type        = string
  default     = "mi-grupo-recursos-modular"
}

variable "location" {
  description = "Azure region for resources."
  type        = string
  default     = "East US"
}

variable "admin_password" {
  description = "Password for the VM. It is recommended to configure it via environment variables."
  type        = string
  sensitive   = true
}