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
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

