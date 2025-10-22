resource "azurerm_network_security_group" "NSGexample" {
  name                = "${var.env_name}-vmsshyxacceptanceTestSecurityGroup1"
  location            = var.datacenter
  resource_group_name = var.resourcegroup_name
  

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = var.ssh_port
    source_address_prefix      = "*"
    destination_address_prefix = var.destination_address_prefix
  }


  security_rule {
    name                       = "test1234"
    priority                   = 101
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = var.http_port
    source_address_prefix      = "*"
    destination_address_prefix = var.destination_address_prefix
  }

  tags = {
      environment = var.env_name
    }
}

resource "azurerm_subnet_network_security_group_association" "association" {
  subnet_id = var.subnet_id
  network_security_group_id = azurerm_network_security_group.NSGexample.id
}