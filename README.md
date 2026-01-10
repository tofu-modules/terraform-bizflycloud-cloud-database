# BizflyCloud Cloud Database module

This module help create a Cloud Database instance on BizflyCloud 

## Usage

```hcl
module "a_database" {
  source  = "tofu-modules/cloud-database/bizflycloud"
  version = "~>0.1.0"

  name      = "your-redis"
  backup_id = null

  engine         = "Redis"
  engine_version = "7.4.0"

  flavor_name       = "2c_4g"
  instance_type     = "premium"
  availability_zone = "HN1"
  volume_size       = 80
  volume_autoscale  = false
  volume_limited    = 260
  volume_threshold  = 80

  is_public_access = false
  network_ids      = ["your-vpc-id"]

  parameters = [
    # Performance settings
    {
      name  = "maxclients"
      value = "10000" # Maximum number of connected clients
    },
    # Memory management
    {
      name  = "maxmemory-policy"
      value = "allkeys-lru" # evict least recently used keys when memory limit is reached
    },
    # Persistence settings
    {
      name  = "save"
      value = "900 1 300 10 60 10000" # Save to disk: after 900 sec if at least 1 key changed, etc.
    },
    {
      name  = "timeout"
      value = "300" # Close connection after 300 seconds of inactivity
    },
    {
      name  = "tcp-keepalive"
      value = "300" # Send TCP keepalive every 300 seconds
    },
    # Slow log settings
    {
      name  = "slowlog-log-slower-than"
      value = "10000" # Log commands that take longer than 10000 microseconds
    },
    {
      name  = "slowlog-max-len"
      value = "128" # Maximum number of slowlog entries
    },
  ]
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~>1.10 |
| <a name="requirement_bizflycloud"></a> [bizflycloud](#requirement\_bizflycloud) | ~>0.3.5 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_bizflycloud"></a> [bizflycloud](#provider\_bizflycloud) | ~>0.3.5 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [bizflycloud_cloud_database_configuration.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/cloud_database_configuration) | resource |
| [bizflycloud_cloud_database_instance.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/resources/cloud_database_instance) | resource |
| [bizflycloud_cloud_database_backup.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/data-sources/cloud_database_backup) | data source |
| [bizflycloud_cloud_database_datastore.this](https://registry.terraform.io/providers/bizflycloud/bizflycloud/latest/docs/data-sources/cloud_database_datastore) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_engine"></a> [engine](#input\_engine) | (Required) The name of Database Engine. | `string` | n/a | yes |
| <a name="input_name"></a> [name](#input\_name) | (Required) The name of Database Instance. | `string` | n/a | yes |
| <a name="input_volume_size"></a> [volume\_size](#input\_volume\_size) | (Required) The size of storage provision for this database instance, unit is Gigabytes. | `number` | n/a | yes |
| <a name="input_availability_zone"></a> [availability\_zone](#input\_availability\_zone) | (Optional) The availability zone to deploy Database Instance. | `string` | `"HN1"` | no |
| <a name="input_backup_id"></a> [backup\_id](#input\_backup\_id) | (Optional) The ID of Database Backup to restore. | `string` | `null` | no |
| <a name="input_configuration_id"></a> [configuration\_id](#input\_configuration\_id) | (Optional) The ID of existed database configuration. | `string` | `null` | no |
| <a name="input_create"></a> [create](#input\_create) | (Optional) Determines whether resources will be created (affects all resources). Default is TRUE. | `bool` | `true` | no |
| <a name="input_engine_version"></a> [engine\_version](#input\_engine\_version) | (Optional) The version of Database Engine. | `string` | `null` | no |
| <a name="input_flavor_name"></a> [flavor\_name](#input\_flavor\_name) | (Optional) The instance size of Database Instance. | `string` | `"2c_4g"` | no |
| <a name="input_init_databases"></a> [init\_databases](#input\_init\_databases) | (Optional) List database to init. | `list(string)` | `[]` | no |
| <a name="input_instance_type"></a> [instance\_type](#input\_instance\_type) | (Optional) The instance type of Database Instance. | `string` | `"premium"` | no |
| <a name="input_is_public_access"></a> [is\_public\_access](#input\_is\_public\_access) | (Optional) Allow to access from public network: true or false. | `bool` | `false` | no |
| <a name="input_network_ids"></a> [network\_ids](#input\_network\_ids) | (Optional) List ID of networks. | `list(string)` | `[]` | no |
| <a name="input_parameters"></a> [parameters](#input\_parameters) | (Optional) The parameters of Database Configuration. | <pre>list(object({<br/>    name  = string<br/>    value = any<br/>  }))</pre> | `[]` | no |
| <a name="input_secondaries"></a> [secondaries](#input\_secondaries) | (Optional) List secondary instances. | <pre>map(object({<br/>    availability_zone = string<br/>    quantity          = optional(number, 1)<br/>  }))</pre> | `{}` | no |
| <a name="input_users"></a> [users](#input\_users) | (Optional) List user to init. | <pre>map(object({<br/>    username  = optional(string)<br/>    password  = string<br/>    host      = optional(string)<br/>    databases = list(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_volume_autoscale"></a> [volume\_autoscale](#input\_volume\_autoscale) | (Optional) Enable autoscaling volume feature: true or false | `bool` | `false` | no |
| <a name="input_volume_limited"></a> [volume\_limited](#input\_volume\_limited) | (Optional) The maximum size of storage provision for this database instance, unit is Gigabytes. | `number` | `260` | no |
| <a name="input_volume_threshold"></a> [volume\_threshold](#input\_volume\_threshold) | (Optional) The threshold rate to scale volume. | `number` | `80` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_configuration"></a> [configuration](#output\_configuration) | n/a |
| <a name="output_configuration_id"></a> [configuration\_id](#output\_configuration\_id) | n/a |
| <a name="output_datastore"></a> [datastore](#output\_datastore) | n/a |
| <a name="output_datastore_id"></a> [datastore\_id](#output\_datastore\_id) | n/a |
| <a name="output_dns"></a> [dns](#output\_dns) | n/a |
| <a name="output_engine_version_id"></a> [engine\_version\_id](#output\_engine\_version\_id) | n/a |
| <a name="output_instance_id"></a> [instance\_id](#output\_instance\_id) | n/a |
| <a name="output_nodes"></a> [nodes](#output\_nodes) | n/a |
<!-- END_TF_DOCS -->

## Development

1. Install `terrform`, `tflint`, `terraform-docs` and `make`
2. Using make

```
make help
```

## Contributing

All code contributions must go through a pull request and approved by a core developer before being merged. 
This is to ensure proper review of all the code.

Fork the project, create a feature branch, and send a pull request.

If you would like to help take a look at the [list of issues](https://github.com/tofu-modules/terraform-bizflycloud-cloud-database/issues).

## License

This project is released under the MIT License.   
Copyright © 2026 [Oanh Nguyen](https://github.com/oanhnn)   
Please see [License File](https://github.com/tofu-modules/terraform-bizflycloud-cloud-database/blob/main/LICENSE) for more information.
