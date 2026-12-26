variable "database_name" {
  description = "The name of the database."
  type        = string
}

variable "database_username" {
  description = "The username for the database."
  type        = string
}


variable "database_engine" {
  description = "The database engine (e.g., mysql, postgres)."
  type        = string
}

variable "database_iam_authentication" {
  description = "Whether to enable IAM authentication for the database."
  type        = bool
  default     = false
}

variable "database_instance_class" {
  description = "The instance class for the database."
  type        = string
}


variable "database_allocated_storage" {
  description = "The allocated storage size for the database in GB."
  type        = number
}

variable "tags" {
  description = "A map of tags to assign to the database resources."
  type        = map(string)
  default     = {}
}

variable "private_subnet_ids" {
  description = "IDs of the private subnets for the database, in at least two availability zones."
  type        = list(string)
}

variable "security_group_ids" {
  description = "IDs of the security groups attached to the database."
  type        = list(string)
}
