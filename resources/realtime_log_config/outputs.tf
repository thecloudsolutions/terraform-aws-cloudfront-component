output "id" {
  value       = aws_cloudfront_realtime_log_config.this.id
  description = "The ID of the CloudFront real-time log configuration."
}

output "arn" {
  value       = aws_cloudfront_realtime_log_config.this.arn
  description = "The ARN (Amazon Resource Name) of the CloudFront real-time log configuration."
}
