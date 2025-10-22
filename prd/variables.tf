variable "datacenter" {
    description = "The location which azure cloud you provison (chinaeast2/chinanorth2)"
    type        = string
}

variable "env_name" {
    description = "The name of environment"
    type        = string
}

variable "owner_prefix" {
    description = "The name of owner"
    type        = string
}

variable "instance_type" {
    description = "The instance type  of webserver"
    type        = string
}

variable "replica_size" {
    description = "The number of instance"
    type        = number
}

variable "min_size" {
    description = "The minimum number of instance"
    type        = number
}

variable "max_size" {
    description = "The maximum number of intance"
}

variable "database_name" {
    description = "The name of user database"
}