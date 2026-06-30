# Auto-generated producer outputs for DAG wiring (mpaas-ai-module migration).
# Exposes id / name / connection attributes other resources consume.

output "ai_foundry_id" {
  value = azurerm_ai_foundry.ai_foundry.id
}
output "ai_foundry_name" {
  value = azurerm_ai_foundry.ai_foundry.name
}
output "example_id" {
  value = azurerm_storage_account.example.id
}
output "example_name" {
  value = azurerm_storage_account.example.name
}
output "example_primary_blob_endpoint" {
  value = azurerm_storage_account.example.primary_blob_endpoint
}
output "example_primary_connection_string" {
  value     = azurerm_storage_account.example.primary_connection_string
  sensitive = true
}
output "example_primary_access_key" {
  value     = azurerm_storage_account.example.primary_access_key
  sensitive = true
}
