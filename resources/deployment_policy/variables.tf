variable "enabled" {
  type        = bool
  description = "(Required) Whether this continuous deployment policy is enabled."
}

variable "staging_distribution_dns_names" {
  type = object({
    items = list(string)
    # (Required) A list of CloudFront domain names for the staging distribution.
    quantity = number
    # (Required) Number of CloudFront domain names in the staging distribution.
  })
  description = "(Required) CloudFront domain name of the staging distribution. "
}

variable "traffic_config" {
  type = object({
    type = string
    # (Required) Type of traffic configuration. Valid values are SingleWeight and SingleHeader.

    single_header_config = optional(object({
      # (Optional) Determines which HTTP requests are sent to the staging distribution. 
      header = string
      # (Required) Request header name to send to the staging distribution. The header must contain the prefix aws-cf-cd-.
      value = string
      # (Required) Request header value.
    }))

    single_weight_config = optional(object({
      # (Optional) Contains the percentage of traffic to send to the staging distribution. 
      weight = number
      # (Required) The percentage of traffic to send to a staging distribution, expressed as a decimal number between 0 and .15.

      session_stickiness_config = optional(object({
        # (Optional) Session stickiness provides the ability to define multiple requests from a single viewer as a single session. This prevents the potentially inconsistent experience of sending some of a given user's requests to the staging distribution, while others are sent to the primary distribution. Define the session duration using TTL values.
        idle_ttl = number
        # Required) The amount of time in seconds after which sessions will cease if no requests are received. Valid values are 300 - 3600 (5–60 minutes). The value must be less than or equal to maximum_ttl.
        maximum_ttl = number
        # (Required) The maximum amount of time in seconds to consider requests from the viewer as being part of the same session. Valid values are 300 - 3600 (5–60 minutes). The value must be greater than or equal to idle_ttl.
      }))
    }))
  })
  description = "(Required) Parameters for routing production traffic from primary to staging distributions."
}
