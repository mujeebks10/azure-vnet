variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnets" {
  type = map(object({
    address_prefix = string
  }))
}

variable "nsgs" {
  type = map(string)
}

variable "subnet_nsg_map" {
  type = map(string)
}

variable "nsg_rules" {
  type = map(object({
    nsg_name    = string
    priority    = number
    direction   = string
    access      = string
    protocol    = string
    source_port = string
    dest_port   = string
    source      = string
    destination = string
  }))
}

# variable "enable_nat_gateway" {
#   type = bool
# }

variable "tags" {
  type = map(string)
}