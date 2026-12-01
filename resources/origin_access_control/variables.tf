variable "name" {
  type        = string
  description = "(Required) A name that identifies the Origin Access Control."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) The description of the Origin Access Control. Defaults to 'Managed by Terraform' if omitted."
}

variable "origin_access_control_origin_type" {
  type        = string
  description = "(Required) The type of origin that this Origin Access Control is for. Valid values are lambda, mediapackagev2, mediastore, and s3."
}

variable "signing_behavior" {
  type        = string
  description = "(Required) Specifies which requests CloudFront signs. Specify always for the most common use case. Allowed values: always, never, and no-override."
}

variable "signing_protocol" {
  type        = string
  description = "(Required) Determines how CloudFront signs (authenticates) requests. The only valid value is sigv4."
}
