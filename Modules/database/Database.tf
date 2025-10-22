resource "azurerm_sql_database" "mysqldatabase" {
    name                             = var.database_name
    resource_group_name              = var.rg_name
    location                         = var.datacenter
    server_name                      = var.server_name
    edition                          = "Basic"
    collation                        = "SQL_Latin1_General_CP1_CI_AS"
    create_mode                      = "Default"
    requested_service_objective_name = "Basic"
    
    tags = {
        envrionment = var.env_name
    }
}


