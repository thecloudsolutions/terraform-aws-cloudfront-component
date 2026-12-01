output "arn" {
  value       = aws_cloudfront_cache_policy.this.arn
  description = "The cache policy ARN."
}

output "etag" {
  value       = aws_cloudfront_cache_policy.this.etag
  description = "Current version of the cache policy."
}

output "id" {
  value       = aws_cloudfront_cache_policy.this.id
  description = "Identifier for the cache policy."
}
