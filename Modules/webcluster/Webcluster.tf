resource "azurerm_lb_probe" "myterraformibprobe" {
  resource_group_name = var.resourcegroup_name
  loadbalancer_id     = var.lb_id
  name                = "http-probe"
  protocol            = "Http"
  request_path        = "/"
  port                = var.service_port
}

resource "azurerm_lb_rule" "myterraformlbrule" {
  resource_group_name            = var.resourcegroup_name
  loadbalancer_id                = var.lb_id
  name                           = "LBRule"
  protocol                       = "Tcp"
  frontend_port                  = "80"
  backend_port                   = "80"
  frontend_ip_configuration_name = "${var.env_name}-PublicIPAddress"
  backend_address_pool_id        = var.backpool_id
  probe_id                       = azurerm_lb_probe.myterraformibprobe.id
  
}

resource "azurerm_linux_virtual_machine_scale_set" "myterraformvmss" {
    name                  = "${var.env_name}-myVMSS"
    location              = var.datacenter
    resource_group_name   = var.resourcegroup_name
    sku                   = var.instance_type
    instances             = var.replica_size
    admin_username        = "azureuser"
    admin_password        = "Password1234!"
    disable_password_authentication = false
    health_probe_id                 = azurerm_lb_probe.myterraformibprobe.id
    upgrade_mode                    = "Rolling"
    custom_data = data.template_cloudinit_config.config.rendered

    os_disk {
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        offer     = "UbuntuServer"
        sku       = "18.04-LTS"
        version   = "latest"
    }

    network_interface {
        name    = "${var.env_name}-myVMSSnetworkinterface"
        primary = true

        ip_configuration {
            name            = "${var.env_name}-myterraformsubnet"
            primary         = true
            subnet_id       = var.subnet_id
            load_balancer_backend_address_pool_ids  = [var.backpool_id]

        }
    }

    rolling_upgrade_policy {
        max_batch_instance_percent              = 21
        max_unhealthy_instance_percent          = 22
        max_unhealthy_upgraded_instance_percent = 100
        pause_time_between_batches              = "PT30S"
    }


    lifecycle {
        ignore_changes = ["instances"]
    }

    depends_on = [azurerm_lb_rule.myterraformlbrule]
    
    tags = {
        environment = var.env_name
    }
} 

data "template_file" "script" {
    template = file("${path.module}/httpd_init.txt")
    vars = {
      env_name = var.env_name
  }
}

data "template_cloudinit_config" "config" {

    gzip = true
    base64_encode = true

    part {
        filename = "httpd_init.txt"
        content_type = "text/cloud-config"
        content = data.template_file.script.rendered
    }
}