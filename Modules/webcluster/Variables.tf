variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type = string
}

variable "instance_type" {
    description = "The instance type  of webserver"
    type        = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "replica_size" {
    description = "The number of instance"
    type        = number
}

# variable "custom_data" {
#     description = "The custom_data for VM Scale Set"
#     type        = string
#     default     = ""
# }

variable "resourcegroup_name" {
    description = "The name of this resource group"
    type        = string
}

variable "service_port" {
    description = "The service port of webapp"
    type        = number
}

variable "subnet_id" {
    description =  "The id of my Subnet: "
    type        = string
}

variable "lb_id" {
    description =  "the id of loadbalancer "
    type        = string
}

variable "backpool_id" {
    description =  "the id of backend address pool "
    type        = string
}