variable "name" {
  type        = string
  description = "(Required) Unique name used to identify the cache policy."
}

variable "min_ttl" {
  type        = number
  default     = null
  description = "(Optional) Minimum amount of time, in seconds, that objects should remain in the CloudFront cache before a new request is sent to the origin to check for updates. Defaults to 0."
}

variable "max_ttl" {
  type        = number
  default     = null
  description = "(Optional) Maximum amount of time, in seconds, that objects stay in the CloudFront cache before CloudFront sends another request to the origin to see if the object has been updated."
}

variable "default_ttl" {
  type        = number
  default     = null
  description = "(Optional) Amount of time, in seconds, that objects are allowed to remain in the CloudFront cache before CloudFront sends a new request to the origin server to check if the object has been updated."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Description for the cache policy."
}

variable "parameters_in_cache_key_and_forwarded_to_origin" {
  type = object({
    enable_accept_encoding_brotli = optional(bool)
    # (Optional) Flag determines whether the Accept-Encoding HTTP header is included in the cache key and in requests that CloudFront sends to the origin.
    enable_accept_encoding_gzip = optional(bool)
    # (Optional) Whether the Accept-Encoding HTTP header is included in the cache key and in requests sent to the origin by CloudFront.

    cookies_config = object({
      # (Required) Whether any cookies in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. 
      cookie_behavior = string
      # (Required) Whether any cookies in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values for cookie_behavior are none, whitelist, allExcept, and all.

      cookies = optional(list(object({
        # (Optional) Object that contains a list of cookie names.
        items = list(string)
        # (Required) List of item names, such as cookies, headers, or query strings.
      })), [])
    })

    headers_config = object({
      # (Required) Whether any HTTP headers are included in the cache key and automatically included in requests that CloudFront sends to the origin. 
      header_behavior = string
      # (Required) Whether any HTTP headers are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values for header_behavior are none and whitelist.

      headers = optional(list(object({
        # (Optional) Object contains a list of header names. 
        items = list(string)
        # (Required) List of item names, such as cookies, headers, or query strings.
      })), [])
    })

    query_strings_config = object({
      # (Required) Whether any URL query strings in viewer requests are included in the cache key. It also automatically includes these query strings in requests that CloudFront sends to the origin.
      query_string_behavior = string
      # (Required) Whether URL query strings in viewer requests are included in the cache key and automatically included in requests that CloudFront sends to the origin. Valid values for query_string_behavior are none, whitelist, allExcept, and all.

      query_strings = optional(list(object({
        # (Optional) Configuration parameter that contains a list of query string names.
        items = list(string)
        # (Required) List of item names, such as cookies, headers, or query strings.
      })), [])
    })
  })
  description = "(Required) Configuration for including HTTP headers, cookies, and URL query strings in the cache key."
}
