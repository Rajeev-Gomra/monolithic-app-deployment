resource "azurerm_network_interface" "nic" {
    for_each = var.nic
    name = each.value.name
    location = each.value.location
    resource_group_name = var.rg-details[each.value.rg-key]
    ip_configuration {
        name = "internal"
        subnet_id = var.snet_details[each.value.snet-key]
        public_ip_address_id = var.pip_details[each.value.pip-key]
        private_ip_address_allocation = "Dynamic"
    }
}

resource "azurerm_linux_virtual_machine" "linux-vm" {
    for_each = var.nic
    name = each.value.vm_name
    location = each.value.location
    resource_group_name = var.rg-details[each.value.rg-key]
    size = "Standard_F1als_v7"
    admin_username = "Adminuser"
    admin_password = "RajeevPassword@123"
    disable_password_authentication = "false"
    network_interface_ids = [azurerm_network_interface.nic[each.key].id]

    os_disk {
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }

    source_image_reference {
        publisher = "Canonical"
        version = "latest"
        sku = "server"
        offer = "ubuntu-24_04-lts"

    }

}