variable "create" {
  description = "(Optional) Determines whether resources will be created (affects all resources). Default is TRUE."
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  description = "(Required) The name of Database Instance."
}

variable "engine" {
  type        = string
  description = "(Required) The name of Database Engine."
  validation {
    condition     = contains(["MySQL", "Postgres", "Redis", "MongoDB"], var.engine)
    error_message = "Select one of MySQL, Postgres, Redis and MongoDB"
  }
}

variable "engine_version" {
  type        = string
  description = "(Optional) The version of Database Engine."
  default     = null
}

variable "backup_id" {
  type        = string
  description = "(Optional) The ID of Database Backup to restore."
  default     = null
}

variable "availability_zone" {
  type        = string
  description = "(Optional) The availability zone to deploy Database Instance."
  default     = "HN1"
}

variable "instance_type" {
  type        = string
  description = "(Optional) The instance type of Database Instance."
  default     = "premium"
  # TODO: Validation
}

variable "flavor_name" {
  type        = string
  description = "(Optional) The instance size of Database Instance."
  default     = "2c_4g"
  # TODO: Validation
}

variable "volume_size" {
  type        = number
  description = "(Required) The size of storage provision for this database instance, unit is Gigabytes."
}

variable "volume_autoscale" {
  type        = bool
  description = "(Optional) Enable autoscaling volume feature: true or false"
  default     = false
}

variable "volume_limited" {
  type        = number
  description = "(Optional) The maximum size of storage provision for this database instance, unit is Gigabytes."
  default     = 260
}

variable "volume_threshold" {
  type        = number
  description = "(Optional) The threshold rate to scale volume."
  default     = 80
}

variable "configuration_id" {
  type        = string
  default     = null
  description = "(Optional) The ID of existed database configuration."
}

variable "parameters" {
  type = list(object({
    name  = string
    value = any
  }))
  description = "(Optional) The parameters of Database Configuration."
  default     = []
}

variable "is_public_access" {
  type        = bool
  description = "(Optional) Allow to access from public network: true or false."
  default     = false
}

variable "network_ids" {
  type        = list(string)
  description = "(Optional) List ID of networks."
  default     = []
}

variable "init_databases" {
  type        = list(string)
  description = "(Optional) List database to init."
  default     = []
}

variable "users" {
  type = map(object({
    username  = optional(string)
    password  = string
    host      = optional(string)
    databases = list(string)
  }))
  description = "(Optional) List user to init."
  default     = {}
}

variable "secondaries" {
  type = map(object({
    availability_zone = string
    quantity          = optional(number, 1)
  }))
  description = "(Optional) List secondary instances."
  default     = {}
}

# variable "tags" {
#   type = map(string)
#   description = "(Optional) The tag of VPC Network."
#   default = {}
# }
