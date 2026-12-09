variable "automation_runtime_environment_packages" {
  description = <<EOT
Map of automation_runtime_environment_packages, attributes below
Required:
    - automation_runtime_environment_id
    - content_uri
    - name
Optional:
    - content_version
    - hash_algorithm
    - hash_value
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    automation_runtime_environment_id = string
    content_uri                       = string
    name                              = string
    content_version                   = optional(string)
    hash_algorithm                    = optional(string)
    hash_value                        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environment_packages : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environment_packages : (
        v.content_version == null || (can(regex("^[0-9]+\\.[0-9]+(\\.[0-9]+){0,2}$", v.content_version)))
      )
    ])
    error_message = "The `content_version` must be with 2 to 4 segments (e.g. `1.0`, `1.0.0`, or `1.0.0.0`)."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environment_packages : (
        v.hash_algorithm == null || (length(v.hash_algorithm) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_runtime_environment_packages : (
        v.hash_value == null || (length(v.hash_value) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

