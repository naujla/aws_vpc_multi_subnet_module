variable "region" {
  default = "us-east-1"
}


variable "vpc-config" {
  description = "Provide CIDR name and CIDR_Block information"
  type = object({
    name       = string
    cidr_block = string
  })
  validation {
    condition     = can(cidrnetmask(var.vpc-config.cidr_block))
    error_message = "Invalid CIDR Format - ${var.vpc-config.cidr_block}"
  }
}

variable "subnet-config" {
  #subnet1={cidr_block,az}, subnet2={cidr_block,az}
  description = "get subnet cidr block and avaliability zone"
  type = map(object({
    cidr_block = string
    az         = string
    name       = string
    public     = optional(bool, false)
  }))
  validation {
    condition     = alltrue([for config in var.subnet-config : can(cidrnetmask(config.cidr_block))])
    error_message = "Invalid subnet CIDR Format "
  }
}

