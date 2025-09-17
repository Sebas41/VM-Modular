# Variables globales del proyecto
variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
  default     = "tfvm"
}

variable "env" {
  description = "Entorno de despliegue"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Región de Azure donde se desplegarán los recursos"
  type        = string
  default     = "eastus"
}

variable "admin_username" {
  description = "Nombre de usuario administrador"
  type        = string
  default     = "studentadmin"
}

variable "admin_password" {
  description = "Contraseña del administrador (solo demo)"
  type        = string
  sensitive   = true
  default     = "P@ssw0rd1234!"
  
  validation {
    condition     = length(var.admin_password) >= 12
    error_message = "La contraseña debe tener al menos 12 caracteres."
  }
}

variable "vm_size" {
  description = "Tamaño de la máquina virtual"
  type        = string
  default     = "Standard_B1s"
}

variable "os_image" {
  description = "Imagen del sistema operativo"
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

variable "allowed_cidrs" {
  description = "Lista de CIDRs permitidos para acceso SSH (solo educativo)"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "tags" {
  description = "Tags adicionales para los recursos"
  type        = map(string)
  default     = {}
}
