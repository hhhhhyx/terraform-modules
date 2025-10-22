resource "azurerm_public_ip" "myterraformpublicip" {
    name                         = "${var.env_name}-myPublicIP"
    location                     = var.datacenter
    resource_group_name          = var.resourcegroup_name
    allocation_method            = "Static"

    tags = {
        environment = var.env_name
    }
}

resource "azurerm_lb" "myterraformlb" {
  name                = "${var.env_name}-myLB"
  location            = var.datacenter
  resource_group_name = var.resourcegroup_name

  frontend_ip_configuration {
    name                 = "${var.env_name}-PublicIPAddress"
    public_ip_address_id =  azurerm_public_ip.myterraformpublicip.id
  }

  tags = {
        environment = var.env_name
    }
}

resource "azurerm_lb_backend_address_pool" "myterraformaddresspool" {
  resource_group_name = var.resourcegroup_name
  loadbalancer_id     = azurerm_lb.myterraformlb.id
  name                = "${var.env_name}-myBackEndAddressPool"
}


