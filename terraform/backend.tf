terraform {
  backend "azurerm" {
    resource_group_name  = "mini-project-rg"
    storage_account_name = "miniprojecterteqa"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}