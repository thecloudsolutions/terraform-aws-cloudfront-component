resource "aws_cloudfront_response_headers_policy" "this" {
  name    = var.name
  comment = var.comment

  dynamic "cors_config" {
    for_each = var.cors_config != null ? var.cors_config : []
    content {
      access_control_allow_credentials = cors_config.value.access_control_allow_credentials
      origin_override                  = cors_config.value.origin_override
      access_control_max_age_sec       = cors_config.value.access_control_max_age_sec

      access_control_allow_headers {
        items = cors_config.value.access_control_allow_headers.items
      }

      access_control_allow_methods {
        items = cors_config.value.access_control_allow_methods.items
      }

      access_control_allow_origins {
        items = cors_config.value.access_control_allow_origins.items
      }

      dynamic "access_control_expose_headers" {
        for_each = cors_config.value.access_control_expose_headers != null ? [cors_config.value.access_control_expose_headers] : []
        content {
          items = access_control_expose_headers.value.items
        }
      }
    }
  }

  dynamic "custom_headers_config" {
    for_each = var.custom_headers_config != null ? [var.custom_headers_config] : []
    content {
      dynamic "items" {
        for_each = custom_headers_config.value.items
        content {
          header   = items.value.header
          override = items.value.override
          value    = items.value.value
        }
      }
    }
  }

  dynamic "remove_headers_config" {
    for_each = var.remove_headers_config != null ? [var.remove_headers_config] : []
    content {
      dynamic "items" {
        for_each = remove_headers_config.value.items
        content {
          header = items.value.header
        }
      }
    }
  }

  dynamic "security_headers_config" {
    for_each = var.security_headers_config != null ? [var.security_headers_config] : []
    content {
      dynamic "content_security_policy" {
        for_each = security_headers_config.value.content_security_policy != null ? [security_headers_config.value.content_security_policy] : []
        content {
          content_security_policy = content_security_policy.value.content_security_policy
          override                = content_security_policy.value.override
        }
      }

      dynamic "content_type_options" {
        for_each = security_headers_config.value.content_type_options != null ? [security_headers_config.value.content_type_options] : []
        content {
          override = security_headers_config.value.content_type_options.override
        }
      }

      dynamic "frame_options" {
        for_each = security_headers_config.value.frame_options != null ? [security_headers_config.value.frame_options] : []
        content {
          frame_option = frame_options.value.frame_option
          override     = frame_options.value.override
        }
      }

      dynamic "referrer_policy" {
        for_each = security_headers_config.value.referrer_policy != null ? [security_headers_config.value.referrer_policy] : []
        content {
          referrer_policy = referrer_policy.value.referrer_policy
          override        = referrer_policy.value.override
        }
      }

      dynamic "strict_transport_security" {
        for_each = security_headers_config.value.strict_transport_security != null ? [security_headers_config.value.strict_transport_security] : []
        content {
          access_control_max_age_sec = security_headers_config.value.strict_transport_security.access_control_max_age_sec
          include_subdomains         = lookup(security_headers_config.value.strict_transport_security, "include_subdomains", null)
          override                   = security_headers_config.value.strict_transport_security.override
          preload                    = security_headers_config.value.strict_transport_security.preload
        }
      }

      dynamic "xss_protection" {
        for_each = security_headers_config.value.xss_protection != null ? [security_headers_config.value.xss_protection] : []
        content {
          mode_block = lookup(security_headers_config.value.xss_protection, "mode_block", null)
          override   = security_headers_config.value.xss_protection.override
          protection = security_headers_config.value.xss_protection.protection
          report_uri = security_headers_config.value.xss_protection.report_uri
        }
      }
    }
  }

  dynamic "server_timing_headers_config" {
    for_each = var.server_timing_headers_config != null ? [var.server_timing_headers_config] : []
    content {
      enabled       = server_timing_headers_config.value.enabled
      sampling_rate = server_timing_headers_config.value.sampling_rate
    }
  }
}
