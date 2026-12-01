variable "aliases" {
  type        = set(string)
  default     = null
  description = "(Optional) - Extra CNAMEs (alternate domain names), if any, for this distribution."
}

variable "anycast_ip_list_id" {
  type        = string
  default     = null
  description = "(Optional) - ID of the Anycast static IP list to associate with the distribution."
}

variable "cache_tag_config" {
  type = object({
    header_name = string
    # (Required) - Name of the HTTP response header that CloudFront uses to identify cache tags.
  })
  default     = null
  description = "(Optional) - Cache tag configuration for the distribution (maximum one)."
}

variable "comment" {
  type        = string
  default     = null
  description = "(Optional) - Any comments you want to include about the distribution."
}

variable "continuous_deployment_policy_id" {
  type        = string
  default     = null
  description = "(Optional) - Identifier of a continuous deployment policy. This argument should only be set on a production distribution."
}

variable "connection_function_association" {
  type = object({
    id = string
    # (Required) - ID of the connection function to associate with the distribution.
  })
  default     = null
  description = "(Optional) - Connection function association for the distribution (maximum one)."
}

variable "custom_error_response" {
  type = set(object({
    error_code = number
    # (Required) - 4xx or 5xx HTTP status code that you want to customize.
    error_caching_min_ttl = optional(number)
    # (Optional) - Minimum amount of time you want HTTP error codes to stay in CloudFront caches before CloudFront queries your origin to see whether the object has been updated.
    response_code = optional(number)
    # (Optional) - HTTP status code that you want CloudFront to return with the custom error page to the viewer.
    response_page_path = optional(string)
    # (Optional) - Path of the custom error page (for example, /custom_404.html).
  }))
  default     = []
  description = "(Optional) - One or more custom error response elements (multiples allowed)."
}

variable "default_cache_behavior" {
  type = object({
    allowed_methods = set(string)
    # (Required) - Controls which HTTP methods CloudFront processes and forwards to your Amazon S3 bucket or your custom origin.
    cached_methods = set(string)
    # (Required) - Controls whether CloudFront caches the response to requests using the specified HTTP methods.
    cache_policy_id = optional(string)
    # (Optional) - Unique identifier of the cache policy that is attached to the cache behavior. If configuring the default_cache_behavior either cache_policy_id or forwarded_values must be set.
    compress = optional(bool)
    # (Optional) - Whether you want CloudFront to automatically compress content for web requests that include Accept-Encoding: gzip in the request header (default: false).
    default_ttl = optional(number)
    # (Optional) - Default amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request in the absence of an Cache-Control max-age or Expires header. The TTL defined in Cache Policy overrides this configuration.
    field_level_encryption_id = optional(string)
    # (Optional) - Field level encryption configuration ID.

    forwarded_values = optional(object({
      # (Optional, Deprecated use cache_policy_id or origin_request_policy_id instead) - The forwarded values configuration that specifies how CloudFront handles query strings, cookies and headers (maximum one).
      cookies = object({
        # (Required) - The forwarded values cookies that specifies how CloudFront handles cookies (maximum one).
        forward = string
        # (Required) - Whether you want CloudFront to forward cookies to the origin that is associated with this cache behavior. You can specify all, none or whitelist. If whitelist, you must include the subsequent whitelisted_names.
        whitelisted_names = optional(set(string))
        # (Optional) - If you have specified whitelist to forward, the whitelisted cookies that you want CloudFront to forward to your origin.
      })

      headers = optional(set(string))
      # (Optional) - Headers, if any, that you want CloudFront to vary upon for this cache behavior. Specify * to include all headers.
      query_string = bool
      # (Required) - Indicates whether you want CloudFront to forward query strings to the origin that is associated with this cache behavior.
      query_string_cache_keys = optional(list(string))
      # (Optional) - When specified, along with a value of true for query_string, all query strings are forwarded, however only the query string keys listed in this argument are cached. When omitted with a value of true for query_string, all query string keys are cached.
    }))

    lambda_function_association = optional(set(object({
      # (Optional) - A config block that triggers a lambda function with specific actions (maximum 4).
      event_type = string
      # (Required) - Specific event to trigger this function. Valid values: viewer-request, origin-request, viewer-response, origin-response.
      lambda_arn = string
      # (Required) - ARN of the Lambda function.
      include_body = optional(bool)
      # (Optional) - When set to true it exposes the request body to the lambda function. Defaults to false. Valid values: true, false.
    })), [])

    function_association = optional(set(object({
      # (Optional) - A config block that triggers a cloudfront function with specific actions (maximum 2).
      event_type = string
      # (Required) - Specific event to trigger this function. Valid values: viewer-request or viewer-response.
      function_arn = string
      # (Required) - ARN of the CloudFront function.
    })), [])

    max_ttl = optional(number)
    # (Optional) - Maximum amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request to your origin to determine whether the object has been updated. Only effective in the presence of Cache-Control max-age, Cache-Control s-maxage, and Expires headers. The TTL defined in Cache Policy overrides this configuration.
    min_ttl = optional(number)
    # (Optional) - Minimum amount of time that you want objects to stay in CloudFront caches before CloudFront queries your origin to see whether the object has been updated. Defaults to 0 seconds. The TTL defined in Cache Policy overrides this configuration.
    origin_request_policy_id = optional(string)
    # (Optional) - Unique identifier of the origin request policy that is attached to the behavior.
    realtime_log_config_arn = optional(string)
    # (Optional) - ARN of the real-time log configuration that is attached to this cache behavior.
    response_headers_policy_id = optional(string)
    # (Optional) - Identifier for a response headers policy.
    smooth_streaming = optional(bool)
    # (Optional) - Indicates whether you want to distribute media files in Microsoft Smooth Streaming format using the origin that is associated with this cache behavior.
    target_origin_id = string
    # (Required) - Value of ID for the origin that you want CloudFront to route requests to when a request matches the path pattern either for a cache behavior or for the default cache behavior.
    trusted_key_groups = optional(set(string))
    # (Optional) - List of key group IDs that CloudFront can use to validate signed URLs or signed cookies. See the CloudFront User Guide for more information about this feature.
    trusted_signers = optional(set(string))
    # (Optional) - List of AWS account IDs (or self) that you want to allow to create signed URLs for private content.
    viewer_protocol_policy = string
    # (Required) - Use this element to specify the protocol that users can use to access the files in the origin specified by TargetOriginId when a request matches the path pattern in PathPattern. One of allow-all, https-only, or redirect-to-https.

    grpc_config = optional(object({
      # (Optional) - A config block that sets the grpc config.
      enabled = bool
      # (Required) - Whether Grpc requests are enabled.
    }))
  })
  description = "(Required) - Default cache behavior for this distribution (maximum one). Requires either cache_policy_id (preferred) or forwarded_values (deprecated) be set."
}

