resource "aws_cloudfront_distribution" "this" {
  aliases                         = var.aliases
  anycast_ip_list_id              = var.anycast_ip_list_id
  comment                         = var.comment
  continuous_deployment_policy_id = var.continuous_deployment_policy_id
  default_root_object             = var.default_root_object
  enabled                         = var.enabled
  http_version                    = var.http_version
  is_ipv6_enabled                 = var.is_ipv6_enabled
  price_class                     = var.price_class
  staging                         = var.staging
  web_acl_id                      = var.web_acl_id
  retain_on_delete                = var.retain_on_delete
  wait_for_deployment             = var.wait_for_deployment

  dynamic "cache_tag_config" {
    for_each = var.cache_tag_config != null ? [var.cache_tag_config] : []
    content {
      header_name = cache_tag_config.value.header_name
    }
  }

  dynamic "connection_function_association" {
    for_each = var.connection_function_association != null ? [var.connection_function_association] : []
    content {
      id = connection_function_association.value.id
    }
  }

  default_cache_behavior {
    allowed_methods            = var.default_cache_behavior.allowed_methods
    cached_methods             = var.default_cache_behavior.cached_methods
    target_origin_id           = var.default_cache_behavior.target_origin_id
    viewer_protocol_policy     = var.default_cache_behavior.viewer_protocol_policy
    cache_policy_id            = lookup(var.default_cache_behavior, "cache_policy_id", null)
    compress                   = lookup(var.default_cache_behavior, "compress", null)
    default_ttl                = lookup(var.default_cache_behavior, "default_ttl", null)
    field_level_encryption_id  = lookup(var.default_cache_behavior, "field_level_encryption_id", null)
    max_ttl                    = lookup(var.default_cache_behavior, "max_ttl", null)
    min_ttl                    = lookup(var.default_cache_behavior, "min_ttl", null)
    origin_request_policy_id   = lookup(var.default_cache_behavior, "origin_request_policy_id", null)
    realtime_log_config_arn    = lookup(var.default_cache_behavior, "realtime_log_config_arn", null)
    response_headers_policy_id = lookup(var.default_cache_behavior, "response_headers_policy_id", null)
    smooth_streaming           = lookup(var.default_cache_behavior, "smooth_streaming", null)
    trusted_key_groups         = lookup(var.default_cache_behavior, "trusted_key_groups", null)
    trusted_signers            = lookup(var.default_cache_behavior, "trusted_signers", null)

    dynamic "forwarded_values" {
      for_each = var.default_cache_behavior.forwarded_values != null ? [var.default_cache_behavior.forwarded_values] : []
      content {
        query_string            = forwarded_values.value.query_string
        headers                 = lookup(forwarded_values.value, "headers", null)
        query_string_cache_keys = lookup(forwarded_values.value, "query_string_cache_keys", null)

        cookies {
          forward           = forwarded_values.value.cookies.forward
          whitelisted_names = lookup(forwarded_values.value.cookies, "whitelisted_names", null)
        }
      }
    }

    dynamic "lambda_function_association" {
      for_each = var.default_cache_behavior.lambda_function_association
      content {
        event_type   = lambda_function_association.value.event_type
        lambda_arn   = lambda_function_association.value.lambda_arn
        include_body = lookup(lambda_function_association.value, "include_body", null)
      }
    }

    dynamic "function_association" {
      for_each = var.default_cache_behavior.function_association
      content {
        event_type   = function_association.value.event_type
        function_arn = function_association.value.function_arn
      }
    }

    dynamic "grpc_config" {
      for_each = var.default_cache_behavior.grpc_config != null ? [var.default_cache_behavior.grpc_config] : []
      content {
        enabled = grpc_config.value.enabled
      }
    }
  }

  restrictions {
    geo_restriction {
      locations        = var.restrictions.geo_restriction.locations
      restriction_type = var.restrictions.geo_restriction.restriction_type
    }
  }

  viewer_certificate {
    acm_certificate_arn            = lookup(var.viewer_certificate, "acm_certificate_arn", null)
    cloudfront_default_certificate = lookup(var.viewer_certificate, "cloudfront_default_certificate", null)
    iam_certificate_id             = lookup(var.viewer_certificate, "iam_certificate_id", null)
    minimum_protocol_version       = lookup(var.viewer_certificate, "minimum_protocol_version", null)
    ssl_support_method             = lookup(var.viewer_certificate, "ssl_support_method", null)
  }

  dynamic "custom_error_response" {
    for_each = var.custom_error_response
    content {
      error_code            = custom_error_response.value.error_code
      error_caching_min_ttl = lookup(custom_error_response.value, "error_caching_min_ttl", null)
      response_code         = lookup(custom_error_response.value, "response_code", null)
      response_page_path    = lookup(custom_error_response.value, "response_page_path", null)
    }
  }

  dynamic "logging_config" {
    for_each = var.logging_config != null ? [var.logging_config] : []
    content {
      bucket          = lookup(logging_config.value, "bucket", null)
      include_cookies = lookup(logging_config.value, "include_cookies", null)
      prefix          = lookup(logging_config.value, "prefix", null)
    }
  }

  dynamic "ordered_cache_behavior" {
    for_each = var.ordered_cache_behavior
    content {
      allowed_methods            = ordered_cache_behavior.value.allowed_methods
      cached_methods             = ordered_cache_behavior.value.cached_methods
      path_pattern               = ordered_cache_behavior.value.path_pattern
      target_origin_id           = ordered_cache_behavior.value.target_origin_id
      viewer_protocol_policy     = ordered_cache_behavior.value.viewer_protocol_policy
      cache_policy_id            = lookup(ordered_cache_behavior.value, "cache_policy_id", null)
      compress                   = lookup(ordered_cache_behavior.value, "compress", null)
      default_ttl                = lookup(ordered_cache_behavior.value, "default_ttl", null)
      field_level_encryption_id  = lookup(ordered_cache_behavior.value, "field_level_encryption_id", null)
      max_ttl                    = lookup(ordered_cache_behavior.value, "max_ttl", null)
      min_ttl                    = lookup(ordered_cache_behavior.value, "min_ttl", null)
      origin_request_policy_id   = lookup(ordered_cache_behavior.value, "origin_request_policy_id", null)
      realtime_log_config_arn    = lookup(ordered_cache_behavior.value, "realtime_log_config_arn", null)
      response_headers_policy_id = lookup(ordered_cache_behavior.value, "response_headers_policy_id", null)
      smooth_streaming           = lookup(ordered_cache_behavior.value, "smooth_streaming", null)
      trusted_key_groups         = lookup(ordered_cache_behavior.value, "trusted_key_groups", null)
      trusted_signers            = lookup(ordered_cache_behavior.value, "trusted_signers", null)

      dynamic "forwarded_values" {
        for_each = ordered_cache_behavior.value.forwarded_values != null ? [ordered_cache_behavior.value.forwarded_values] : []
        content {
          query_string            = forwarded_values.value.query_string
          headers                 = lookup(forwarded_values.value, "headers", null)
          query_string_cache_keys = lookup(forwarded_values.value, "query_string_cache_keys", null)

          cookies {
            forward           = forwarded_values.value.cookies.forward
            whitelisted_names = lookup(forwarded_values.value.cookies, "whitelisted_names", null)
          }
        }
      }

      dynamic "lambda_function_association" {
        for_each = ordered_cache_behavior.value.lambda_function_association
        content {
          event_type   = lambda_function_association.value.event_type
          lambda_arn   = lambda_function_association.value.lambda_arn
          include_body = lookup(lambda_function_association.value, "include_body", null)
        }
      }

      dynamic "function_association" {
        for_each = ordered_cache_behavior.value.function_association
        content {
          event_type   = function_association.value.event_type
          function_arn = function_association.value.function_arn
        }
      }

      dynamic "grpc_config" {
        for_each = ordered_cache_behavior.value.grpc_config != null ? [ordered_cache_behavior.value.grpc_config] : []
        content {
          enabled = grpc_config.value.enabled
        }
      }
    }
  }

  dynamic "origin" {
    for_each = var.origin
    content {
      domain_name                 = origin.value.domain_name
      origin_id                   = origin.value.origin_id
      connection_attempts         = lookup(origin.value, "connection_attempts", null)
      connection_timeout          = lookup(origin.value, "connection_timeout", null)
      origin_access_control_id    = lookup(origin.value, "origin_access_control_id", null)
      origin_path                 = lookup(origin.value, "origin_path", null)
      response_completion_timeout = lookup(origin.value, "response_completion_timeout", null)

      dynamic "custom_origin_config" {
        for_each = origin.value.custom_origin_config != null ? [origin.value.custom_origin_config] : []
        content {
          http_port                = custom_origin_config.value.http_port
          https_port               = custom_origin_config.value.https_port
          origin_protocol_policy   = custom_origin_config.value.origin_protocol_policy
          origin_ssl_protocols     = custom_origin_config.value.origin_ssl_protocols
          ip_address_type          = lookup(custom_origin_config.value, "ip_address_type", null)
          origin_keepalive_timeout = lookup(custom_origin_config.value, "origin_keepalive_timeout", null)
          origin_read_timeout      = lookup(custom_origin_config.value, "origin_read_timeout", null)

          dynamic "origin_mtls_config" {
            for_each = custom_origin_config.value.origin_mtls_config != null ? [custom_origin_config.value.origin_mtls_config] : []
            content {
              client_certificate_arn = origin_mtls_config.value.client_certificate_arn
            }
          }
        }
      }

      dynamic "custom_header" {
        for_each = origin.value.custom_header
        content {
          name  = custom_header.value.name
          value = custom_header.value.value
        }
      }

      dynamic "origin_shield" {
        for_each = origin.value.origin_shield != null ? [origin.value.origin_shield] : []
        content {
          enabled              = origin_shield.value.enabled
          origin_shield_region = lookup(origin_shield.value, "origin_shield_region", null)
        }
      }

      dynamic "s3_origin_config" {
        for_each = origin.value.s3_origin_config != null ? [origin.value.s3_origin_config] : []
        content {
          origin_access_identity = s3_origin_config.value.origin_access_identity
        }
      }

      dynamic "vpc_origin_config" {
        for_each = origin.value.vpc_origin_config != null ? [origin.value.vpc_origin_config] : []
        content {
          vpc_origin_id            = vpc_origin_config.value.vpc_origin_id
          origin_keepalive_timeout = lookup(vpc_origin_config.value, "origin_keepalive_timeout", null)
          origin_read_timeout      = lookup(vpc_origin_config.value, "origin_read_timeout", null)
          owner_account_id         = lookup(vpc_origin_config.value, "owner_account_id", null)
        }
      }
    }
  }

  dynamic "viewer_mtls_config" {
    for_each = var.viewer_mtls_config != null ? [var.viewer_mtls_config] : []
    content {
      mode = lookup(viewer_mtls_config.value, "mode", null)

      dynamic "trust_store_config" {
        for_each = viewer_mtls_config.value.trust_store_config != null ? [viewer_mtls_config.value.trust_store_config] : []
        content {
          advertise_trust_store_ca_names = lookup(trust_store_config.value, "advertise_trust_store_ca_names", null)
          ignore_certificate_expiry      = lookup(trust_store_config.value, "ignore_certificate_expiry", null)
          trust_store_id                 = trust_store_config.value.trust_store_id
        }
      }
    }
  }

  dynamic "origin_group" {
    for_each = var.origin_group
    content {
      origin_id = origin_group.value.origin_id

      failover_criteria {
        status_codes = origin_group.value.failover_criteria.status_codes
      }

      dynamic "member" {
        for_each = origin_group.value.member
        content {
          origin_id = member.value.origin_id
        }
      }
    }
  }

  tags = var.tags
}
