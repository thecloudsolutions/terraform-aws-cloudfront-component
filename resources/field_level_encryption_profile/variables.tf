variable "name" {
  type        = string
  description = "(Required) The name of the Field Level Encryption Profile."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) An optional comment about the Field Level Encryption Profile."
}

variable "encryption_entities" {
  type = object({
    items = list(object({
      # (Required) List of item names, such as cookies, headers, or query strings.
      public_key_id = string
      # (Required) The public key associated with a set of field-level encryption patterns, to be used when encrypting the fields that match the patterns.
      provider_id = string
      # (Required) The provider associated with the public key being used for encryption.

      field_patterns = object({
        # (Required) Object that contains an attribute items that contains the list of field patterns in a field-level encryption content type profile specify the fields that you want to be encrypted.
        items = list(string)
        # (Required) List of field patterns, such as JSON paths.
      })
    }))
  })
  description = "(Required) The encryption entities config block for field-level encryption profiles that contains a list of encryption entity configurations."
}
