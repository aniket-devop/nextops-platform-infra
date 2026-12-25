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

variable "nic_ids" {
  type = map(string)
}
