terraform {
    required_version = ">= 1.5.0"
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~>5.0.0"
        }
        random = {
            source = "hashicorp/random"
            version = "~>3.9.0"
        }
    }
}

provider "azurerm" {
    features {}
}

resource "azurerm_resource_group" "pgrg" {
    location = "canadacentral"
    name = "pgrg"
}
resource "random_string" "suffix" {
    length = 3
    special = false
    upper = false
}

resource "random_password" "pwd" {
    length = 6
    special = true
    override_special = "!#$-_+()"
}

