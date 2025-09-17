output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = azurerm_linux_virtual_machine.main.name
}

output "public_ip" {
  description = "Dirección IP pública"
  value       = azurerm_public_ip.main.ip_address
}

output "admin_username" {
  description = "Nombre de usuario administrador"
  value       = azurerm_linux_virtual_machine.main.admin_username
}
