output "arn" {
  value       = aws_cloudfront_function.this.arn
  description = "Amazon Resource Name (ARN) identifying your CloudFront Function."
}

output "etag" {
  value       = aws_cloudfront_function.this.etag
  description = "ETag hash of the function. This is the value for the DEVELOPMENT stage of the function."
}

output "live_stage_etag" {
  value       = aws_cloudfront_function.this.live_stage_etag
  description = "ETag hash of any LIVE stage of the function."
}

output "status" {
  value       = aws_cloudfront_function.this.status
  description = "Status of the function. Can be UNPUBLISHED, UNASSOCIATED or ASSOCIATED."
}

output "tags_all" {
  value       = aws_cloudfront_function.this.tags_all
  description = "Map of tags assigned to the resource, including those inherited from provider default tags."
}
