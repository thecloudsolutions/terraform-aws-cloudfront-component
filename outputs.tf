output "cloudfront_distribution_ids" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_id }
  description = "Identifier for the distribution. For example: EDFDVBD632BHDS5."
}

output "cloudfront_distribution_arns" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_arn }
  description = "ARN for the distribution. For example: arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS5, where 123456789012 is your AWS account ID."
}

output "cloudfront_distribution_caller_references" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_caller_reference }
  description = "Internal value used by CloudFront to allow future updates to the distribution configuration."
}

output "cloudfront_distribution_statuses" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_status }
  description = "Current status of the distribution. Deployed if the distribution's information is fully propagated throughout the Amazon CloudFront system."
}

output "cloudfront_distribution_tags_all" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_tags_all }
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "cloudfront_distribution_trusted_key_groups_enabled" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_key_groups_enabled }
  description = "true if any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies."
}

output "cloudfront_distribution_trusted_key_groups_items_key_group_ids" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_key_groups_items_key_group_id }
  description = "ID of the key group that contains the public keys."
}

output "cloudfront_distribution_trusted_key_groups_items_key_pair_ids" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_key_groups_items_key_pair_ids }
  description = "Set of CloudFront key pair IDs."
}

output "cloudfront_distribution_trusted_signers_enabled" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_signers_enabled }
  description = "true if any of the AWS accounts listed as trusted signers have active CloudFront key pairs"
}

output "cloudfront_distribution_trusted_signers_items_aws_account_numbers" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_signers_items_aws_account_number }
  description = " AWS account ID or self"
}

output "cloudfront_distribution_trusted_signers_items_key_pair_ids" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_trusted_signers_items_key_pair_ids }
  description = "Set of active CloudFront key pairs associated with the signer account"
}

output "cloudfront_distribution_domain_names" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_domain_name }
  description = "Domain name corresponding to the distribution. For example: d604721fxaaqy9.cloudfront.net."
}

output "cloudfront_distribution_last_modified_times" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_last_modified_time }
  description = "Date and time the distribution was last modified."
}

output "cloudfront_distribution_logging_v1_enabled" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_logging_v1_enabled }
  description = "Whether legacy CloudFront standard logging is enabled."
}

output "cloudfront_distribution_in_progress_validation_batches" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_in_progress_validation_batches }
  description = "Number of invalidation batches currently in progress."
}

output "cloudfront_distribution_etags" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_etag }
  description = "Current version of the distribution's information. For example: E2QWRUHAPOMQZL."
}

output "cloudfront_distribution_hosted_zone_ids" {
  value       = { for distribution in keys(module.cloudfront) : distribution => module.cloudfront[distribution].distribution_hosted_zone_id }
  description = "CloudFront Route 53 zone ID that can be used to route an Alias Resource Record Set to. This attribute is simply an alias for the zone ID Z2FDTNDATAQYW2."
}

output "cloudfront_origin_access_control_arns" {
  value       = { for origin_access_control in keys(module.cloudfront) : origin_access_control => module.cloudfront[origin_access_control].origin_access_control_arns }
  description = "ARNs of the origin access controls."
}

output "cloudfront_origin_access_control_ids" {
  value       = { for origin_access_control in keys(module.cloudfront) : origin_access_control => module.cloudfront[origin_access_control].origin_access_control_ids }
  description = "Identifiers of the origin access controls."
}

output "cloudfront_origin_access_control_etags" {
  value       = { for origin_access_control in keys(module.cloudfront) : origin_access_control => module.cloudfront[origin_access_control].origin_access_control_etags }
  description = "Current versions of the origin access controls."
}

output "cloudfront_cache_policy_arns" {
  value       = { for cache_policy in keys(module.cloudfront) : cache_policy => module.cloudfront[cache_policy].cache_policy_arns }
  description = "ARNs of the cache policies."
}

output "cloudfront_cache_policy_etags" {
  value       = { for cache_policy in keys(module.cloudfront) : cache_policy => module.cloudfront[cache_policy].cache_policy_etags }
  description = "Current versions of the cache policies."
}

