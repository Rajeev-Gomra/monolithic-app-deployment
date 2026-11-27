output "rg-object" {
    value = { for k, v in azurerm_resource_group.resource_group : k => v.name}
}