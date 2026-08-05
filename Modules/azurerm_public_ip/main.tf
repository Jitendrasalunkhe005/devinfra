resource "azurerm_public_ip" "dev_publicip" {
    for_each = var.devpublicip
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method


}