output "cloudfront_cache_policy_ids" {
  value       = { for cache_policy in keys(module.cloudfront) : cache_policy => module.cloudfront[cache_policy].cache_policy_ids }
  description = "Identifiers of the cache policies."
}

output "cloudfront_origin_request_policy_arns" {
  value       = { for origin_request_policy in keys(module.cloudfront) : origin_request_policy => module.cloudfront[origin_request_policy].origin_request_policy_arns }
  description = "ARNs of the origin request policies."
}

output "cloudfront_origin_request_policy_etags" {
  value       = { for origin_request_policy in keys(module.cloudfront) : origin_request_policy => module.cloudfront[origin_request_policy].origin_request_policy_etags }
  description = "Current versions of the origin request policies."
}

output "cloudfront_origin_request_policy_ids" {
  value       = { for origin_request_policy in keys(module.cloudfront) : origin_request_policy => module.cloudfront[origin_request_policy].origin_request_policy_ids }
  description = "Identifiers of the origin request policies."
}

output "cloudfront_response_headers_policy_arns" {
  value       = { for response_headers_policy in keys(module.cloudfront) : response_headers_policy => module.cloudfront[response_headers_policy].response_headers_policy_arns }
  description = "ARNs of the response headers policies."
}

output "cloudfront_response_headers_policy_etags" {
  value       = { for response_headers_policy in keys(module.cloudfront) : response_headers_policy => module.cloudfront[response_headers_policy].response_headers_policy_etags }
  description = "Current versions of the response headers policies."
}

output "cloudfront_response_headers_policy_ids" {
  value       = { for response_headers_policy in keys(module.cloudfront) : response_headers_policy => module.cloudfront[response_headers_policy].response_headers_policy_ids }
  description = "Identifiers of the response headers policies."
}

output "cloudfront_function_arns" {
  value       = { for function in keys(module.cloudfront) : function => module.cloudfront[function].function_arns }
  description = "ARNs of the CloudFront functions."
}

output "cloudfront_function_etags" {
  value       = { for function in keys(module.cloudfront) : function => module.cloudfront[function].function_etags }
  description = "ETag hashes of the DEVELOPMENT stages of the CloudFront functions."
}

output "cloudfront_function_live_stage_etags" {
  value       = { for function in keys(module.cloudfront) : function => module.cloudfront[function].function_live_stage_etags }
  description = "ETag hashes of the LIVE stages of the CloudFront functions."
}

output "cloudfront_function_statuses" {
  value       = { for function in keys(module.cloudfront) : function => module.cloudfront[function].function_statuses }
  description = "Statuses of the CloudFront functions."
}

output "cloudfront_function_tags_all" {
  value       = { for function in keys(module.cloudfront) : function => module.cloudfront[function].function_tags_all }
  description = "Maps of tags assigned to the CloudFront functions, including inherited provider default tags."
}

output "cloudfront_vpc_origin_arns" {
  value       = { for vpc_origin in keys(module.cloudfront) : vpc_origin => module.cloudfront[vpc_origin].vpc_origin_arns }
  description = "ARNs of the VPC origins."
}

output "cloudfront_vpc_origin_etags" {
  value       = { for vpc_origin in keys(module.cloudfront) : vpc_origin => module.cloudfront[vpc_origin].vpc_origin_etags }
  description = "Current versions of the VPC origins."
}

output "cloudfront_vpc_origin_ids" {
  value       = { for vpc_origin in keys(module.cloudfront) : vpc_origin => module.cloudfront[vpc_origin].vpc_origin_ids }
  description = "Identifiers of the VPC origins."
}

output "cloudfront_vpc_origin_tags_all" {
  value       = { for vpc_origin in keys(module.cloudfront) : vpc_origin => module.cloudfront[vpc_origin].vpc_origin_tags_all }
  description = "Maps of tags assigned to the VPC origins, including inherited provider default tags."
}

output "cloudfront_monitoring_subscription_ids" {
  value       = { for monitoring_subscription in keys(module.cloudfront) : monitoring_subscription => module.cloudfront[monitoring_subscription].monitoring_subscription_id }
  description = "IDs of the CloudFront monitoring subscriptions, which correspond to the distribution IDs."
}
