output "arn" {
  value       = aws_cloudfront_origin_access_identity.this.arn
  description = "The origin access identity ARN."
}

output "caller_reference" {
  value       = aws_cloudfront_origin_access_identity.this.caller_reference
  description = "Internal value used by CloudFront to allow future updates to the origin access identity."
}

output "cloudfront_access_identity_path" {
  value       = aws_cloudfront_origin_access_identity.this.cloudfront_access_identity_path
  description = "A shortcut to the full path for the origin access identity to use in CloudFront"
}

output "etag" {
  value       = aws_cloudfront_origin_access_identity.this.etag
  description = "The current version of the origin access identity's information. For example: E2QWRUHAPOMQZL."
}

output "iam_arn" {
  value       = aws_cloudfront_origin_access_identity.this.iam_arn
  description = "A pre-generated ARN for use in S3 bucket policies (see below). Example: arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity E2QWRUHAPOMQZL."
}

output "id" {
  value       = aws_cloudfront_origin_access_identity.this.id
  description = "The identifier for the origin access identity."
}

output "s3_canonical_user_id" {
  value       = aws_cloudfront_origin_access_identity.this.s3_canonical_user_id
  description = "The Amazon S3 canonical user ID for the origin access identity, which you use when giving the origin access identity read permission to an object in Amazon S3."
}
