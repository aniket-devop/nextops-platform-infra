output "nic_ids" {
  value = { for key, n in azurerm_network_interface.nic : key => n.id }
}
