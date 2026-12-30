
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

resource "azurerm_subnet" "web" {
  name                 = "WebSubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.30.1.0/24"]
}

# Create App Subnet

resource "azurerm_subnet" "app" {
  name                 = "AppSubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.30.2.0/24"]
}

resource "azurerm_subnet" "db" {
  name                 = "DBSubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.30.3.0/24"]
}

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
