module "distribution" {
  source = "../resources/distribution"

  default_cache_behavior = merge(var.distribution.default_cache_behavior,
    {
      cache_policy_id            = var.distribution.default_cache_behavior.cache_policy_id != null ? var.distribution.default_cache_behavior.cache_policy_id : var.distribution.default_cache_behavior.cache_policy_custom_name != null ? module.cache_policy[var.distribution.default_cache_behavior.cache_policy_custom_name].id : null
      origin_request_policy_id   = var.distribution.default_cache_behavior.origin_request_policy_id != null ? var.distribution.default_cache_behavior.origin_request_policy_id : var.distribution.default_cache_behavior.origin_request_policy_custom_name != null ? module.origin_request_policy[var.distribution.default_cache_behavior.origin_request_policy_custom_name].id : null
      response_headers_policy_id = var.distribution.default_cache_behavior.response_headers_policy_id != null ? var.distribution.default_cache_behavior.response_headers_policy_id : var.distribution.default_cache_behavior.response_headers_policy_custom_name != null ? module.response_headers_policy[var.distribution.default_cache_behavior.response_headers_policy_custom_name].id : null

      function_association = [for function_association in var.distribution.default_cache_behavior.function_association :
        merge(function_association,
          { function_arn = function_association.function_arn != null ? function_association.function_arn : module.function[function_association.function_custom_name].arn }
        )
      ]
    }
  )

  enabled = var.distribution.enabled
  origin = [for origin in var.distribution.origin :
    merge(origin,
      {
        origin_access_control_id = origin.origin_access_control_id != null ? origin.origin_access_control_id : origin.origin_access_control_custom_name != null ? module.origin_access_control[origin.origin_access_control_custom_name].id : null

        vpc_origin_config = origin.vpc_origin_config != null ? merge(origin.vpc_origin_config,
          { vpc_origin_id = origin.vpc_origin_config.vpc_origin_id != null ? origin.vpc_origin_config.vpc_origin_id : module.vpc_origin[origin.vpc_origin_config.vpc_origin_custom_name].id }
        ) : null
      }
    )
  ]

  restrictions                    = var.distribution.restrictions
  viewer_certificate              = var.distribution.viewer_certificate
  aliases                         = lookup(var.distribution, "aliases", null)
  anycast_ip_list_id              = lookup(var.distribution, "anycast_ip_list_id", null)
  cache_tag_config                = lookup(var.distribution, "cache_tag_config", null)
  comment                         = lookup(var.distribution, "comment", null)
  continuous_deployment_policy_id = lookup(var.distribution, "continuous_deployment_policy_id", null)
  connection_function_association = lookup(var.distribution, "connection_function_association", null)
  custom_error_response           = lookup(var.distribution, "custom_error_response", null)
  default_root_object             = lookup(var.distribution, "default_root_object", null)
  http_version                    = lookup(var.distribution, "http_version", null)
  is_ipv6_enabled                 = lookup(var.distribution, "is_ipv6_enabled", null)
  logging_config                  = lookup(var.distribution, "logging_config", null)
  ordered_cache_behavior = [for cache_behavior in var.distribution.ordered_cache_behavior :
    merge(cache_behavior,
      {
        cache_policy_id            = cache_behavior.cache_policy_id != null ? cache_behavior.cache_policy_id : cache_behavior.cache_policy_custom_name != null ? module.cache_policy[cache_behavior.cache_policy_custom_name].id : null
        origin_request_policy_id   = cache_behavior.origin_request_policy_id != null ? cache_behavior.origin_request_policy_id : cache_behavior.origin_request_policy_custom_name != null ? module.origin_request_policy[cache_behavior.origin_request_policy_custom_name].id : null
        response_headers_policy_id = cache_behavior.response_headers_policy_id != null ? cache_behavior.response_headers_policy_id : cache_behavior.response_headers_policy_custom_name != null ? module.response_headers_policy[cache_behavior.response_headers_policy_custom_name].id : null

        function_association = [for function_association in cache_behavior.function_association :
          merge(function_association,
            { function_arn = function_association.function_arn != null ? function_association.function_arn : module.function[function_association.function_custom_name].arn }
          )
        ]
      }
    )
  ]

  origin_group        = lookup(var.distribution, "origin_group", null)
  price_class         = lookup(var.distribution, "price_class", null)
  staging             = lookup(var.distribution, "staging", null)
  web_acl_id          = lookup(var.distribution, "web_acl_id", null)
  retain_on_delete    = lookup(var.distribution, "retain_on_delete", null)
  wait_for_deployment = lookup(var.distribution, "wait_for_deployment", null)
  viewer_mtls_config  = lookup(var.distribution, "viewer_mtls_config", null)

  tags = lookup(var.distribution, "tags", null)
}

module "origin_access_control" {
  source = "../resources/origin_access_control"

  for_each = var.origin_access_controls

  name                              = each.value.name
  description                       = lookup(each.value, "description", null)
  origin_access_control_origin_type = each.value.origin_access_control_origin_type
  signing_behavior                  = each.value.signing_behavior
  signing_protocol                  = each.value.signing_protocol
}

module "cache_policy" {
  source = "../resources/cache_policy"

  for_each = var.cache_policies

  name                                            = each.value.name
  min_ttl                                         = lookup(each.value, "min_ttl", null)
  max_ttl                                         = lookup(each.value, "max_ttl", null)
  default_ttl                                     = lookup(each.value, "default_ttl", null)
  comment                                         = lookup(each.value, "comment", null)
  parameters_in_cache_key_and_forwarded_to_origin = each.value.parameters_in_cache_key_and_forwarded_to_origin
}

module "origin_request_policy" {
  source = "../resources/origin_request_policy"

  for_each = var.origin_request_policies

  name                 = each.value.name
  comment              = lookup(each.value, "comment", null)
  cookies_config       = each.value.cookies_config
  headers_config       = each.value.headers_config
  query_strings_config = each.value.query_strings_config
}

module "response_headers_policy" {
  source = "../resources/response_headers_policy"

  for_each = var.response_headers_policies

  name                         = each.value.name
  comment                      = lookup(each.value, "comment", null)
  cors_config                  = lookup(each.value, "cors_config", null)
  custom_headers_config        = lookup(each.value, "custom_headers_config", null)
  remove_headers_config        = lookup(each.value, "remove_headers_config", null)
  security_headers_config      = lookup(each.value, "security_headers_config", null)
  server_timing_headers_config = lookup(each.value, "server_timing_headers_config", null)
}

module "function" {
  source = "../resources/function"

  for_each = var.functions

  name                         = each.value.name
  code                         = each.value.code
  runtime                      = each.value.runtime
  comment                      = lookup(each.value, "comment", null)
  publish                      = lookup(each.value, "publish", null)
  key_value_store_associations = lookup(each.value, "key_value_store_associations", null)

  tags = lookup(each.value, "tags", null)
}

module "vpc_origin" {
  source = "../resources/vpc_origin"

  for_each = var.vpc_origins

  vpc_origin_endpoint_config = each.value.vpc_origin_endpoint_config
  timeouts                   = lookup(each.value, "timeouts", null)

  tags = lookup(each.value, "tags", null)
}

module "monitoring_subscription" {
  source = "../resources/monitoring_subscription"

  count = var.monitoring_subscription != null ? 1 : 0

  distribution_id         = var.monitoring_subscription.distribution_id != null ? var.monitoring_subscription.distribution_id : module.distribution.id
  monitoring_subscription = var.monitoring_subscription.monitoring_subscription
}
