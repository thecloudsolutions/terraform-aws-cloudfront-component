variable "name" {
  type        = string
  description = "(Required) Unique name to identify the origin request policy."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Comment to describe the origin request policy."
}

variable "cookies_config" {
  type = object({
    cookie_behavior = string
    # (Required) Determines whether any cookies in viewer requests are included in the origin request key and automatically included in requests that CloudFront sends to the origin. Valid values are none, whitelist, all, allExcept. cookies - (Optional) Object that contains a list of cookie names.

    cookies = optional(object({
      # (Optional) Object that contains a list of cookie names.
      items = list(string)
      # (Required) List of item names (cookies, headers, or query strings).
    }))
  })
  description = "(Required) Object that determines whether any cookies in viewer requests (and if so, which cookies) are included in the origin request key and automatically included in requests that CloudFront sends to the origin."
}

variable "headers_config" {
  type = object({
    header_behavior = string
    # (Required) Determines whether any HTTP headers are included in the origin request key. Valid values are none, whitelist, allViewer, allViewerAndWhitelistCloudFront, allExcept.

    headers = optional(object({
      # (Optional) Object that contains a list of header names.
      items = list(string)
      # (Required) List of header names.
    }))
  })
  description = "(Required) Object that determines whether any HTTP headers (and if so, which headers) are included in the origin request key and automatically included in requests that CloudFront sends to the origin."
}

variable "query_strings_config" {
  type = object({
    query_string_behavior = string
    # (Required) Determines whether any URL query strings are included in the origin request key. Valid values are none, whitelist, all, allExcept.

    query_strings = optional(object({
      # (Optional) Object that contains a list of query string names.
      items = list(string)
      # (Required) List of query string names.
    }))
  })
  description = "(Required) Object that determines whether any URL query strings in viewer requests (and if so, which query strings) are included in the origin request key and automatically included in requests that CloudFront sends to the origin."
}