variable "default_root_object" {
  type        = string
  default     = null
  description = "(Optional) - Object that you want CloudFront to return (for example, index.html) when an end user requests the root URL."
}

variable "enabled" {
  type        = bool
  description = "(Required) - Whether the distribution is enabled to accept end user requests for content."
}

variable "http_version" {
  type        = string
  default     = null
  description = "(Optional) - Maximum HTTP version to support on the distribution. Valid values are http1.1, http2, http2and3 and http3. Defaults to http2."
}

variable "is_ipv6_enabled" {
  type        = bool
  default     = null
  description = "(Optional) - Whether the IPv6 is enabled for the distribution."
}

variable "logging_config" {
  type = object({
    bucket = optional(string)
    # (Optional) - Amazon S3 bucket to store legacy access logs in, for example, myawslogbucket.s3.amazonaws.com.
    include_cookies = optional(bool)
    # (Optional) - Whether to include cookies in access logs (default: false).
    prefix = optional(string)
    # (Optional) - Prefix to the access log filenames for this distribution, for example, myprefix/.
  })
  default     = null
  description = "(Optional) - The logging configuration that controls how logs are written to your distribution (maximum one). AWS provides two versions of access logs for CloudFront: Legacy and v2. This argument configures legacy version standard logs."
}

variable "ordered_cache_behavior" {
  type = list(object({
    allowed_methods = set(string)
    # (Required) - Controls which HTTP methods CloudFront processes and forwards to your Amazon S3 bucket or your custom origin.
    cached_methods = set(string)
    # (Required) - Controls whether CloudFront caches the response to requests using the specified HTTP methods.
    cache_policy_id = optional(string)
    # (Optional) - Unique identifier of the cache policy that is attached to the cache behavior. If configuring the default_cache_behavior either cache_policy_id or forwarded_values must be set.
    compress = optional(bool)
    # (Optional) - Whether you want CloudFront to automatically compress content for web requests that include Accept-Encoding: gzip in the request header (default: false).
    default_ttl = optional(number)
    # (Optional) - Default amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request in the absence of an Cache-Control max-age or Expires header. The TTL defined in Cache Policy overrides this configuration.
    field_level_encryption_id = optional(string)
    # (Optional) - Field level encryption configuration ID.

    forwarded_values = optional(object({
      # (Optional, Deprecated use cache_policy_id or origin_request_policy_id instead) - The forwarded values configuration that specifies how CloudFront handles query strings, cookies and headers (maximum one).
      cookies = object({
        # (Required) - The forwarded values cookies that specifies how CloudFront handles cookies (maximum one).
        forward = string
        # (Required) - Whether you want CloudFront to forward cookies to the origin that is associated with this cache behavior. You can specify all, none or whitelist. If whitelist, you must include the subsequent whitelisted_names.
        whitelisted_names = optional(set(string))
        # (Optional) - If you have specified whitelist to forward, the whitelisted cookies that you want CloudFront to forward to your origin.
      })

      headers = optional(set(string))
      # (Optional) - Headers, if any, that you want CloudFront to vary upon for this cache behavior. Specify * to include all headers.
      query_string = bool
      # (Required) - Indicates whether you want CloudFront to forward query strings to the origin that is associated with this cache behavior.
      query_string_cache_keys = optional(list(string))
      # (Optional) - When specified, along with a value of true for query_string, all query strings are forwarded, however only the query string keys listed in this argument are cached. When omitted with a value of true for query_string, all query string keys are cached.
    }))

    lambda_function_association = optional(set(object({
      # (Optional) - A config block that triggers a lambda function with specific actions (maximum 4).
      event_type = string
      # (Required) - Specific event to trigger this function. Valid values: viewer-request, origin-request, viewer-response, origin-response.
      lambda_arn = string
      # (Required) - ARN of the Lambda function.
      include_body = optional(bool)
      # (Optional) - When set to true it exposes the request body to the lambda function. Defaults to false. Valid values: true, false.
    })), [])

    function_association = optional(set(object({
      # (Optional) - A config block that triggers a cloudfront function with specific actions (maximum 2).
      event_type = string
      # (Required) - Specific event to trigger this function. Valid values: viewer-request or viewer-response.
      function_arn = string
      # (Required) - ARN of the CloudFront function.
    })), [])

    max_ttl = optional(number)
    # (Optional) - Maximum amount of time (in seconds) that an object is in a CloudFront cache before CloudFront forwards another request to your origin to determine whether the object has been updated. Only effective in the presence of Cache-Control max-age, Cache-Control s-maxage, and Expires headers. The TTL defined in Cache Policy overrides this configuration.
    min_ttl = optional(number)
    # (Optional) - Minimum amount of time that you want objects to stay in CloudFront caches before CloudFront queries your origin to see whether the object has been updated. Defaults to 0 seconds. The TTL defined in Cache Policy overrides this configuration.
    origin_request_policy_id = optional(string)
    # (Optional) - Unique identifier of the origin request policy that is attached to the behavior.
    path_pattern = string
    # (Required) - Pattern (for example, images/*.jpg) that specifies which requests you want this cache behavior to apply to.
    realtime_log_config_arn = optional(string)
    # (Optional) - ARN of the real-time log configuration that is attached to this cache behavior.
    response_headers_policy_id = optional(string)
    # (Optional) - Identifier for a response headers policy.
    smooth_streaming = optional(bool)
    # (Optional) - Indicates whether you want to distribute media files in Microsoft Smooth Streaming format using the origin that is associated with this cache behavior.
    target_origin_id = string
    # (Required) - Value of ID for the origin that you want CloudFront to route requests to when a request matches the path pattern either for a cache behavior or for the default cache behavior.
    trusted_key_groups = optional(set(string))
    # (Optional) - List of key group IDs that CloudFront can use to validate signed URLs or signed cookies. See the CloudFront User Guide for more information about this feature.
    trusted_signers = optional(set(string))
    # (Optional) - List of AWS account IDs (or self) that you want to allow to create signed URLs for private content.
    viewer_protocol_policy = string
    # (Required) - Use this element to specify the protocol that users can use to access the files in the origin specified by TargetOriginId when a request matches the path pattern in PathPattern. One of allow-all, https-only, or redirect-to-https.

    grpc_config = optional(object({
      # (Optional) - A config block that sets the grpc config.
      enabled = bool
      # (Required) - Whether Grpc requests are enabled.
    }))
  }))
  default     = []
  description = "(Optional) - Ordered list of cache behaviors resource for this distribution. List from top to bottom in order of precedence. The topmost cache behavior will have precedence 0."
}

