variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)."
  type        = string
}


variable "tags" {
  description = "The AWS region where resources will be created."
  type        = string
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC."
  type        = string
}

variable "vpc_name" {
  description = "The name of the VPC."
  type        = string
}

variable "vpc_cidr_ipv4" {
  description = "The IPv4 CIDR block for the VPC."
  type        = string
}

variable "subnet_prefix" {
  description = "The prefix for subnet names."
  type        = string
}

variable "subnet_cidrs" {
  description = "A map of subnet names to their respective CIDR blocks."
  type        = map(string)
}

variable "private_subnet" {
  description = "A map of private subnet names to their respective CIDR blocks."
  type = map(object({
    cidr_block = string
    az         = string
  }))
}

variable "public_subnet" {
  description = "A map of public subnet names to their respective CIDR blocks."
  type = map(object({
    cidr_block = string
    az         = string
  }))
}

variable "availability_zones" {
  description = "A list of availability zones for the subnets."
  type        = list(string)
}

variable "route_table" {
  description = "A map of route table names to their respective route configurations."
  type = map(object({
    routes = list(object({
      destination_cidr_block = string
      gateway_id             = string
    }))
  }))
}

variable "internet_gateway" {
  description = "A map of internet gateway names to their respective configurations."
  type = map(object({
    vpc_id = string
  }))
}
