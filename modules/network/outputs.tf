output "rg_name" {
  description = "Nombre del grupo de recursos"
  value       = azurerm_resource_group.main.name
}

output "location" {
  description = "Ubicación de los recursos"
  value       = azurerm_resource_group.main.location
}

output "subnet_id" {
  description = "ID de la subnet"
  value       = azurerm_subnet.main.id
}

output "nsg_id" {
  description = "ID del Network Security Group"
  value       = azurerm_network_security_group.main.id
}
