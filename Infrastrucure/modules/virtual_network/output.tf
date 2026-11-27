output "vnet-object" {
    value = { for k, v in azurerm_virtual_network.vnet : k => {
        name = v.name
        resource_group_name = v.resource_group_name
    }
    }
}