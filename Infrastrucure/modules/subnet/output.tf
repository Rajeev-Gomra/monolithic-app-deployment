output "snet-object" {
    value = { for k, v in azurerm_subnet.snet : k => v.id}
}