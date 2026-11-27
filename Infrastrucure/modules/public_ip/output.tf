output "pip-object" {
    value = { for k, v in azurerm_public_ip.pip : k => v.id}
}