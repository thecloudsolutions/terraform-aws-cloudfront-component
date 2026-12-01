output "caller_reference" {
  value       = aws_cloudfront_public_key.this.caller_reference
  description = "Internal value used by CloudFront to allow future updates to the public key configuration."
}

output "etag" {
  value       = aws_cloudfront_public_key.this.etag
  description = "The current version of the public key. For example: E2QWRUHAPOMQZL."
}

output "id" {
  value       = aws_cloudfront_public_key.this.id
  description = "The identifier for the public key. For example: K3D5EWEUDCCXON."
}
