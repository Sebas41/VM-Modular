# Public IP
resource "azurerm_public_ip" "main" {
  name                = "${var.project_name}-${var.env}-pip"
  resource_group_name = var.rg_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = merge({
    Environment = var.env
    Project     = var.project_name
  }, var.tags)
}

# Network Interface
resource "azurerm_network_interface" "main" {
  name                = "${var.project_name}-${var.env}-nic"
  location            = var.location
  resource_group_name = var.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.main.id
  }

  tags = merge({
    Environment = var.env
    Project     = var.project_name
  }, var.tags)
}

# Network Interface Security Group Association
resource "azurerm_network_interface_security_group_association" "main" {
  network_interface_id      = azurerm_network_interface.main.id
  network_security_group_id = var.nsg_id
}

# Virtual Machine
resource "azurerm_linux_virtual_machine" "main" {
  name                = "${var.project_name}-${var.env}-vm"
  resource_group_name = var.rg_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  computer_name       = "${var.project_name}-${var.env}-vm"
  
  # Deshabilitar autenticación por clave SSH (usar contraseña)
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.main.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.os_image.publisher
    offer     = var.os_image.offer
    sku       = var.os_image.sku
    version   = var.os_image.version
  }

  tags = merge({
    Environment = var.env
    Project     = var.project_name
  }, var.tags)
}
