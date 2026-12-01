output "arn" {
  value       = aws_cloudfront_response_headers_policy.this.arn
  description = "The response headers policy ARN."
}

output "etag" {
  value       = aws_cloudfront_response_headers_policy.this.etag
  description = "The current version of the response headers policy."
}

output "id" {
  value       = aws_cloudfront_response_headers_policy.this.id
  description = "The identifier for the response headers policy."
}
