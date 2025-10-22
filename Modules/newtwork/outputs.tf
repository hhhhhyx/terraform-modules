output "subnet_id" {
    value = azurerm_subnet.internal.id
}

output "subnet_address_prefix" {
    value = azurerm_subnet.internal.address_prefix
}
