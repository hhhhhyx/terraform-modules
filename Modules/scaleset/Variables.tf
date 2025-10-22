variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "min_size" {
    description = "The minimum number of instance"
    type        = number
}

variable "max_size" {
    description = "The maximum number of intance"
}

variable "resourcegroup_name" {
    description ="The name of this resource group"
    type        = string
}

variable "vmss_id" {
    description = "The id of vmss"
    type        = string 
}