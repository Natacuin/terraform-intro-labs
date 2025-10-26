resource "azurerm_resource_group" "my_terraform_resource_group" {
  name     = "NewTerraformRG"
  location = "West Europe"
}

resource "azurerm_service_plan" "terraform_service_plan" {
  name                = "terraform_service_plan"
  resource_group_name = azurerm_resource_group.my_terraform_resource_group.name
  location            = azurerm_resource_group.my_terraform_resource_group.location
  os_type             = "Linux"
  sku_name            = "F1"
}
