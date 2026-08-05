data "azurerm_subnet" "devsubnet" {
    for_each = var.frontvm
  name                 = each.value.nic_subnet_name
  virtual_network_name = each.value.nic_vnet_name 
  resource_group_name  = each.value.rg_name 
}
data "azurerm_public_ip" "dev_publicip" {
    for_each = var.frontvm
  name                = each.value.nic_pip_name
  resource_group_name = each.value.rg_name 
}



