variable "chaos_studio_targets" {
  description = <<EOT
Map of chaos_studio_targets, attributes below
Required:
    - location
    - target_resource_id
    - target_type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    location           = string
    target_resource_id = string
    target_type        = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.chaos_studio_targets : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

