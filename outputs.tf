output "engine_version_id" {
  value = local.datastore_version_id
}

output "configuration_id" {
  value = try(bizflycloud_cloud_database_configuration.this[0].id, null)
}

output "datastore_id" {
  value = local.datastore_id
}

output "instance_id" {
  value = try(bizflycloud_cloud_database_instance.this[0].id, null)
}

output "datastore" {
  value = {
    id         = local.datastore_id
    type       = local.datastore_type
    name       = local.datastore_name
    version_id = local.datastore_version_id
  }
}

output "configuration" {
  value = try(bizflycloud_cloud_database_configuration.this[0], {})
}

output "nodes" {
  value = try(values(data.bizflycloud_cloud_database_node.this), [])
}

# output "instance" {
#   value = nonsensitive(jsonencode(try(bizflycloud_cloud_database_instance.this[0], {})))
# }

output "dns" {
  value = {
    private = one(compact(concat([try(bizflycloud_cloud_database_instance.this[0].dns.private)], [for k, v in data.bizflycloud_cloud_database_node.this : v.dns.private if v.role == "primary"])))
    public  = one(compact(concat([try(bizflycloud_cloud_database_instance.this[0].dns.public)], [for k, v in data.bizflycloud_cloud_database_node.this : v.dns.public if v.role == "primary"])))
    srv     = one(compact(concat([try(bizflycloud_cloud_database_instance.this[0].dns.srv)], [for k, v in data.bizflycloud_cloud_database_node.this : v.dns.srv if v.role == "primary"])))
  }
}
