

variable "location" {
  description = "Azure region"
  type        = string
  default     = "centralindia"
}

variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
  default     = "RAJU-DEV-VNET-RGP"
}

variable "vnet_name" {
  description = "Virtual Network name"
  type        = string
  default     = "RAJU-VNET"
}

variable "address_space" {
  description = "VNet address space"
  type        = list(string)
  default     = ["10.30.0.0/16"]
}

variable "tags" {
  description = "Azure resource tags"
  type        = map(string)

  default = {
    Environment = "Development-uat"
    Owner       = "Rajesh"
    Project     = "AzureNetworking-security"
  }
}
