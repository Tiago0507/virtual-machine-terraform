output "vm_public_ip" {
  description = "Public IP address of the virtual machine."
  value       = module.vm.public_ip_address
}