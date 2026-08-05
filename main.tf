data "azurerm_key_vault" "example" {
  # Skipped when the caller supplies key_vault_id instead of a name (it then
  # omits keyvault_name, which defaults to ""). Gated on keyvault_name, NOT
  # key_vault_id: only the former is known at plan.
  count = var.keyvault_name == "" ? 0 : 1

  name                = var.keyvault_name
  resource_group_name = var.resource_group_name
}

locals {
  # Prefer the id the caller wired (a computed attribute, so unknown at plan —
  # which is exactly what defers the key-vault secret below to apply). Fall back
  # to the by-name lookup for callers that still pass only keyvault_name.
  key_vault_id = var.key_vault_id != null ? var.key_vault_id : one(data.azurerm_key_vault.example[*].id)
}

resource "azurerm_ai_foundry" "ai_foundry" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  key_vault_id        = local.key_vault_id
  storage_account_id  = azurerm_storage_account.example.id

  depends_on = [azurerm_storage_account.example]

  identity {
    type = "SystemAssigned"
  }
}

# SA
# Creates a Storage account
resource "azurerm_storage_account" "example" {
  name                            = "${var.name}stg"
  resource_group_name             = var.resource_group_name
  location                        = var.location
  account_kind                    = var.account_kind
  account_tier                    = var.account_tier
  account_replication_type        = var.account_replication_type
  allow_nested_items_to_be_public = var.allow_nested_items_to_be_public
  shared_access_key_enabled       = var.shared_access_key_enabled
  min_tls_version                 = var.min_tls_version
  access_tier                     = var.access_tier
  public_network_access_enabled   = var.public_network_access_enabled

  lifecycle {
    ignore_changes = [
      tags,
    ]
  }
}