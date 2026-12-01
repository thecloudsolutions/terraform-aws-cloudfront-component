variable "comment" {
  type        = string
  default     = null
  description = "(Optional) An optional comment about the Field Level Encryption Config."
}

variable "content_type_profile_config" {
  type = object({
    forward_when_content_type_is_unknown = bool
    # (Required) specifies what to do when an unknown content type is provided for the profile.

    content_type_profiles = object({
      # (Required) Object that contains an attribute items that contains the list of configurations for a field-level encryption content type-profile. 
      items = list(object({
        # (Required) List of item names, such as cookies, headers, or query strings.
        content_type = string
        # (Required) The content type. Valid value is application/x-www-form-urlencoded.
        format = string
        # (Required) The format. Valid value is URLEncoded.
        profile_id = optional(string)
        # (Optional) The profile ID for a field-level encryption content type-profile mapping.
      }))
    })
  })
  description = "(Required) Content Type Profile Config specifies when to forward content if a content type isn't recognized and profiles to use as by default in a request if a query argument doesn't specify a profile to use."
}

variable "query_arg_profile_config" {
  type = object({
    forward_when_query_arg_profile_is_unknown = bool
    # (Required) Flag to set if you want a request to be forwarded to the origin even if the profile specified by the field-level encryption query argument, fle-profile, is unknown.

    query_arg_profiles = optional(object({
      # (Optional) Object that contains an attribute items that contains the list ofrofiles specified for query argument-profile mapping for field-level encryption. 
      items = list(object({
        # (Required) List of item names, such as cookies, headers, or query strings.# (Required) List of item names, such as cookies, headers, or query strings.
        profile_id = string
        # (Required) ID of profile to use for field-level encryption query argument-profile mapping
        query_arg = string
        # (Required) Query argument for field-level encryption query argument-profile mapping.
      }))
    }))
  })
  description = "(Required) Query Arg Profile Config that specifies when to forward content if a profile isn't found and the profile that can be provided as a query argument in a request."
}
