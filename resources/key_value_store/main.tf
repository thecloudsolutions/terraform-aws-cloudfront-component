resource "aws_cloudfront_key_value_store" "this" {
  name    = var.name
  comment = var.comment
  tags    = var.tags

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
    }
  }
}
