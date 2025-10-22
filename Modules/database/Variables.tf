variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "database_name" {
    description = "The name of user database"
    type        = string
}

variable "server_name" {
    description = "The name of sql server"
    type        = string
}

variable "rg_name" {
    description = "The name of this resource group"
    type        = string
}