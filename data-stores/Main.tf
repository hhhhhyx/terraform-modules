provider "azurerm" {
  features {}
}

locals {
    rg_name     = "${var.owner_prefix}-DataResourceGroup"
}
//创建数据集的资源组
resource  "azurerm_resource_group" "myResourceGroup" {
    name     = local.rg_name
    location = var.datacenter
    tags     = {
        owner = var.owner_prefix
    }
}
//引用登陆客户端信息
data "azurerm_client_config" "current" {}
//密钥存储
resource "azurerm_key_vault" "mykeyvault" {
    name                        = "${var.owner_prefix}-keyvault"
    location                    = var.datacenter
    resource_group_name         = azurerm_resource_group.myResourceGroup.name
    enabled_for_disk_encryption = true
    tenant_id                   = data.azurerm_client_config.current.tenant_id
    soft_delete_enabled         = false
    purge_protection_enabled    = false

    sku_name = "standard"

    access_policy {
        tenant_id = data.azurerm_client_config.current.tenant_id
        object_id = data.azurerm_client_config.current.object_id

        secret_permissions = [
            "get",
            "set",
            "list",
            "delete",
        ]

    }

    tags = {
        owner = var.owner_prefix
    }
}

resource "azurerm_key_vault_secret" "mydbpassowrd" {
    name         = "${var.owner_prefix}-mydbpassowrd"
    value        = "4-v3ry-53cr37-p455w0rd"
    key_vault_id = azurerm_key_vault.mykeyvault.id
}

//创建数据库服务
resource "azurerm_sql_server" "mysqlserver" {
    name                         = "${var.owner_prefix}-sqlserver"
    resource_group_name          = azurerm_resource_group.myResourceGroup.name
    location                     = var.datacenter
    version                      = "12.0"
    administrator_login          = "4dm1n157r470r"
    administrator_login_password = azurerm_key_vault_secret.mydbpassowrd.value

    tags = {
        owner = var.owner_prefix
    }
}

output "server_endpoint" {
    value       = azurerm_sql_server.mysqlserver.fully_qualified_domain_name
    description = "Then endpoint of sql server"
}

output "rgname" {
    value       = azurerm_resource_group.myResourceGroup.name
    description = "The name of data resource group"
}

output "servername" {
    value       = azurerm_sql_server.mysqlserver.name
    description = "The name of sqlserver"
}