variable "origin" {
  type = set(object({
    connection_attempts = optional(number)
    # (Optional) - Number of times that CloudFront attempts to connect to the origin. Must be between 1-3. Defaults to 3.
    connection_timeout = optional(number)
    # (Optional) - Number of seconds that CloudFront waits when trying to establish a connection to the origin. Must be between 1-10. Defaults to 10.

    custom_origin_config = optional(object({
      # The CloudFront custom origin configuration information. If an S3 origin is required, use origin_access_control_id or s3_origin_config instead.
      http_port = number
      # (Required) - HTTP port the custom origin listens on.
      https_port = number
      # (Required) - HTTPS port the custom origin listens on.
      ip_address_type = optional(string)
      # (Optional) - IP address type used when connecting to the custom origin. Valid values are ipv4, ipv6, and dualstack.
      origin_protocol_policy = string
      # (Required) - Origin protocol policy to apply to your origin. One of http-only, https-only, or match-viewer.
      origin_ssl_protocols = set(string)
      # (Required) - List of SSL/TLS protocols that CloudFront can use when connecting to your origin over HTTPS. Valid values: SSLv3, TLSv1, TLSv1.1, TLSv1.2.
      origin_keepalive_timeout = optional(number)
      # (Optional) The Custom KeepAlive timeout, in seconds. By default, AWS enforces an upper limit of 60. But you can request an increase. Defaults to 5.
      origin_read_timeout = optional(number)
      # (Optional) The Custom Read timeout, in seconds. By default, AWS enforces an upper limit of 60. But you can request an increase. Defaults to 30.

      origin_mtls_config = optional(object({
        # (Optional) - Mutual TLS configuration for the custom origin (maximum one).
        client_certificate_arn = string
        # (Required) - ARN of the client certificate CloudFront presents to the origin.
      }))
    }))

    domain_name = string
    # (Required) - DNS domain name of either the S3 bucket, or web site of your custom origin.

    custom_header = optional(set(object({
      name = string
      # (Required) Name parameter that specifies header data that will be sent to the origin
      value = string
      # (Required) Value parameter that specifies header data that will be sent to the origin
    })), [])

    origin_access_control_id = optional(string)
    # (Optional) - Unique identifier of a CloudFront origin access control for this origin.
    origin_id = string
    # (Required) - Unique identifier for the origin.
    origin_path = optional(string)
    # (Optional) - Optional element that causes CloudFront to request your content from a directory in your Amazon S3 bucket or your custom origin.
    response_completion_timeout = optional(number)
    # (Optional) - Maximum time, in seconds, that CloudFront waits for a complete response from the origin. A value of 0 disables the maximum and a non-zero value must be at least origin_read_timeout.

    origin_shield = optional(object({
      # (Optional) CloudFront Origin Shield configuration information. Using Origin Shield can help reduce the load on your origin.
      enabled = bool
      # (Required) - Whether Origin Shield is enabled.
      origin_shield_region = optional(string)
      # (Optional) - AWS Region for Origin Shield. To specify a region, use the region code, not the region name. For example, specify the US East (Ohio) region as us-east-2.
    }))

    s3_origin_config = optional(object({
      # (Optional) CloudFront S3 origin configuration information. If a custom origin is required, use custom_origin_config instead.
      origin_access_identity = string
      # (Required) - The CloudFront origin access identity to associate with the origin.
    }))

    vpc_origin_config = optional(object({
      # (Optional) The VPC origin configuration.
      origin_keepalive_timeout = optional(number)
      # (Optional) Specifies how long, in seconds, CloudFront persists its connection to the origin. The minimum timeout is 1 second, the maximum is 60 seconds. Defaults to 5.
      origin_read_timeout = optional(number)
      # (Optional) Specifies how long, in seconds, CloudFront waits for a response from the origin. This is also known as the origin response timeout. The minimum timeout is 1 second, the maximum is 60 seconds. Defaults to 30.
      owner_account_id = optional(string)
      # (Optional) - AWS account ID that owns the VPC origin.
      vpc_origin_id = string
      # (Required) - The VPC origin ID.
    }))
  }))
  description = "(Required) - One or more origins for this distribution (multiples allowed)."
}

