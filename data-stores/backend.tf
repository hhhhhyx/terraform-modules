terraform {
    backend "azurerm" {
        storage_account_name = "hyxaccount"
        container_name       = "hyxcontainer"
        key                  = "database-blob"
        environment          = "china"
        # rather than defining this inline, the Access Key can also be sourced
        # from an Environment Variable - more information is available below.
        access_key           = "t+VVLPz0ISpxGictWFP/LQt+TmlC0cvuwbiy0Bt0PQavHf1RPTCOpYD8QtpE2dxljX6Hx/YUwbPYRIbYcdusFw=="
    }
}