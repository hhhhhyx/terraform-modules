provider "azurerm" {
    version = "~>2.0"
    features {
    }
}

locals {
  http_port = "80"
  ssh_port = "22"
  service_port = "80"
}

module "databasemodule" {
  source = "../data-stores"
  datacenter = var.datacenter
  owner_prefix = var.owner_prefix
}

data "terraform_remote_state" "sqlserver" {
  backend = "azurerm"
  
  config = {
    storage_account_name = "hyxaccount"
    container_name       = "hyxcontainer"
    key                  = "database-blob"
    environment          = "china"
    # rather than defining this inline, the Access Key can also be sourced
    # from an Environment Variable - more information is available below.
    access_key           = "t+VVLPz0ISpxGictWFP/LQt+TmlC0cvuwbiy0Bt0PQavHf1RPTCOpYD8QtpE2dxljX6Hx/YUwbPYRIbYcdusFw=="
  }  
}

module "database-module" {
  source = "../Modules/database"
  datacenter = var.datacenter
  env_name = var.env_name
  database_name = var.database_name
  server_name = data.terraform_remote_state.sqlserver.outputs.server_name//module.databasemodule.servername
  rg_name = data.terraform_remote_state.sqlserver.outputs.rg_name//module.databasemodule.rgname
}

module "rgmodule" {
  source = "../Modules/resourcegroup"
  datacenter = var.datacenter
  env_name = var.env_name
  owner_prefix = var.owner_prefix
}

module "pip-lb-module" {
  source = "../Modules/loadbalancer"
  resourcegroup_name = module.rgmodule.rgname
  datacenter = var.datacenter
  env_name = var.env_name
}

module "network" {
  source = "../Modules/newtwork"
  resourcegroup_name = module.rgmodule.rgname
  datacenter = var.datacenter
  env_name = var.env_name
}

module "vmssmodule" {
  source = "../Modules/Webcluster"
  resourcegroup_name = module.rgmodule.rgname
  env_name = var.env_name
  datacenter = var.datacenter
  instance_type = var.instance_type
  replica_size = var.replica_size
  service_port = local.service_port
  subnet_id = module.network.subnet_id
  lb_id = module.pip-lb-module.lb_id
  backpool_id = module.pip-lb-module.backpool_id
}

module "nsgmodule" {
  source = "../Modules/nsg"
  resourcegroup_name = module.rgmodule.rgname
  env_name = var.env_name
  datacenter = var.datacenter
  http_port = local.http_port
  ssh_port = local.ssh_port
  destination_address_prefix = module.network.subnet_address_prefix
  subnet_id = module.network.subnet_id
}

module "scalesetmodule" {
  source = "../Modules/scaleset"
  env_name = var.env_name
  datacenter = var.datacenter
  min_size = var.min_size
  max_size = var.max_size
  resourcegroup_name = module.rgmodule.rgname
  vmss_id = module.vmssmodule.vmss_id
}

