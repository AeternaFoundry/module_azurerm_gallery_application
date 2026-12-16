variable "gallery_applications" {
  description = <<EOT
Map of gallery_applications, attributes below
Required:
    - gallery_id
    - location
    - name
    - supported_os_type
Optional:
    - description
    - end_of_life_date
    - eula
    - privacy_statement_uri
    - release_note_uri
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    gallery_id            = string
    location              = string
    name                  = string
    supported_os_type     = string
    description           = optional(string)
    end_of_life_date      = optional(string)
    eula                  = optional(string)
    privacy_statement_uri = optional(string)
    release_note_uri      = optional(string)
    tags                  = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        (can(regex("^[A-Za-z0-9._-]+$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 80)
      )
    ])
    error_message = "all of: can only contain alphanumeric, full stops, dashes and underscores; must be between 1 and 80 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        can(regex("^(/[^/]+/[^/]+)+$", v.gallery_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        contains(["Linux", "Windows"], v.supported_os_type)
      )
    ])
    error_message = "must be one of: \"Linux\", \"Windows\""
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        v.eula == null || (length(v.eula) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        v.privacy_statement_uri == null || (length(v.privacy_statement_uri) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        v.release_note_uri == null || (length(v.release_note_uri) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.gallery_applications : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

