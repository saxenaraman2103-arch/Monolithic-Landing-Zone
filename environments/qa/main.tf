module "azurerm_resource_group" {
  source = "../../modules/resource-group"
  config = var.resource_group
}

module "azurerm_virtual_network" {
  source     = "../../modules/virtual-network"
  config     = var.virtual_network
  depends_on = [module.azurerm_resource_group]
}

module "azurerm_subnet" {
  source     = "../../modules/subnet"
  config     = var.subnets
  depends_on = [module.azurerm_virtual_network]
}

module "azurerm_public_ip" {
  source     = "../../modules/public-ip"
  config     = var.public_ip
  depends_on = [module.azurerm_resource_group]
}

module "azurerm_network_interface" {
  source     = "../../modules/network-interface"
  config     = var.network_interface
  depends_on = [module.azurerm_subnet, module.azurerm_public_ip]
}

module "azurerm_virtual_machine" {
  source     = "../../modules/virtual-machine"
  config     = var.virtual_machine
  depends_on = [module.azurerm_network_interface]
}
