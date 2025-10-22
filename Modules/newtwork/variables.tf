variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "resourcegroup_name" {
    description = "The name of resource group"
    type        = string
}