variable "name" {
  type        = string
  description = "(Required) Unique name for your CloudFront KeyValueStore."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Comment."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of tags to assign to the resource. If configured with provider default tags, tags with matching keys overwrite provider-level values."
}

variable "timeouts" {
  type = object({
    create = optional(string)
    # (Optional) - Time allowed to create the key value store. Defaults to 30 minutes.
  })
  default     = null
  description = "(Optional) - Resource operation timeout configuration."
}
