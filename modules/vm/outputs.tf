output "public_ip_address" {
  description = "The public IP of the VM."
  value       = azurerm_public_ip.pip.ip_address
}

output "vm_id" {
  description = "The ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.vm.id
}