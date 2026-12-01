variable "cloudfront_map" {
  type = map(object({
    distribution = object({
      aliases            = optional(set(string))
      anycast_ip_list_id = optional(string)
      cache_tag_config = optional(object({
        header_name = string
      }))
      comment                         = optional(string)
      continuous_deployment_policy_id = optional(string)
      connection_function_association = optional(object({
        id = string
      }))

      custom_error_response = optional(set(object({
        error_code            = number
        error_caching_min_ttl = optional(number)
        response_code         = optional(number)
        response_page_path    = optional(string)
      })), [])

      default_cache_behavior = object({
        allowed_methods          = set(string)
        cached_methods           = set(string)
        cache_policy_id          = optional(string)
        cache_policy_custom_name = optional(string)
        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.
        compress                  = optional(bool)
        default_ttl               = optional(number)
        field_level_encryption_id = optional(string)

        forwarded_values = optional(object({
          cookies = object({
            forward           = string
            whitelisted_names = optional(set(string))
          })

          headers                 = optional(set(string))
          query_string            = bool
          query_string_cache_keys = optional(list(string))
        }))

        lambda_function_association = optional(set(object({
          event_type   = string
          lambda_arn   = string
          include_body = optional(bool)
        })), [])

        function_association = optional(set(object({
          event_type           = string
          function_arn         = optional(string)
          function_custom_name = optional(string)
          # (Optional) Key in functions. Used when function_arn is omitted.
        })), [])

        max_ttl                           = optional(number)
        min_ttl                           = optional(number)
        origin_request_policy_id          = optional(string)
        origin_request_policy_custom_name = optional(string)
        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.
        realtime_log_config_arn             = optional(string)
        response_headers_policy_id          = optional(string)
        response_headers_policy_custom_name = optional(string)
        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.
        smooth_streaming       = optional(bool)
        target_origin_id       = string
        trusted_key_groups     = optional(set(string))
        trusted_signers        = optional(set(string))
        viewer_protocol_policy = string

        grpc_config = optional(object({
          enabled = bool
        }))
      })

      default_root_object = optional(string)
      enabled             = bool
      http_version        = optional(string)
      is_ipv6_enabled     = optional(bool)

      logging_config = optional(object({
        bucket          = optional(string)
        include_cookies = optional(bool)
        prefix          = optional(string)
      }))

      ordered_cache_behavior = optional(list(object({
        allowed_methods          = set(string)
        cached_methods           = set(string)
        cache_policy_id          = optional(string)
        cache_policy_custom_name = optional(string)
        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.
        compress                  = optional(bool)
        default_ttl               = optional(number)
        field_level_encryption_id = optional(string)

        forwarded_values = optional(object({
          cookies = object({
            forward           = string
            whitelisted_names = optional(set(string))
          })

          headers                 = optional(set(string))
          query_string            = bool
          query_string_cache_keys = optional(list(string))
        }))

        lambda_function_association = optional(set(object({
          event_type   = string
          lambda_arn   = string
          include_body = optional(bool)
        })), [])

        function_association = optional(set(object({
          event_type           = string
          function_arn         = optional(string)
          function_custom_name = optional(string)
          # (Optional) Key in functions. Used when function_arn is omitted.
        })), [])

        max_ttl                           = optional(number)
        min_ttl                           = optional(number)
        origin_request_policy_id          = optional(string)
        origin_request_policy_custom_name = optional(string)
        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.
        path_pattern                        = string
        realtime_log_config_arn             = optional(string)
        response_headers_policy_id          = optional(string)
        response_headers_policy_custom_name = optional(string)
        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.
        smooth_streaming       = optional(bool)
        target_origin_id       = string
        trusted_key_groups     = optional(set(string))
        trusted_signers        = optional(set(string))
        viewer_protocol_policy = string

        grpc_config = optional(object({
          enabled = bool
        }))
      })), [])

      origin = set(object({
        connection_attempts = optional(number)
        connection_timeout  = optional(number)

        custom_origin_config = optional(object({
          http_port                = number
          https_port               = number
          ip_address_type          = optional(string)
          origin_protocol_policy   = string
          origin_ssl_protocols     = set(string)
          origin_keepalive_timeout = optional(number)
          origin_read_timeout      = optional(number)
          origin_mtls_config = optional(object({
            client_certificate_arn = string
          }))
        }))

        domain_name = string

        custom_header = optional(set(object({
          name  = string
          value = string
        })), [])

        origin_access_control_id          = optional(string)
        origin_access_control_custom_name = optional(string)
        # (Optional) Key in origin_access_controls. Used when origin_access_control_id is omitted.
        origin_id                   = string
        origin_path                 = optional(string)
        response_completion_timeout = optional(number)

        origin_shield = optional(object({
          enabled              = bool
          origin_shield_region = optional(string)
        }))

        s3_origin_config = optional(object({
          origin_access_identity = string
        }))

        vpc_origin_config = optional(object({
          origin_keepalive_timeout = optional(number)
          origin_read_timeout      = optional(number)
          owner_account_id         = optional(string)
          vpc_origin_id            = optional(string)
          vpc_origin_custom_name   = optional(string)
          # (Optional) Key in vpc_origins. Used when vpc_origin_id is omitted.
        }))
      }))

      origin_group = optional(set(object({
        origin_id = string

        failover_criteria = object({
          status_codes = set(number)
        })

        member = list(object({
          origin_id = string
        }))
      })), [])

      price_class = optional(string)

      restrictions = object({
        geo_restriction = object({
          locations        = set(string)
          restriction_type = string
        })
      })

      staging = optional(bool)
      tags    = optional(map(string))

      viewer_certificate = object({
        acm_certificate_arn            = optional(string)
        cloudfront_default_certificate = optional(bool)
        iam_certificate_id             = optional(string)
        minimum_protocol_version       = optional(string)
        ssl_support_method             = optional(string)
      })

      viewer_mtls_config = optional(object({
        mode = optional(string)
        trust_store_config = optional(object({
          advertise_trust_store_ca_names = optional(bool)
          ignore_certificate_expiry      = optional(bool)
          trust_store_id                 = string
        }))
      }))

      web_acl_id          = optional(string)
      retain_on_delete    = optional(bool)
      wait_for_deployment = optional(bool)
    })

    origin_access_controls = optional(map(object({
      name                              = string
      description                       = optional(string)
      origin_access_control_origin_type = string
      signing_behavior                  = string
      signing_protocol                  = string
    })), {})

    cache_policies = optional(map(object({
      name        = string
      min_ttl     = optional(number)
      max_ttl     = optional(number)
      default_ttl = optional(number)
      comment     = optional(string)

      parameters_in_cache_key_and_forwarded_to_origin = object({
        enable_accept_encoding_brotli = optional(bool)
        enable_accept_encoding_gzip   = optional(bool)

        cookies_config = object({
          cookie_behavior = string
          cookies = optional(list(object({
            items = list(string)
          })), [])
        })

        headers_config = object({
          header_behavior = string
          headers = optional(list(object({
            items = list(string)
          })), [])
        })

        query_strings_config = object({
          query_string_behavior = string
          query_strings = optional(list(object({
            items = list(string)
          })), [])
        })
      })
    })), {})

    origin_request_policies = optional(map(object({
      name    = string
      comment = optional(string)

      cookies_config = object({
        cookie_behavior = string
        cookies = optional(object({
          items = list(string)
        }))
      })

      headers_config = object({
        header_behavior = string
        headers = optional(object({
          items = list(string)
        }))
      })

      query_strings_config = object({
        query_string_behavior = string
        query_strings = optional(object({
          items = list(string)
        }))
      })
    })), {})

    response_headers_policies = optional(map(object({
      name    = string
      comment = optional(string)

      cors_config = optional(list(object({
        access_control_allow_credentials = bool
        access_control_allow_headers = object({
          items = list(string)
        })
        access_control_allow_methods = object({
          items = list(string)
        })
        access_control_allow_origins = object({
          items = list(string)
        })
        access_control_expose_headers = optional(object({
          items = list(string)
        }))
        access_control_max_age_sec = optional(number)
        origin_override            = bool
      })))

      custom_headers_config = optional(object({
        items = list(object({
          header   = string
          override = bool
          value    = string
        }))
      }))

      remove_headers_config = optional(object({
        items = list(object({
          header = string
        }))
      }))

      security_headers_config = optional(object({
        content_security_policy = optional(object({
          content_security_policy = string
          override                = bool
        }))
        content_type_options = optional(object({
          override = bool
        }))
        frame_options = optional(object({
          frame_option = string
          override     = bool
        }))
        referrer_policy = optional(object({
          referrer_policy = string
          override        = bool
        }))
        strict_transport_security = optional(object({
          access_control_max_age_sec = number
          include_subdomains         = optional(bool)
          override                   = bool
          preload                    = optional(bool)
        }))
        xss_protection = optional(object({
          mode_block = optional(bool)
          override   = bool
          protection = bool
          report_uri = optional(string)
        }))
      }))

      server_timing_headers_config = optional(object({
        enabled       = bool
        sampling_rate = number
      }))
    })), {})

    functions = optional(map(object({
      name                         = string
      code                         = string
      runtime                      = string
      comment                      = optional(string)
      publish                      = optional(bool)
      key_value_store_associations = optional(set(string))
      tags                         = optional(map(string))
    })), {})

    vpc_origins = optional(map(object({
      vpc_origin_endpoint_config = object({
        arn                    = string
        http_port              = number
        https_port             = number
        name                   = string
        origin_protocol_policy = string
        origin_ssl_protocols = list(object({
          items    = set(string)
          quantity = number
        }))
      })
      tags = optional(map(string))
      timeouts = optional(object({
        create = optional(string)
        update = optional(string)
        delete = optional(string)
      }))
    })), {})

    monitoring_subscription = optional(object({
      distribution_id = optional(string)
      # (Optional) Defaults to the distribution in this entry.
      monitoring_subscription = object({
        realtime_metrics_subscription_config = object({
          realtime_metrics_subscription_status = string
        })
      })
    }))
  }))

  description = "Keyed collection of cloudfront definitions"
}
