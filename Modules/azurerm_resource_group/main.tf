resource "azurerm_resource_group" "devrg" {
    for_each = var.devrg
  name     = each.value.name
  location = each.value.location
}