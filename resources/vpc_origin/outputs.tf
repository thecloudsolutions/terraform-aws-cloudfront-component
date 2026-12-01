output "arn" {
  value       = aws_cloudfront_vpc_origin.this.arn
  description = "The VPC origin ARN."
}

output "etag" {
  value       = aws_cloudfront_vpc_origin.this.etag
  description = "The current version of the origin."
}

output "id" {
  value       = aws_cloudfront_vpc_origin.this.id
  description = "The VPC origin ID."
}

output "tags_all" {
  value       = aws_cloudfront_vpc_origin.this.tags_all
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
