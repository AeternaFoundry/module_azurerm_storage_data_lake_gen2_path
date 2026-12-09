resource "azurerm_storage_data_lake_gen2_path" "storage_data_lake_gen2_paths" {
  for_each = var.storage_data_lake_gen2_paths

  filesystem_name    = each.value.filesystem_name
  path               = each.value.path
  resource           = each.value.resource
  storage_account_id = each.value.storage_account_id
  group              = each.value.group
  owner              = each.value.owner

  dynamic "ace" {
    for_each = each.value.ace != null ? each.value.ace : []
    content {
      id          = ace.value.id
      permissions = ace.value.permissions
      scope       = ace.value.scope
      type        = ace.value.type
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

