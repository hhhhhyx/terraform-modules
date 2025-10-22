resource "azurerm_virtual_network" "network" {
  name                = "${var.env_name}-vmsshyxVnet"
  address_space       = ["10.0.0.0/16"]
  location            = var.datacenter
  resource_group_name = var.resourcegroup_name
  tags = {
      environment = var.env_name
    }
}

resource "azurerm_subnet" "internal" {
  name                 = "${var.env_name}-vmsshyxSubnet"
  resource_group_name  = var.resourcegroup_name
  virtual_network_name = azurerm_virtual_network.network.name
  address_prefixes     = ["10.0.1.0/24"]
}