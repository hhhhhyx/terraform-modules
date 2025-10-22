output "lb_public_ip" {
    value       =  azurerm_public_ip.myterraformpublicip.ip_address
    description =  "the public ip for loadbalancer "
}

output "lb_id" {
    value       =  azurerm_lb.myterraformlb.id
    description =  "the id of loadbalancer "
}

output "backpool_id" {
    value       =  azurerm_lb_backend_address_pool.myterraformaddresspool.id
    description =  "the id of backend address pool "
}
