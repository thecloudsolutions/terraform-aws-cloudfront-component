variable "comment" {
  type        = string
  default     = null
  description = "(Optional) A comment to describe the key group."
}

variable "items" {
  type        = list(string)
  description = "(Required) A list of the identifiers of the public keys in the key group."
}

variable "name" {
  type        = string
  description = "(Required) A name to identify the key group."
}
