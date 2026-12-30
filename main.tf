
# Create Resource Group

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

import {
  to = azurerm_resource_group.rg

  id = "/subscriptions/df50acc3-469c-49c3-a5a2-baad19f55a45/resourceGroups/RAJU-DEV-VNET-RGP"
}
# Create Virtual Network

resource "azurerm_virtual_network" "vnet" {
  name                = var.vnet_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = var.address_space

  tags = var.tags
}

import {
  to = azurerm_virtual_network.vnet

  id = "/subscriptions/df50acc3-469c-49c3-a5a2-baad19f55a45/resourceGroups/RAJU-DEV-VNET-RGP/providers/Microsoft.Network/virtualNetworks/RAJU-DEV-VNET"
}

# Create Web Subnet



# Create App Subnet




# Outputs

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

output "vnet_location" {
  value = azurerm_virtual_network.vnet.location
}

output "subnet_names" {
  value = [
    azurerm_subnet.web.name,
    azurerm_subnet.app.name
  ]
}

output "vnet_address_space" {
  value = azurerm_virtual_network.vnet.address_space
}
