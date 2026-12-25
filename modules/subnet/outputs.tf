output "subnet_ids" {
  value = { for key, s in azurerm_subnet.subnet : key => s.id }
}
