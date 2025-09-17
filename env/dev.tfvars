# Configuración para el entorno de desarrollo

# Variables globales
project_name   = "tfvm"
env            = "dev"
location       = "eastus"
admin_username = "studentadmin"
admin_password = "P@ssw0rd1234!" # SOLO DEMO. CAMBIAR.
allowed_cidrs  = ["0.0.0.0/0"]   # SOLO DEMO. LIMITAR.

# Configuración de la VM
vm_size = "Standard_B1s"

# Tags adicionales
tags = {
  Purpose = "Educational"
  Owner   = "Student"
}
