output "etag" {
  value       = aws_cloudfront_key_group.this.etag
  description = "The identifier for this version of the key group."
}

output "name" {
  value       = aws_cloudfront_key_group.this.name
  description = "The name of the key group."
}

output "id" {
  value       = aws_cloudfront_key_group.this.id
  description = "The identifier for the key group."
}
