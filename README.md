<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-cloudfront-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-cloudfront-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-cloudfront-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-cloudfront-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-cloudfront-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-cloudfront-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-cloudfront-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-cloudfront-component/blob/main/LICENSE)

# terraform-aws-cloudfront-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages Amazon CloudFront distributions, origin access controls, cache, origin request, and response headers policies, functions, VPC origins, and monitoring subscriptions. Supports multiple origins, origin failover, configurable cache behaviors, HTTPS enforcement, custom error responses, geographic restrictions, and viewer certificate configurations.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "cloudfront_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of cloudfront definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-cloudfront-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-cloudfront-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  cloudfront_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_cloudfront"></a> [cloudfront](#module\_cloudfront) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_cloudfront_map"></a> [cloudfront\_map](#input\_cloudfront\_map) | Keyed collection of cloudfront definitions | <pre>map(object({<br/>    distribution = object({<br/>      aliases            = optional(set(string))<br/>      anycast_ip_list_id = optional(string)<br/>      cache_tag_config = optional(object({<br/>        header_name = string<br/>      }))<br/>      comment                         = optional(string)<br/>      continuous_deployment_policy_id = optional(string)<br/>      connection_function_association = optional(object({<br/>        id = string<br/>      }))<br/><br/>      custom_error_response = optional(set(object({<br/>        error_code            = number<br/>        error_caching_min_ttl = optional(number)<br/>        response_code         = optional(number)<br/>        response_page_path    = optional(string)<br/>      })), [])<br/><br/>      default_cache_behavior = object({<br/>        allowed_methods          = set(string)<br/>        cached_methods           = set(string)<br/>        cache_policy_id          = optional(string)<br/>        cache_policy_custom_name = optional(string)<br/>        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.<br/>        compress                  = optional(bool)<br/>        default_ttl               = optional(number)<br/>        field_level_encryption_id = optional(string)<br/><br/>        forwarded_values = optional(object({<br/>          cookies = object({<br/>            forward           = string<br/>            whitelisted_names = optional(set(string))<br/>          })<br/><br/>          headers                 = optional(set(string))<br/>          query_string            = bool<br/>          query_string_cache_keys = optional(list(string))<br/>        }))<br/><br/>        lambda_function_association = optional(set(object({<br/>          event_type   = string<br/>          lambda_arn   = string<br/>          include_body = optional(bool)<br/>        })), [])<br/><br/>        function_association = optional(set(object({<br/>          event_type           = string<br/>          function_arn         = optional(string)<br/>          function_custom_name = optional(string)<br/>          # (Optional) Key in functions. Used when function_arn is omitted.<br/>        })), [])<br/><br/>        max_ttl                           = optional(number)<br/>        min_ttl                           = optional(number)<br/>        origin_request_policy_id          = optional(string)<br/>        origin_request_policy_custom_name = optional(string)<br/>        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.<br/>        realtime_log_config_arn             = optional(string)<br/>        response_headers_policy_id          = optional(string)<br/>        response_headers_policy_custom_name = optional(string)<br/>        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.<br/>        smooth_streaming       = optional(bool)<br/>        target_origin_id       = string<br/>        trusted_key_groups     = optional(set(string))<br/>        trusted_signers        = optional(set(string))<br/>        viewer_protocol_policy = string<br/><br/>        grpc_config = optional(object({<br/>          enabled = bool<br/>        }))<br/>      })<br/><br/>      default_root_object = optional(string)<br/>      enabled             = bool<br/>      http_version        = optional(string)<br/>      is_ipv6_enabled     = optional(bool)<br/><br/>      logging_config = optional(object({<br/>        bucket          = optional(string)<br/>        include_cookies = optional(bool)<br/>        prefix          = optional(string)<br/>      }))<br/><br/>      ordered_cache_behavior = optional(list(object({<br/>        allowed_methods          = set(string)<br/>        cached_methods           = set(string)<br/>        cache_policy_id          = optional(string)<br/>        cache_policy_custom_name = optional(string)<br/>        # (Optional) Key in cache_policies. Used when cache_policy_id is omitted.<br/>        compress                  = optional(bool)<br/>        default_ttl               = optional(number)<br/>        field_level_encryption_id = optional(string)<br/><br/>        forwarded_values = optional(object({<br/>          cookies = object({<br/>            forward           = string<br/>            whitelisted_names = optional(set(string))<br/>          })<br/><br/>          headers                 = optional(set(string))<br/>          query_string            = bool<br/>          query_string_cache_keys = optional(list(string))<br/>        }))<br/><br/>        lambda_function_association = optional(set(object({<br/>          event_type   = string<br/>          lambda_arn   = string<br/>          include_body = optional(bool)<br/>        })), [])<br/><br/>        function_association = optional(set(object({<br/>          event_type           = string<br/>          function_arn         = optional(string)<br/>          function_custom_name = optional(string)<br/>          # (Optional) Key in functions. Used when function_arn is omitted.<br/>        })), [])<br/><br/>        max_ttl                           = optional(number)<br/>        min_ttl                           = optional(number)<br/>        origin_request_policy_id          = optional(string)<br/>        origin_request_policy_custom_name = optional(string)<br/>        # (Optional) Key in origin_request_policies. Used when origin_request_policy_id is omitted.<br/>        path_pattern                        = string<br/>        realtime_log_config_arn             = optional(string)<br/>        response_headers_policy_id          = optional(string)<br/>        response_headers_policy_custom_name = optional(string)<br/>        # (Optional) Key in response_headers_policies. Used when response_headers_policy_id is omitted.<br/>        smooth_streaming       = optional(bool)<br/>        target_origin_id       = string<br/>        trusted_key_groups     = optional(set(string))<br/>        trusted_signers        = optional(set(string))<br/>        viewer_protocol_policy = string<br/><br/>        grpc_config = optional(object({<br/>          enabled = bool<br/>        }))<br/>      })), [])<br/><br/>      origin = set(object({<br/>        connection_attempts = optional(number)<br/>        connection_timeout  = optional(number)<br/><br/>        custom_origin_config = optional(object({<br/>          http_port                = number<br/>          https_port               = number<br/>          ip_address_type          = optional(string)<br/>          origin_protocol_policy   = string<br/>          origin_ssl_protocols     = set(string)<br/>          origin_keepalive_timeout = optional(number)<br/>          origin_read_timeout      = optional(number)<br/>          origin_mtls_config = optional(object({<br/>            client_certificate_arn = string<br/>          }))<br/>        }))<br/><br/>        domain_name = string<br/><br/>        custom_header = optional(set(object({<br/>          name  = string<br/>          value = string<br/>        })), [])<br/><br/>        origin_access_control_id          = optional(string)<br/>        origin_access_control_custom_name = optional(string)<br/>        # (Optional) Key in origin_access_controls. Used when origin_access_control_id is omitted.<br/>        origin_id                   = string<br/>        origin_path                 = optional(string)<br/>        response_completion_timeout = optional(number)<br/><br/>        origin_shield = optional(object({<br/>          enabled              = bool<br/>          origin_shield_region = optional(string)<br/>        }))<br/><br/>        s3_origin_config = optional(object({<br/>          origin_access_identity = string<br/>        }))<br/><br/>        vpc_origin_config = optional(object({<br/>          origin_keepalive_timeout = optional(number)<br/>          origin_read_timeout      = optional(number)<br/>          owner_account_id         = optional(string)<br/>          vpc_origin_id            = optional(string)<br/>          vpc_origin_custom_name   = optional(string)<br/>          # (Optional) Key in vpc_origins. Used when vpc_origin_id is omitted.<br/>        }))<br/>      }))<br/><br/>      origin_group = optional(set(object({<br/>        origin_id = string<br/><br/>        failover_criteria = object({<br/>          status_codes = set(number)<br/>        })<br/><br/>        member = list(object({<br/>          origin_id = string<br/>        }))<br/>      })), [])<br/><br/>      price_class = optional(string)<br/><br/>      restrictions = object({<br/>        geo_restriction = object({<br/>          locations        = set(string)<br/>          restriction_type = string<br/>        })<br/>      })<br/><br/>      staging = optional(bool)<br/>      tags    = optional(map(string))<br/><br/>      viewer_certificate = object({<br/>        acm_certificate_arn            = optional(string)<br/>        cloudfront_default_certificate = optional(bool)<br/>        iam_certificate_id             = optional(string)<br/>        minimum_protocol_version       = optional(string)<br/>        ssl_support_method             = optional(string)<br/>      })<br/><br/>      viewer_mtls_config = optional(object({<br/>        mode = optional(string)<br/>        trust_store_config = optional(object({<br/>          advertise_trust_store_ca_names = optional(bool)<br/>          ignore_certificate_expiry      = optional(bool)<br/>          trust_store_id                 = string<br/>        }))<br/>      }))<br/><br/>      web_acl_id          = optional(string)<br/>      retain_on_delete    = optional(bool)<br/>      wait_for_deployment = optional(bool)<br/>    })<br/><br/>    origin_access_controls = optional(map(object({<br/>      name                              = string<br/>      description                       = optional(string)<br/>      origin_access_control_origin_type = string<br/>      signing_behavior                  = string<br/>      signing_protocol                  = string<br/>    })), {})<br/><br/>    cache_policies = optional(map(object({<br/>      name        = string<br/>      min_ttl     = optional(number)<br/>      max_ttl     = optional(number)<br/>      default_ttl = optional(number)<br/>      comment     = optional(string)<br/><br/>      parameters_in_cache_key_and_forwarded_to_origin = object({<br/>        enable_accept_encoding_brotli = optional(bool)<br/>        enable_accept_encoding_gzip   = optional(bool)<br/><br/>        cookies_config = object({<br/>          cookie_behavior = string<br/>          cookies = optional(list(object({<br/>            items = list(string)<br/>          })), [])<br/>        })<br/><br/>        headers_config = object({<br/>          header_behavior = string<br/>          headers = optional(list(object({<br/>            items = list(string)<br/>          })), [])<br/>        })<br/><br/>        query_strings_config = object({<br/>          query_string_behavior = string<br/>          query_strings = optional(list(object({<br/>            items = list(string)<br/>          })), [])<br/>        })<br/>      })<br/>    })), {})<br/><br/>    origin_request_policies = optional(map(object({<br/>      name    = string<br/>      comment = optional(string)<br/><br/>      cookies_config = object({<br/>        cookie_behavior = string<br/>        cookies = optional(object({<br/>          items = list(string)<br/>        }))<br/>      })<br/><br/>      headers_config = object({<br/>        header_behavior = string<br/>        headers = optional(object({<br/>          items = list(string)<br/>        }))<br/>      })<br/><br/>      query_strings_config = object({<br/>        query_string_behavior = string<br/>        query_strings = optional(object({<br/>          items = list(string)<br/>        }))<br/>      })<br/>    })), {})<br/><br/>    response_headers_policies = optional(map(object({<br/>      name    = string<br/>      comment = optional(string)<br/><br/>      cors_config = optional(list(object({<br/>        access_control_allow_credentials = bool<br/>        access_control_allow_headers = object({<br/>          items = list(string)<br/>        })<br/>        access_control_allow_methods = object({<br/>          items = list(string)<br/>        })<br/>        access_control_allow_origins = object({<br/>          items = list(string)<br/>        })<br/>        access_control_expose_headers = optional(object({<br/>          items = list(string)<br/>        }))<br/>        access_control_max_age_sec = optional(number)<br/>        origin_override            = bool<br/>      })))<br/><br/>      custom_headers_config = optional(object({<br/>        items = list(object({<br/>          header   = string<br/>          override = bool<br/>          value    = string<br/>        }))<br/>      }))<br/><br/>      remove_headers_config = optional(object({<br/>        items = list(object({<br/>          header = string<br/>        }))<br/>      }))<br/><br/>      security_headers_config = optional(object({<br/>        content_security_policy = optional(object({<br/>          content_security_policy = string<br/>          override                = bool<br/>        }))<br/>        content_type_options = optional(object({<br/>          override = bool<br/>        }))<br/>        frame_options = optional(object({<br/>          frame_option = string<br/>          override     = bool<br/>        }))<br/>        referrer_policy = optional(object({<br/>          referrer_policy = string<br/>          override        = bool<br/>        }))<br/>        strict_transport_security = optional(object({<br/>          access_control_max_age_sec = number<br/>          include_subdomains         = optional(bool)<br/>          override                   = bool<br/>          preload                    = optional(bool)<br/>        }))<br/>        xss_protection = optional(object({<br/>          mode_block = optional(bool)<br/>          override   = bool<br/>          protection = bool<br/>          report_uri = optional(string)<br/>        }))<br/>      }))<br/><br/>      server_timing_headers_config = optional(object({<br/>        enabled       = bool<br/>        sampling_rate = number<br/>      }))<br/>    })), {})<br/><br/>    functions = optional(map(object({<br/>      name                         = string<br/>      code                         = string<br/>      runtime                      = string<br/>      comment                      = optional(string)<br/>      publish                      = optional(bool)<br/>      key_value_store_associations = optional(set(string))<br/>      tags                         = optional(map(string))<br/>    })), {})<br/><br/>    vpc_origins = optional(map(object({<br/>      vpc_origin_endpoint_config = object({<br/>        arn                    = string<br/>        http_port              = number<br/>        https_port             = number<br/>        name                   = string<br/>        origin_protocol_policy = string<br/>        origin_ssl_protocols = list(object({<br/>          items    = set(string)<br/>          quantity = number<br/>        }))<br/>      })<br/>      tags = optional(map(string))<br/>      timeouts = optional(object({<br/>        create = optional(string)<br/>        update = optional(string)<br/>        delete = optional(string)<br/>      }))<br/>    })), {})<br/><br/>    monitoring_subscription = optional(object({<br/>      distribution_id = optional(string)<br/>      # (Optional) Defaults to the distribution in this entry.<br/>      monitoring_subscription = object({<br/>        realtime_metrics_subscription_config = object({<br/>          realtime_metrics_subscription_status = string<br/>        })<br/>      })<br/>    }))<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cloudfront_distribution_ids"></a> [cloudfront\_distribution\_ids](#output\_cloudfront\_distribution\_ids) | Identifier for the distribution. For example: EDFDVBD632BHDS5. |
| <a name="output_cloudfront_distribution_arns"></a> [cloudfront\_distribution\_arns](#output\_cloudfront\_distribution\_arns) | ARN for the distribution. For example: arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS5, where 123456789012 is your AWS account ID. |
| <a name="output_cloudfront_distribution_caller_references"></a> [cloudfront\_distribution\_caller\_references](#output\_cloudfront\_distribution\_caller\_references) | Internal value used by CloudFront to allow future updates to the distribution configuration. |
| <a name="output_cloudfront_distribution_statuses"></a> [cloudfront\_distribution\_statuses](#output\_cloudfront\_distribution\_statuses) | Current status of the distribution. Deployed if the distribution's information is fully propagated throughout the Amazon CloudFront system. |
| <a name="output_cloudfront_distribution_tags_all"></a> [cloudfront\_distribution\_tags\_all](#output\_cloudfront\_distribution\_tags\_all) | Map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_cloudfront_distribution_trusted_key_groups_enabled"></a> [cloudfront\_distribution\_trusted\_key\_groups\_enabled](#output\_cloudfront\_distribution\_trusted\_key\_groups\_enabled) | true if any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies. |
| <a name="output_cloudfront_distribution_trusted_key_groups_items_key_group_ids"></a> [cloudfront\_distribution\_trusted\_key\_groups\_items\_key\_group\_ids](#output\_cloudfront\_distribution\_trusted\_key\_groups\_items\_key\_group\_ids) | ID of the key group that contains the public keys. |
| <a name="output_cloudfront_distribution_trusted_key_groups_items_key_pair_ids"></a> [cloudfront\_distribution\_trusted\_key\_groups\_items\_key\_pair\_ids](#output\_cloudfront\_distribution\_trusted\_key\_groups\_items\_key\_pair\_ids) | Set of CloudFront key pair IDs. |
| <a name="output_cloudfront_distribution_trusted_signers_enabled"></a> [cloudfront\_distribution\_trusted\_signers\_enabled](#output\_cloudfront\_distribution\_trusted\_signers\_enabled) | true if any of the AWS accounts listed as trusted signers have active CloudFront key pairs |
| <a name="output_cloudfront_distribution_trusted_signers_items_aws_account_numbers"></a> [cloudfront\_distribution\_trusted\_signers\_items\_aws\_account\_numbers](#output\_cloudfront\_distribution\_trusted\_signers\_items\_aws\_account\_numbers) | AWS account ID or self |
| <a name="output_cloudfront_distribution_trusted_signers_items_key_pair_ids"></a> [cloudfront\_distribution\_trusted\_signers\_items\_key\_pair\_ids](#output\_cloudfront\_distribution\_trusted\_signers\_items\_key\_pair\_ids) | Set of active CloudFront key pairs associated with the signer account |
| <a name="output_cloudfront_distribution_domain_names"></a> [cloudfront\_distribution\_domain\_names](#output\_cloudfront\_distribution\_domain\_names) | Domain name corresponding to the distribution. For example: d604721fxaaqy9.cloudfront.net. |
| <a name="output_cloudfront_distribution_last_modified_times"></a> [cloudfront\_distribution\_last\_modified\_times](#output\_cloudfront\_distribution\_last\_modified\_times) | Date and time the distribution was last modified. |
| <a name="output_cloudfront_distribution_logging_v1_enabled"></a> [cloudfront\_distribution\_logging\_v1\_enabled](#output\_cloudfront\_distribution\_logging\_v1\_enabled) | Whether legacy CloudFront standard logging is enabled. |
| <a name="output_cloudfront_distribution_in_progress_validation_batches"></a> [cloudfront\_distribution\_in\_progress\_validation\_batches](#output\_cloudfront\_distribution\_in\_progress\_validation\_batches) | Number of invalidation batches currently in progress. |
| <a name="output_cloudfront_distribution_etags"></a> [cloudfront\_distribution\_etags](#output\_cloudfront\_distribution\_etags) | Current version of the distribution's information. For example: E2QWRUHAPOMQZL. |
| <a name="output_cloudfront_distribution_hosted_zone_ids"></a> [cloudfront\_distribution\_hosted\_zone\_ids](#output\_cloudfront\_distribution\_hosted\_zone\_ids) | CloudFront Route 53 zone ID that can be used to route an Alias Resource Record Set to. This attribute is simply an alias for the zone ID Z2FDTNDATAQYW2. |
| <a name="output_cloudfront_origin_access_control_arns"></a> [cloudfront\_origin\_access\_control\_arns](#output\_cloudfront\_origin\_access\_control\_arns) | ARNs of the origin access controls. |
| <a name="output_cloudfront_origin_access_control_ids"></a> [cloudfront\_origin\_access\_control\_ids](#output\_cloudfront\_origin\_access\_control\_ids) | Identifiers of the origin access controls. |
| <a name="output_cloudfront_origin_access_control_etags"></a> [cloudfront\_origin\_access\_control\_etags](#output\_cloudfront\_origin\_access\_control\_etags) | Current versions of the origin access controls. |
| <a name="output_cloudfront_cache_policy_arns"></a> [cloudfront\_cache\_policy\_arns](#output\_cloudfront\_cache\_policy\_arns) | ARNs of the cache policies. |
| <a name="output_cloudfront_cache_policy_etags"></a> [cloudfront\_cache\_policy\_etags](#output\_cloudfront\_cache\_policy\_etags) | Current versions of the cache policies. |
| <a name="output_cloudfront_cache_policy_ids"></a> [cloudfront\_cache\_policy\_ids](#output\_cloudfront\_cache\_policy\_ids) | Identifiers of the cache policies. |
| <a name="output_cloudfront_origin_request_policy_arns"></a> [cloudfront\_origin\_request\_policy\_arns](#output\_cloudfront\_origin\_request\_policy\_arns) | ARNs of the origin request policies. |
| <a name="output_cloudfront_origin_request_policy_etags"></a> [cloudfront\_origin\_request\_policy\_etags](#output\_cloudfront\_origin\_request\_policy\_etags) | Current versions of the origin request policies. |
| <a name="output_cloudfront_origin_request_policy_ids"></a> [cloudfront\_origin\_request\_policy\_ids](#output\_cloudfront\_origin\_request\_policy\_ids) | Identifiers of the origin request policies. |
| <a name="output_cloudfront_response_headers_policy_arns"></a> [cloudfront\_response\_headers\_policy\_arns](#output\_cloudfront\_response\_headers\_policy\_arns) | ARNs of the response headers policies. |
| <a name="output_cloudfront_response_headers_policy_etags"></a> [cloudfront\_response\_headers\_policy\_etags](#output\_cloudfront\_response\_headers\_policy\_etags) | Current versions of the response headers policies. |
| <a name="output_cloudfront_response_headers_policy_ids"></a> [cloudfront\_response\_headers\_policy\_ids](#output\_cloudfront\_response\_headers\_policy\_ids) | Identifiers of the response headers policies. |
| <a name="output_cloudfront_function_arns"></a> [cloudfront\_function\_arns](#output\_cloudfront\_function\_arns) | ARNs of the CloudFront functions. |
| <a name="output_cloudfront_function_etags"></a> [cloudfront\_function\_etags](#output\_cloudfront\_function\_etags) | ETag hashes of the DEVELOPMENT stages of the CloudFront functions. |
| <a name="output_cloudfront_function_live_stage_etags"></a> [cloudfront\_function\_live\_stage\_etags](#output\_cloudfront\_function\_live\_stage\_etags) | ETag hashes of the LIVE stages of the CloudFront functions. |
| <a name="output_cloudfront_function_statuses"></a> [cloudfront\_function\_statuses](#output\_cloudfront\_function\_statuses) | Statuses of the CloudFront functions. |
| <a name="output_cloudfront_function_tags_all"></a> [cloudfront\_function\_tags\_all](#output\_cloudfront\_function\_tags\_all) | Maps of tags assigned to the CloudFront functions, including inherited provider default tags. |
| <a name="output_cloudfront_vpc_origin_arns"></a> [cloudfront\_vpc\_origin\_arns](#output\_cloudfront\_vpc\_origin\_arns) | ARNs of the VPC origins. |
| <a name="output_cloudfront_vpc_origin_etags"></a> [cloudfront\_vpc\_origin\_etags](#output\_cloudfront\_vpc\_origin\_etags) | Current versions of the VPC origins. |
| <a name="output_cloudfront_vpc_origin_ids"></a> [cloudfront\_vpc\_origin\_ids](#output\_cloudfront\_vpc\_origin\_ids) | Identifiers of the VPC origins. |
| <a name="output_cloudfront_vpc_origin_tags_all"></a> [cloudfront\_vpc\_origin\_tags\_all](#output\_cloudfront\_vpc\_origin\_tags\_all) | Maps of tags assigned to the VPC origins, including inherited provider default tags. |
| <a name="output_cloudfront_monitoring_subscription_ids"></a> [cloudfront\_monitoring\_subscription\_ids](#output\_cloudfront\_monitoring\_subscription\_ids) | IDs of the CloudFront monitoring subscriptions, which correspond to the distribution IDs. |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png