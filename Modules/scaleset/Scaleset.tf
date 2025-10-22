resource "azurerm_monitor_autoscale_setting" "myautoscale" {
    name                = "${var.env_name}-autoscale-config"
    resource_group_name = var.resourcegroup_name
    location            = var.datacenter
    enabled = var.env_name=="prd" ? true:false
    target_resource_id  = var.vmss_id

    profile {
        name = "AutoScale"

        capacity {
            default = 3
            minimum = var.min_size
            maximum = var.max_size
        }

        rule {
            metric_trigger {
                metric_name        = "Percentage CPU"
                metric_resource_id = var.vmss_id
                time_grain         = "PT1M"
                statistic          = "Average"
                time_window        = "PT5M"
                time_aggregation   = "Average"
                operator           = "GreaterThan"
                threshold          = 75
            }

            scale_action {
                direction = "Increase"
                type      = "ChangeCount"
                value     = "1"
                cooldown  = "PT1M"
            }
        }

        rule {
            metric_trigger {
                metric_name        = "Percentage CPU"
                metric_resource_id = var.vmss_id
                time_grain         = "PT1M"
                statistic          = "Average"
                time_window        = "PT5M"
                time_aggregation   = "Average"
                operator           = "LessThan"
                threshold          = 25
            }

            scale_action {
                direction = "Decrease"
                type      = "ChangeCount"
                value     = "1"
                cooldown  = "PT1M"
            }
        }
    }
    tags = {
        environment = var.env_name
    }
}
