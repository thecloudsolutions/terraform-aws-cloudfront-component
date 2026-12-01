output "arn" {
  value       = aws_cloudfront_key_value_store.this.arn
  description = "Amazon Resource Name (ARN) identifying your CloudFront KeyValueStore."
}

output "etag" {
  value       = aws_cloudfront_key_value_store.this.etag
  description = "ETag hash of the KeyValueStore."
}

output "id" {
  value       = aws_cloudfront_key_value_store.this.id
  description = "A unique identifier for the KeyValueStore."
}

output "last_modified_time" {
  value       = aws_cloudfront_key_value_store.this.last_modified_time
  description = "Date and time the key value store was last modified."
}

output "tags_all" {
  value       = aws_cloudfront_key_value_store.this.tags_all
  description = "Map of tags assigned to the resource, including those inherited from provider default tags."
}
