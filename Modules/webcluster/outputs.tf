output "vmss_id" {
    value = azurerm_linux_virtual_machine_scale_set.myterraformvmss.id
}

# output "vmss_pip" {
#     value = azurerm_linux_virtual_machine_scale_set.myterraformvmss.public_ip
# }