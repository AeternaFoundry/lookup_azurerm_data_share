variable "data_share_lookup" {
  description = <<EOT
Map of data_share_lookup, attributes below
Required:
    - account_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    account_id = string
    name       = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_share_lookup : (
        can(regex("^[\\w-]{2,90}$", v.name))
      )
    ])
    error_message = "DataShare name can only contain numbers, letters, - and _, and must be between 2 and 90 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.data_share_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

