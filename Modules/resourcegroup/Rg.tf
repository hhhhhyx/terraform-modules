resource  "azurerm_resource_group" "myResourceGroup" {
    name     = "${var.owner_prefix}-${var.env_name}"
    location = var.datacenter
    tags     = {
        owner = var.owner_prefix
    }
}