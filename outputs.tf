output "rg_name" {
  description = "Nombre del grupo de recursos"
  value       = module.network.rg_name
}

output "vm_name" {
  description = "Nombre de la máquina virtual"
  value       = module.compute.vm_name
}

output "public_ip" {
  description = "Dirección IP pública de la VM"
  value       = module.compute.public_ip
}
