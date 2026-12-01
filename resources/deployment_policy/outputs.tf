output "arn" {
  value       = aws_cloudfront_continuous_deployment_policy.this.arn
  description = "The continuous deployment policy ARN."
}

output "etag" {
  value       = aws_cloudfront_continuous_deployment_policy.this.etag
  description = "Current version of the continuous distribution policy."
}

output "id" {
  value       = aws_cloudfront_continuous_deployment_policy.this.id
  description = "Identifier of the continuous deployment policy."
}

output "last_modified_time" {
  value       = aws_cloudfront_continuous_deployment_policy.this.last_modified_time
  description = "Date and time the continuous deployment policy was last modified."
}
