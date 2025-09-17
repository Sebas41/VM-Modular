# VM Modular - Terraform Project

Este proyecto demuestra una estructura modular de Terraform para desplegar una máquina virtual Ubuntu en Azure con autenticación por contraseña.

## 🏗️ Estructura del Proyecto

```
VM-Modular/
├── modules/
│   ├── network/          # Módulo de red (VNet, Subnet, NSG, RG)
│   └── compute/          # Módulo de computación (VM, NIC, Public IP)
├── env/
│   └── dev.tfvars       # Configuración para entorno de desarrollo
├── versions.tf          # Versiones de Terraform y providers
├── providers.tf         # Configuración del provider de Azure
├── variables.tf         # Variables globales del proyecto
├── main.tf             # Configuración principal que llama a los módulos
├── outputs.tf          # Outputs del proyecto
├── .gitignore          # Archivos a ignorar en Git
└── README.md           # Este archivo
```

## 📋 Prerrequisitos

1. **Azure CLI** instalado y configurado
2. **Terraform** instalado (versión >= 1.6.0)
3. **Permisos** en Azure para crear recursos (Contributor o Owner)

## 🚀 Comandos Exactos

### 1. Autenticarse en Azure
```bash
az login
```

### 2. Inicializar Terraform
```bash
terraform init
```

### 3. Planificar el despliegue
```bash
terraform plan -var-file=env/dev.tfvars
```

### 4. Aplicar la configuración
```bash
terraform apply -var-file=env/dev.tfvars -auto-approve
```

### 5. Ver outputs
```bash
terraform output
```

### 6. Conectarse a la VM (solo demo con contraseña)
```bash
ssh studentadmin@<public_ip>
```

### 7. Destruir los recursos
```bash
terraform destroy -var-file=env/dev.tfvars -auto-approve
```

## 🔧 Configuración

### Variables Principales

| Variable | Descripción | Valor por Defecto |
|----------|-------------|-------------------|
| `project_name` | Nombre del proyecto | `tfvm` |
| `env` | Entorno | `dev` |
| `location` | Región de Azure | `eastus` |
| `vm_size` | Tamaño de la VM | `Standard_B1s` |
| `admin_username` | Usuario administrador | `studentadmin` |
| `allowed_cidrs` | CIDRs permitidos para SSH | `["0.0.0.0/0"]` |

### Configuración en env/dev.tfvars

```hcl
project_name   = "tfvm"
env            = "dev"
location       = "eastus"
admin_username = "studentadmin"
admin_password = "P@ssw0rd1234!" # SOLO DEMO. CAMBIAR.
allowed_cidrs  = ["0.0.0.0/0"]   # SOLO DEMO. LIMITAR.
```

## 🏛️ Arquitectura Desplegada

El proyecto crea los siguientes recursos:

### Módulo Network
- **Resource Group**: Contenedor de todos los recursos
- **Virtual Network**: Red virtual con espacio `10.0.0.0/16`
- **Subnet**: Subnet con espacio `10.0.1.0/24`
- **Network Security Group**: Con regla SSH (puerto 22)

### Módulo Compute
- **Public IP**: IP pública estática
- **Network Interface**: Interfaz de red con IP pública y privada
- **Linux VM**: Ubuntu 20.04 LTS con autenticación por contraseña

## ⚠️ ADVERTENCIAS DE SEGURIDAD

**NO USAR EN PRODUCCIÓN**

- ❌ **Contraseña en texto plano**: Solo para fines educativos
- ❌ **CIDR abierto (0.0.0.0/0)**: Permite acceso desde cualquier IP
- ❌ **Sin encriptación de secretos**: Las contraseñas están en texto plano

**Para producción:**
- ✅ Usar autenticación por clave SSH
- ✅ Implementar Azure Key Vault
- ✅ Restringir `allowed_cidrs` a rangos específicos
- ✅ Habilitar Azure Security Center
- ✅ Cambiar la contraseña por defecto

## 📊 Outputs

Después del despliegue, obtendrás:

- `rg_name`: Nombre del grupo de recursos
- `vm_name`: Nombre de la VM
- `public_ip`: IP pública para conectarse

## 🛠️ Comandos Útiles

```bash
# Ver el estado actual
terraform show

# Ver outputs
terraform output

# Formatear código
terraform fmt -recursive

# Validar configuración
terraform validate

# Verificar plan sin aplicar
terraform plan -var-file="env/dev.tfvars" -detailed-exitcode
```

## 🐛 Solución de Problemas

### Error de autenticación
```bash
# Verificar login en Azure
az account show

# Re-login si es necesario
az login
```

### Error de permisos
Asegúrate de tener permisos de **Contributor** o **Owner** en la suscripción de Azure.

### Error de región
Verifica que la región especificada esté disponible:
```bash
az account list-locations --output table
```

## 📚 Recursos Adicionales

- [Documentación de Terraform](https://www.terraform.io/docs/)
- [Provider de Azure para Terraform](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Mejores prácticas de Terraform](https://www.terraform.io/docs/language/files/index.html)

## 📝 Notas

- Los recursos siguen la convención de nombres: `${project_name}-${environment}-*`
- El proyecto incluye validaciones básicas en las variables
- Todos los recursos tienen tags de `Environment` y `Project`
- El NSG permite SSH desde cualquier IP (0.0.0.0/0) para desarrollo
