terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.8.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "prod_rg"
    storage_account_name = "rajivsa007"
    container_name       = "rajeevtfstate"
    key                  = "monolithic.terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}