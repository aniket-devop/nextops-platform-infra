resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vms

  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  size                  = each.value.size
  admin_username        = each.value.admin_username
  network_interface_ids = [var.nic_ids[each.value.nic_key]]
  tags                  = each.value.tags

  # Windows ki CRLF line endings Linux script tod deti hain, isliye replace
  custom_data = base64encode(replace(file("${path.module}/cloud-init.sh"), "\r\n", "\n"))

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}
