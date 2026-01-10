
### Locals
locals {
  # NOTE: Redis users are typically managed through the instance configuration
  # or via the Bizflycloud console/API, not through a separate Terraform resource
  users = var.engine == "Redis" ? {} : var.users

  create_configuration = var.create && coalesce(var.configuration_id, "none") == "none" && length(var.parameters) > 0
  use_configuration    = local.create_configuration || coalesce(var.configuration_id, "none") != "none"
}

### MySQL Database
data "bizflycloud_cloud_database_backup" "this" {
  count = coalesce(var.backup_id, "none") == "none" ? 0 : 1

  id = var.backup_id
}

data "bizflycloud_cloud_database_datastore" "this" {
  type = var.engine
  name = var.engine_version
}

locals {
  datastore_id         = try(data.bizflycloud_cloud_database_backup.this[0].datastore.id, data.bizflycloud_cloud_database_datastore.this.id)
  datastore_type       = try(data.bizflycloud_cloud_database_backup.this[0].datastore.type, data.bizflycloud_cloud_database_datastore.this.type)
  datastore_name       = try(data.bizflycloud_cloud_database_backup.this[0].datastore.name, data.bizflycloud_cloud_database_datastore.this.name)
  datastore_version_id = try(data.bizflycloud_cloud_database_backup.this[0].datastore.version_id, data.bizflycloud_cloud_database_datastore.this.version_id)
}

resource "bizflycloud_cloud_database_configuration" "this" {
  count = local.create_configuration ? 1 : 0

  name = var.name
  datastore = {
    id         = local.datastore_id
    type       = local.datastore_type
    name       = local.datastore_name
    version_id = local.datastore_version_id
  }

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name  = parameter.value.name
      value = parameter.value.value
    }
  }
}

resource "bizflycloud_cloud_database_instance" "this" {
  count = var.create ? 1 : 0

  name = var.name

  datastore = {
    type       = local.datastore_type
    name       = local.datastore_name
    version_id = local.datastore_version_id
  }

  configuration_group = local.use_configuration ? {
    id                = try(bizflycloud_cloud_database_configuration.this[0].id, var.configuration_id)
    apply_immediately = true
  } : null

  # Network & Access
  public_access = var.is_public_access
  network_ids   = var.network_ids

  # Restore from backup
  backup_id = try(data.bizflycloud_cloud_database_backup.this[0].id, null)

  # Instance sizing
  availability_zone = var.availability_zone
  instance_type     = var.instance_type
  flavor_name       = var.flavor_name

  # Volume size
  volume_size = var.volume_size
  autoscaling = {
    enable           = var.volume_autoscale ? 1 : 0
    volume_limited   = var.volume_limited
    volume_threshold = var.volume_threshold
  }

  # Secondary Instances
  dynamic "secondaries" {
    for_each = var.secondaries
    content {
      availability_zone = secondaries.value.availability_zone
      quantity          = secondaries.value.quantity
    }
  }

  # Initial setting
  init_databases = var.init_databases
  dynamic "users" {
    for_each = local.users
    content {
      username  = try(users.value.username, users.key)
      password  = users.value.password
      databases = users.value.databases
      host      = try(users.value.host, null)
    }
  }

  # Ignore changes to datastore.id to prevent unnecessary recreates
  # The id is managed by the provider and may appear in state
  lifecycle {
    ignore_changes = [
      datastore["id"]
    ]
  }
}

data "bizflycloud_cloud_database_node" "this" {
  for_each = toset([for v in try(bizflycloud_cloud_database_instance.this[0].nodes, []) : v.id])

  id = each.value
}
