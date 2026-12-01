output "arn" {
  value       = aws_cloudfront_origin_access_control.this.arn
  description = "The Origin Access Control ARN."
}

output "id" {
  value       = aws_cloudfront_origin_access_control.this.id
  description = "The unique identifier of this Origin Access Control."
}

output "etag" {
  value       = aws_cloudfront_origin_access_control.this.etag
  description = "The current version of this Origin Access Control."
}
