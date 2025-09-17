variable "project_name" {
  description = "Nombre del proyecto"
  type        = string
}

variable "env" {
  description = "Entorno de despliegue"
  type        = string
}

variable "location" {
  description = "Región de Azure"
  type        = string
}

variable "allowed_cidrs" {
  description = "Lista de CIDRs permitidos para acceso SSH"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "tags" {
  description = "Tags adicionales para los recursos"
  type        = map(string)
  default     = {}
}
