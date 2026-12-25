output "public_ip_ids" {
  value = { for key, p in azurerm_public_ip.pip : key => p.id }
}

output "ip_addresses" {
  value = { for key, p in azurerm_public_ip.pip : key => p.ip_address }
}