variable "origin_group" {
  type = set(object({
    origin_id = string
    # (Required) - Unique identifier for the origin group.

    failover_criteria = object({
      # (Required) - The failover criteria for when to failover to the secondary origin.
      status_codes = set(number)
      # (Required) - List of HTTP status codes for the origin group.
    })

    member = list(object({
      # (Required) - Ordered member configuration blocks assigned to the origin group, where the first member is the primary origin. You must specify two members.
      origin_id = string
      # (Required) - Unique identifier of the member origin.
    }))
  }))
  default     = []
  description = "(Optional) - One or more origin_group for this distribution (multiples allowed)."
}

variable "price_class" {
  type        = string
  default     = null
  description = "(Optional) - Price class for this distribution. One of PriceClass_All, PriceClass_200, PriceClass_100."
}

variable "restrictions" {
  type = object({
    geo_restriction = object({
      # (Required) The sub resource of restrictions
      locations = set(string)
      # (Required) - ISO 3166-1-alpha-2 codes for which you want CloudFront either to distribute your content (whitelist) or not distribute your content (blacklist). If the type is specified as none an empty array can be used.
      restriction_type = string
      # (Required) - Method that you want to use to restrict distribution of your content by country: none, whitelist, or blacklist.
    })
  })
  description = "(Required) - The restriction configuration for this distribution (maximum one)."
}

