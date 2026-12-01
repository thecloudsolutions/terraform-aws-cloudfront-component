output "arn" {
  value       = aws_cloudfront_field_level_encryption_config.this.arn
  description = "The Field Level Encryption Config ARN."
}

output "caller_reference" {
  value       = aws_cloudfront_field_level_encryption_config.this.caller_reference
  description = "Internal value used by CloudFront to allow future updates to the Field Level Encryption Config."
}

output "etag" {
  value       = aws_cloudfront_field_level_encryption_config.this.etag
  description = "The current version of the Field Level Encryption Config. For example: E2QWRUHAPOMQZL."
}

output "id" {
  value       = aws_cloudfront_field_level_encryption_config.this.id
  description = "The identifier for the Field Level Encryption Config. For example: K3D5EWEUDCCXON."
}
