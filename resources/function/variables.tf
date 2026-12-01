variable "name" {
  type        = string
  description = "(Required) Unique name for your CloudFront Function."
}

variable "code" {
  type        = string
  description = "(Required) Source code of the function."
}

variable "runtime" {
  type        = string
  description = "(Required) Identifier of the function's runtime. Valid values are cloudfront-js-1.0 and cloudfront-js-2.0."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) Comment."
}

variable "publish" {
  type        = bool
  default     = null
  description = "(Optional) Whether to publish creation/change as Live CloudFront Function Version. Defaults to true."
}

variable "key_value_store_associations" {
  type        = set(string)
  default     = null
  description = "(Optional) List of aws_cloudfront_key_value_store ARNs to be associated to the function. AWS limits associations to on key value store per function."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of tags to assign to the resource. If configured with provider default tags, tags with matching keys overwrite provider-level values."
}
