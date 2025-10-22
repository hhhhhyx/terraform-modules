variable "resourcegroup_name" {
    description = "The name of resource group"
    type        = string
}

variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "destination_address_prefix" {
    description = "destination_address_prefix/subnet_address_prefix"
}

variable "ssh_port" {
    description = "ssh_port"
}

variable "http_port" {
    description = "http_port"
}

variable "subnet_id" {
    description = "subnet_id"
}