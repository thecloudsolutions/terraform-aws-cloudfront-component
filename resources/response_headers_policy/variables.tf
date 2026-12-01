variable "name" {
  type        = string
  description = "(Required) A unique name to identify the response headers policy."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) A comment to describe the response headers policy. The comment cannot be longer than 128 characters."
}

variable "cors_config" {
  type = list(object({
    access_control_allow_credentials = bool
    # (Required) A Boolean value that CloudFront uses as the value for the Access-Control-Allow-Credentials HTTP response header.

    access_control_allow_headers = object({
      # (Required) Object that contains an attribute items that contains a list of HTTP header names that CloudFront includes as values for the Access-Control-Allow-Headers HTTP response header.
      items = list(string)
      # (Required) List of item names, such as cookies, headers, or query strings.
    })

    access_control_allow_methods = object({
      # (Required) Object that contains an attribute items that contains a list of HTTP methods that CloudFront includes as values for the Access-Control-Allow-Methods HTTP response header. Valid values: GET | POST | OPTIONS | PUT | DELETE | HEAD | ALL
      items = list(string)
      # (Required) List of item names, such as cookies, headers, or query strings.
    })

    access_control_allow_origins = object({
      # (Required) Object that contains an attribute items that contains a list of origins that CloudFront can use as the value for the Access-Control-Allow-Origin HTTP response header.
      items = list(string)
      # (Required) List of item names, such as cookies, headers, or query strings.
    })

    access_control_expose_headers = optional(object({
      # (Optional) Object that contains an attribute items that contains a list of HTTP headers that CloudFront includes as values for the Access-Control-Expose-Headers HTTP response header.
      items = list(string)
      # (Required) List of item names, such as cookies, headers, or query strings.
    }))

    access_control_max_age_sec = optional(number)
    # (Optional) A number that CloudFront uses as the value for the Access-Control-Max-Age HTTP response header.
    origin_override = bool
    # (Required) A Boolean value that determines how CloudFront behaves for the HTTP response header.
  }))
  default     = null
  description = "(Optional) A configuration for a set of HTTP response headers that are used for Cross-Origin Resource Sharing (CORS)."
}

variable "custom_headers_config" {
  type = object({
    items = list(object({
      # (Required) List of item names, such as cookies, headers, or query strings.
      header = string
      # (Required) The HTTP response header name.
      override = bool
      # (Required) Whether CloudFront overrides a response header with the same name received from the origin with the header specifies here.
      value = string
      # (Required) The value for the HTTP response header.
    }))
  })
  default     = null
  description = "(Optional) Object that contains an attribute items that contains a list of custom headers."
}

variable "remove_headers_config" {
  type = object({
    items = list(object({
      # (Required) Object that contains an attribute items that contains a list of HTTP header names that CloudFront removes from the HTTP response.
      header = string
      # (Required) The HTTP header name.
    }))
  })
  default     = null
  description = "(Optional) A configuration for a set of HTTP headers to remove from the HTTP response. Object that contains an attribute items that contains a list of headers."
}

variable "security_headers_config" {
  type = object({
    content_security_policy = optional(object({
      # (Optional) The policy directives and their values that CloudFront includes as values for the Content-Security-Policy HTTP response header. 
      content_security_policy = string
      # (Required) The policy directives and their values that CloudFront includes as values for the Content-Security-Policy HTTP response header.
      override = bool
      # (Required) Whether CloudFront overrides the Content-Security-Policy HTTP response header received from the origin with the one specified in this response headers policy.
    }))

    content_type_options = optional(object({
      # (Optional) Determines whether CloudFront includes the X-Content-Type-Options HTTP response header with its value set to nosniff.
      override = bool
      # (Required) Whether CloudFront overrides the X-Content-Type-Options HTTP response header received from the origin with the one specified in this response headers policy.
    }))

    frame_options = optional(object({
      # (Optional) Determines whether CloudFront includes the X-Frame-Options HTTP response header and the header’s value.
      frame_option = string
      # (Required) The value of the X-Frame-Options HTTP response header. Valid values: DENY | SAMEORIGIN
      override = bool
      # (Required) Whether CloudFront overrides the X-Frame-Options HTTP response header received from the origin with the one specified in this response headers policy.
    }))

    referrer_policy = optional(object({
      # (Optional) Determines whether CloudFront includes the Referrer-Policy HTTP response header and the header’s value.
      referrer_policy = string
      # (Required) The value of the Referrer-Policy HTTP response header. Valid Values: no-referrer | no-referrer-when-downgrade | origin | origin-when-cross-origin | same-origin | strict-origin | strict-origin-when-cross-origin | unsafe-url
      override = bool
      # (Required) Whether CloudFront overrides the Referrer-Policy HTTP response header received from the origin with the one specified in this response headers policy.
    }))

    strict_transport_security = optional(object({
      # (Optional) Determines whether CloudFront includes the Strict-Transport-Security HTTP response header and the header’s value.
      access_control_max_age_sec = number
      # (Required) A number that CloudFront uses as the value for the max-age directive in the Strict-Transport-Security HTTP response header.
      include_subdomains = optional(bool)
      # (Optional) Whether CloudFront includes the includeSubDomains directive in the Strict-Transport-Security HTTP response header.
      override = bool
      # (Required) Whether CloudFront overrides the Strict-Transport-Security HTTP response header received from the origin with the one specified in this response headers policy.
      preload = optional(bool)
      # (Optional) Whether CloudFront includes the preload directive in the Strict-Transport-Security HTTP response header.
    }))

    xss_protection = optional(object({
      # (Optional) Determine whether CloudFront includes the X-XSS-Protection HTTP response header and the header’s value.
      mode_block = optional(bool)
      # (Optional) Whether CloudFront includes the mode=block directive in the X-XSS-Protection header.
      override = bool
      # (Required) Whether CloudFront overrides the X-XSS-Protection HTTP response header received from the origin with the one specified in this response headers policy.
      protection = bool
      # (Required) A Boolean value that determines the value of the X-XSS-Protection HTTP response header. When this setting is true, the value of the X-XSS-Protection header is 1. When this setting is false, the value of the X-XSS-Protection header is 0.
      report_uri = optional(string)
      # (Optional) A reporting URI, which CloudFront uses as the value of the report directive in the X-XSS-Protection header. You cannot specify a report_uri when mode_block is true.
    }))
  })
  default     = null
  description = "(Optional) A configuration for a set of security-related HTTP response headers. "
}

variable "server_timing_headers_config" {
  type = object({
    enabled = bool
    # (Required) A Whether CloudFront adds the Server-Timing header to HTTP responses that it sends in response to requests that match a cache behavior that's associated with this response headers policy.
    sampling_rate = number
    # (Required) A number 0–100 (inclusive) that specifies the percentage of responses that you want CloudFront to add the Server-Timing header to. Valid range: Minimum value of 0.0. Maximum value of 100.0.
  })
  default     = null
  description = "(Optional) A configuration for enabling the Server-Timing header in HTTP responses sent from CloudFront."
}
