data "azurerm_network_interface" "this" {
  for_each            = var.config
  name                = each.value.network_interface_name
  resource_group_name = each.value.resource_group_name
}
data "azurerm_subnet" "this" {
  for_each             = var.config
  name                 = each.value.name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}
