output "id" {
  value       = aws_cloudfront_distribution.this.id
  description = "Identifier for the distribution. For example: EDFDVBD632BHDS5."
}

output "arn" {
  value       = aws_cloudfront_distribution.this.arn
  description = "ARN for the distribution. For example: arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS5, where 123456789012 is your AWS account ID."
}

output "caller_reference" {
  value       = aws_cloudfront_distribution.this.caller_reference
  description = "Internal value used by CloudFront to allow future updates to the distribution configuration."
}

output "status" {
  value       = aws_cloudfront_distribution.this.status
  description = "Current status of the distribution. Deployed if the distribution's information is fully propagated throughout the Amazon CloudFront system."
}

output "tags_all" {
  value       = aws_cloudfront_distribution.this.tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "trusted_key_groups_enabled" {
  value       = aws_cloudfront_distribution.this.trusted_key_groups[*].enabled
  description = "true if any of the key groups have public keys that CloudFront can use to verify the signatures of signed URLs and signed cookies."
}

output "trusted_key_groups_items_key_group_id" {
  value       = aws_cloudfront_distribution.this.trusted_key_groups[*].items[*].key_group_id
  description = "ID of the key group that contains the public keys."
}

output "trusted_key_groups_items_key_pair_ids" {
  value       = aws_cloudfront_distribution.this.trusted_key_groups[*].items[*].key_pair_ids
  description = "Set of CloudFront key pair IDs."
}

output "trusted_signers_enabled" {
  value       = aws_cloudfront_distribution.this.trusted_signers[*].enabled
  description = "true if any of the AWS accounts listed as trusted signers have active CloudFront key pairs"
}

output "trusted_signers_items_aws_account_number" {
  value       = aws_cloudfront_distribution.this.trusted_signers[*].items[*].aws_account_number
  description = " AWS account ID or self"
}

output "trusted_signers_items_key_pair_ids" {
  value       = aws_cloudfront_distribution.this.trusted_signers[*].items[*].key_pair_ids
  description = "Set of active CloudFront key pairs associated with the signer account"
}

output "domain_name" {
  value       = aws_cloudfront_distribution.this.domain_name
  description = "Domain name corresponding to the distribution. For example: d604721fxaaqy9.cloudfront.net."
}

output "last_modified_time" {
  value       = aws_cloudfront_distribution.this.last_modified_time
  description = "Date and time the distribution was last modified."
}

output "logging_v1_enabled" {
  value       = aws_cloudfront_distribution.this.logging_v1_enabled
  description = "Whether legacy CloudFront standard logging is enabled."
}

output "in_progress_validation_batches" {
  value       = aws_cloudfront_distribution.this.in_progress_validation_batches
  description = "Number of invalidation batches currently in progress."
}

output "etag" {
  value       = aws_cloudfront_distribution.this.etag
  description = "Current version of the distribution's information. For example: E2QWRUHAPOMQZL."
}

output "hosted_zone_id" {
  value       = aws_cloudfront_distribution.this.hosted_zone_id
  description = "CloudFront Route 53 zone ID that can be used to route an Alias Resource Record Set to. This attribute is simply an alias for the zone ID Z2FDTNDATAQYW2."
}
