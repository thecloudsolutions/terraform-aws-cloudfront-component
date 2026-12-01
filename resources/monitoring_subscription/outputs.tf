output "id" {
  value       = aws_cloudfront_monitoring_subscription.this.id
  description = "The ID of the CloudFront monitoring subscription, which corresponds to the distribution_id."
}
