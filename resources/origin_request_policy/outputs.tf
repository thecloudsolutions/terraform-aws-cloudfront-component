output "arn" {
  value       = aws_cloudfront_origin_request_policy.this.arn
  description = "The origin request policy ARN."
}

output "etag" {
  value       = aws_cloudfront_origin_request_policy.this.etag
  description = "The current version of the origin request policy."
}

output "id" {
  value       = aws_cloudfront_origin_request_policy.this.id
  description = "The identifier for the origin request policy."
}
