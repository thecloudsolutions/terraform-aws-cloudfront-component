variable "distribution_id" {
  type        = string
  description = "(Required) The ID of the distribution that you are enabling metrics for."
}

variable "monitoring_subscription" {
  type = object({
    realtime_metrics_subscription_config = object({
      # (Required) A subscription configuration for additional CloudWatch metrics. 
      realtime_metrics_subscription_status = string
      # (Required) A flag that indicates whether additional CloudWatch metrics are enabled for a given CloudFront distribution. Valid values are Enabled and Disabled.
    })
  })
  description = "(Required) A monitoring subscription. This structure contains information about whether additional CloudWatch metrics are enabled for a given CloudFront distribution."
}
