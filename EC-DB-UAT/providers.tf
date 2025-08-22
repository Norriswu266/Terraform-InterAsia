terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "bb8a9204-e9d5-45b9-b34f-835ea93d5458"
  tenant_id       = "f1b8d894-6f94-4032-ba06-af69d6463284"
}