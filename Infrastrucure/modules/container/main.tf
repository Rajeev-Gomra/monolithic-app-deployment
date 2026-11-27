resource "azurerm_storage_container" "container" {
    for_each = var.cont
    name = each.value.name
    storage_account_id = var.stgid[each.value.stg-key]
    container_access_type = each.value.container_access_type

}