variable "staging" {
  type        = bool
  default     = null
  description = "(Optional) - A Boolean that indicates whether this is a staging distribution. Defaults to false."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags to assign to the resource. If configured with a provider default_tags configuration block present, tags with matching keys will overwrite those defined at the provider-level."
}

variable "viewer_certificate" {
  type = object({
    acm_certificate_arn = optional(string)
    # ARN of the AWS Certificate Manager certificate that you wish to use with this distribution. Specify this, cloudfront_default_certificate, or iam_certificate_id. The ACM certificate must be in US-EAST-1.
    cloudfront_default_certificate = optional(bool)
    # true if you want viewers to use HTTPS to request your objects and you're using the CloudFront domain name for your distribution. Specify this, acm_certificate_arn, or iam_certificate_id.
    iam_certificate_id = optional(string)
    # IAM certificate identifier of the custom viewer certificate for this distribution if you are using a custom domain. Specify this, acm_certificate_arn, or cloudfront_default_certificate.
    minimum_protocol_version = optional(string)
    # Minimum version of the SSL protocol that you want CloudFront to use for HTTPS connections. Can only be set if cloudfront_default_certificate = false. See all possible values in this table under "Security policy." Some examples include: TLSv1.2_2019 and TLSv1.2_2021. Default: TLSv1. NOTE: If you are using a custom certificate (specified with acm_certificate_arn or iam_certificate_id), and have specified sni-only in ssl_support_method, TLSv1 or later must be specified. If you have specified vip in ssl_support_method, only SSLv3 or TLSv1 can be specified. If you have specified cloudfront_default_certificate, TLSv1 must be specified.
    ssl_support_method = optional(string)
    # How you want CloudFront to serve HTTPS requests. One of vip, sni-only, or static-ip. Required if you specify acm_certificate_arn or iam_certificate_id. NOTE: vip causes CloudFront to use a dedicated IP address and may incur extra charges.
  })
  description = "(Required) - The SSL configuration for this distribution (maximum one)."
}

variable "viewer_mtls_config" {
  type = object({
    mode = optional(string)
    # (Optional) - Mutual TLS mode for viewer connections. Valid values are required and optional.

    trust_store_config = optional(object({
      # (Optional) - Trust store configuration for viewer mutual TLS (maximum one).
      advertise_trust_store_ca_names = optional(bool)
      # (Optional) - Whether CloudFront advertises the trust store CA names during the TLS handshake.
      ignore_certificate_expiry = optional(bool)
      # (Optional) - Whether CloudFront accepts expired client certificates.
      trust_store_id = string
      # (Required) - ID of the CloudFront trust store.
    }))
  })
  default     = null
  description = "(Optional) - Mutual TLS configuration for viewer connections (maximum one)."
}

variable "web_acl_id" {
  type        = string
  default     = null
  description = "(Optional) - Unique identifier that specifies the AWS WAF web ACL, if any, to associate with this distribution. To specify a web ACL created using the latest version of AWS WAF (WAFv2), use the ACL ARN, for example aws_wafv2_web_acl.example.arn. To specify a web ACL created using AWS WAF Classic, use the ACL ID, for example aws_waf_web_acl.example.id. The WAF Web ACL must exist in the WAF Global (CloudFront) region and the credentials configuring this argument must have waf:GetWebACL permissions assigned."
}

variable "retain_on_delete" {
  type        = bool
  default     = null
  description = "(Optional) - Disables the distribution instead of deleting it when destroying the resource through Terraform. If this is set, the distribution needs to be deleted manually afterwards. Default: false."
}

variable "wait_for_deployment" {
  type        = bool
  default     = null
  description = "(Optional) - If enabled, the resource will wait for the distribution status to change from InProgress to Deployed. Setting this tofalse will skip the process. Default: true."
}
