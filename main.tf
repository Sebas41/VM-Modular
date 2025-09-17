# Módulo de red
module "network" {
  source = "./modules/network"

  project_name  = var.project_name
  env           = var.env
  location      = var.location
  allowed_cidrs = var.allowed_cidrs
  tags          = var.tags
}

# Módulo de computación
module "compute" {
  source = "./modules/compute"

  rg_name       = module.network.rg_name
  location      = module.network.location
  subnet_id     = module.network.subnet_id
  nsg_id        = module.network.nsg_id
  project_name  = var.project_name
  env           = var.env
  admin_username = var.admin_username
  admin_password = var.admin_password
  vm_size       = var.vm_size
  os_image      = var.os_image
  tags          = var.tags

  depends_on = [module.network]
}
