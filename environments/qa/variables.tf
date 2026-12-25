variable "rgs" {
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}
variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string), {})
  }))
}
variable "subnets" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}
variable "nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    tags                = optional(map(string), {})
    rules = map(object({
      priority = number
      port     = string
      source   = string
    }))
  }))
}
variable "public_ips" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tags                = optional(map(string), {})
  }))
}
variable "nics" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    subnet_key          = string
    public_ip_key       = string
    tags                = optional(map(string), {})
  }))
}
variable "vms" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    nic_key             = string
    tags                = optional(map(string), {})
  }))
}

variable "ssh_public_key" {
  type = string
}
