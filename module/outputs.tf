output "distribution_id" {
  value       = module.distribution.id
  description = "Identifier for the distribution. For example: EDFDVBD632BHDS5."
}

output "distribution_arn" {
  value       = module.distribution.arn
  description = "ARN for the distribution. For example: arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS5, where 123456789012 is your AWS account ID."
}

output "distribution_caller_reference" {
  value       = module.distribution.caller_reference
  description = "Internal value used by CloudFront to allow future updates to the distribution configuration."
}

output "distribution_status" {
  value       = module.distribution.status
  description = "Current status of the distribution. Deployed if the distribution's information is fully propagated throughout the Amazon CloudFront system."
}

output "distribution_tags_all" {
  value       = module.distribution.tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "distribution_trusted_key_groups_enabled" {
  value       = module.distribution.trusted_key_groups_enabled
  description = "true if any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies."
}

output "distribution_trusted_key_groups_items_key_group_id" {
  value       = module.distribution.trusted_key_groups_items_key_group_id
  description = "ID of the key group that contains the public keys."
}

output "distribution_trusted_key_groups_items_key_pair_ids" {
  value       = module.distribution.trusted_key_groups_items_key_pair_ids
  description = "Set of CloudFront key pair IDs."
}

output "distribution_trusted_signers_enabled" {
  value       = module.distribution.trusted_signers_enabled
  description = "true if any of the AWS accounts listed as trusted signers have active CloudFront key pairs"
}

output "distribution_trusted_signers_items_aws_account_number" {
  value       = module.distribution.trusted_signers_items_aws_account_number
  description = " AWS account ID or self"
}

output "distribution_trusted_signers_items_key_pair_ids" {
  value       = module.distribution.trusted_signers_items_key_pair_ids
  description = "Set of active CloudFront key pairs associated with the signer account"
}

output "distribution_domain_name" {
  value       = module.distribution.domain_name
  description = "Domain name corresponding to the distribution. For example: d604721fxaaqy9.cloudfront.net."
}

output "distribution_last_modified_time" {
  value       = module.distribution.last_modified_time
  description = "Date and time the distribution was last modified."
}

output "distribution_logging_v1_enabled" {
  value       = module.distribution.logging_v1_enabled
  description = "Whether legacy CloudFront standard logging is enabled."
}

output "distribution_in_progress_validation_batches" {
  value       = module.distribution.in_progress_validation_batches
  description = "Number of invalidation batches currently in progress."
}

output "distribution_etag" {
  value       = module.distribution.etag
  description = "Current version of the distribution's information. For example: E2QWRUHAPOMQZL."
}

output "distribution_hosted_zone_id" {
  value       = module.distribution.hosted_zone_id
  description = "CloudFront Route 53 zone ID that can be used to route an Alias Resource Record Set to. This attribute is simply an alias for the zone ID Z2FDTNDATAQYW2."
}

output "origin_access_control_arns" {
  value       = { for origin_access_control in keys(module.origin_access_control) : origin_access_control => module.origin_access_control[origin_access_control].arn }
  description = "ARNs of the origin access controls."
}

output "origin_access_control_ids" {
  value       = { for origin_access_control in keys(module.origin_access_control) : origin_access_control => module.origin_access_control[origin_access_control].id }
  description = "Identifiers of the origin access controls."
}

output "origin_access_control_etags" {
  value       = { for origin_access_control in keys(module.origin_access_control) : origin_access_control => module.origin_access_control[origin_access_control].etag }
  description = "Current versions of the origin access controls."
}

output "cache_policy_arns" {
  value       = { for cache_policy in keys(module.cache_policy) : cache_policy => module.cache_policy[cache_policy].arn }
  description = "ARNs of the cache policies."
}

output "cache_policy_etags" {
  value       = { for cache_policy in keys(module.cache_policy) : cache_policy => module.cache_policy[cache_policy].etag }
  description = "Current versions of the cache policies."
}

output "cache_policy_ids" {
  value       = { for cache_policy in keys(module.cache_policy) : cache_policy => module.cache_policy[cache_policy].id }
  description = "Identifiers of the cache policies."
}

output "origin_request_policy_arns" {
  value       = { for origin_request_policy in keys(module.origin_request_policy) : origin_request_policy => module.origin_request_policy[origin_request_policy].arn }
  description = "ARNs of the origin request policies."
}

output "origin_request_policy_etags" {
  value       = { for origin_request_policy in keys(module.origin_request_policy) : origin_request_policy => module.origin_request_policy[origin_request_policy].etag }
  description = "Current versions of the origin request policies."
}

output "origin_request_policy_ids" {
  value       = { for origin_request_policy in keys(module.origin_request_policy) : origin_request_policy => module.origin_request_policy[origin_request_policy].id }
  description = "Identifiers of the origin request policies."
}

output "response_headers_policy_arns" {
  value       = { for response_headers_policy in keys(module.response_headers_policy) : response_headers_policy => module.response_headers_policy[response_headers_policy].arn }
  description = "ARNs of the response headers policies."
}

output "response_headers_policy_etags" {
  value       = { for response_headers_policy in keys(module.response_headers_policy) : response_headers_policy => module.response_headers_policy[response_headers_policy].etag }
  description = "Current versions of the response headers policies."
}

output "response_headers_policy_ids" {
  value       = { for response_headers_policy in keys(module.response_headers_policy) : response_headers_policy => module.response_headers_policy[response_headers_policy].id }
  description = "Identifiers of the response headers policies."
}

output "function_arns" {
  value       = { for function in keys(module.function) : function => module.function[function].arn }
  description = "ARNs of the CloudFront functions."
}

output "function_etags" {
  value       = { for function in keys(module.function) : function => module.function[function].etag }
  description = "ETag hashes of the DEVELOPMENT stages of the CloudFront functions."
}

output "function_live_stage_etags" {
  value       = { for function in keys(module.function) : function => module.function[function].live_stage_etag }
  description = "ETag hashes of the LIVE stages of the CloudFront functions."
}

output "function_statuses" {
  value       = { for function in keys(module.function) : function => module.function[function].status }
  description = "Statuses of the CloudFront functions."
}

output "function_tags_all" {
  value       = { for function in keys(module.function) : function => module.function[function].tags_all }
  description = "Maps of tags assigned to the CloudFront functions, including inherited provider default tags."
}

output "vpc_origin_arns" {
  value       = { for vpc_origin in keys(module.vpc_origin) : vpc_origin => module.vpc_origin[vpc_origin].arn }
  description = "ARNs of the VPC origins."
}

output "vpc_origin_etags" {
  value       = { for vpc_origin in keys(module.vpc_origin) : vpc_origin => module.vpc_origin[vpc_origin].etag }
  description = "Current versions of the VPC origins."
}

output "vpc_origin_ids" {
  value       = { for vpc_origin in keys(module.vpc_origin) : vpc_origin => module.vpc_origin[vpc_origin].id }
  description = "Identifiers of the VPC origins."
}

output "vpc_origin_tags_all" {
  value       = { for vpc_origin in keys(module.vpc_origin) : vpc_origin => module.vpc_origin[vpc_origin].tags_all }
  description = "Maps of tags assigned to the VPC origins, including inherited provider default tags."
}

output "monitoring_subscription_id" {
  value       = var.monitoring_subscription != null ? module.monitoring_subscription[0].id : null
  description = "ID of the CloudFront monitoring subscription, which corresponds to the distribution ID."
}
