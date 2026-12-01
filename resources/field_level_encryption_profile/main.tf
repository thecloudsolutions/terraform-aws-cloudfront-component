resource "aws_cloudfront_field_level_encryption_profile" "this" {
  name    = var.name
  comment = var.comment

  encryption_entities {
    dynamic "items" {
      for_each = var.encryption_entities.items
      content {
        public_key_id = items.value.public_key_id
        provider_id   = items.value.provider_id

        field_patterns {
          items = items.value.field_patterns.items
        }
      }
    }
  }
}
