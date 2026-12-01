variable "vpc_origin_endpoint_config" {
  type = object({
    arn = string
    # (Required) - The ARN of the CloudFront VPC origin endpoint configuration.
    http_port = number
    # (Required) - The HTTP port for the CloudFront VPC origin endpoint configuration.
    https_port = number
    # (Required) - The HTTPS port for the CloudFront VPC origin endpoint configuration.
    name = string
    # (Required) - The name of the CloudFront VPC origin endpoint configuration.
    origin_protocol_policy = string
    # (Required) - The origin protocol policy for the CloudFront VPC origin endpoint configuration.

    origin_ssl_protocols = list(object({
      # (Required) - A complex type that contains information about the SSL/TLS protocols that CloudFront can use when establishing an HTTPS connection with your origin.
      items = set(string)
      # (Required) - A list that contains allowed SSL/TLS protocols for this distribution.
      quantity = number
      # (Required) - The number of SSL/TLS protocols that you want to allow CloudFront to use when establishing an HTTPS connection with this origin.
    }))
  })
  description = "(Required) - The VPC origin endpoint configuration."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = " (Optional) Key-value tags for the place index. If configured with a provider default_tags configuration block present, tags with matching keys will overwrite those defined at the provider-level."
}

variable "timeouts" {
  type = object({
    create = optional(string)
    # (Optional) - Time allowed to create the VPC origin. Defaults to 15 minutes.
    update = optional(string)
    # (Optional) - Time allowed to update the VPC origin. Defaults to 15 minutes.
    delete = optional(string)
    # (Optional) - Time allowed to delete the VPC origin. Defaults to 15 minutes.
  })
  default     = null
  description = "(Optional) - Resource operation timeout configuration."
}
