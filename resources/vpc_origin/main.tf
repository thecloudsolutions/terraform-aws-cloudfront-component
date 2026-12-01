resource "aws_cloudfront_vpc_origin" "this" {
  vpc_origin_endpoint_config {
    arn                    = var.vpc_origin_endpoint_config.arn
    http_port              = var.vpc_origin_endpoint_config.http_port
    https_port             = var.vpc_origin_endpoint_config.https_port
    name                   = var.vpc_origin_endpoint_config.name
    origin_protocol_policy = var.vpc_origin_endpoint_config.origin_protocol_policy

    dynamic "origin_ssl_protocols" {
      for_each = var.vpc_origin_endpoint_config.origin_ssl_protocols
      content {
        items    = origin_ssl_protocols.value.items
        quantity = origin_ssl_protocols.value.quantity
      }
    }
  }

  tags = var.tags

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
      update = lookup(timeouts.value, "update", null)
      delete = lookup(timeouts.value, "delete", null)
    }
  }
}
