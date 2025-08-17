remote_state {
  backend = "azurerm"
  config = {
    resource_group_name  = "iac-state-rg"
    storage_account_name = "iacstateprod"
    container_name       = "tfstate"
    key                  = "${path_relative_to_include()}/terraform.tfstate"
  }
}

generate "providers" {
  path      = "providers.tf"
  if_exists = "overwrite"
  contents  = <<EOF
provider "azurerm" {
  features {}
}
EOF
}
