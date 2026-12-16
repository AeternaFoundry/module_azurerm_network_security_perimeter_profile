variable "network_security_perimeter_profiles" {
  description = <<EOT
Map of network_security_perimeter_profiles, attributes below
Required:
    - name
    - network_security_perimeter_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name                          = string
    network_security_perimeter_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_security_perimeter_profiles : (
        can(regex("(^[a-zA-Z0-9]+[a-zA-Z0-9_.-]{0,78}[a-zA-Z0-9_]+$)|(^[a-zA-Z0-9]$)", v.name))
      )
    ])
    error_message = "`name` must be between 1 and 80 characters long, start with a letter or number, end with a letter, number, or underscore, and may contain only letters, numbers, underscores (_), periods (.), or hyphens (-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_security_perimeter_profiles : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_security_perimeter_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

