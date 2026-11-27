resource "azurerm_subnet" "snet" {
    for_each = var.snet
    name = each.value.name
    resource_group_name = var.vnet-name[each.value.vnet-key].resource_group_name
    virtual_network_name = var.vnet-name[each.value.vnet-key].name
    address_prefixes = each.value.address_prefixes
}