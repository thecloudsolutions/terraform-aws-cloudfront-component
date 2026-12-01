resource "aws_cloudfront_realtime_log_config" "this" {
  fields        = var.fields
  name          = var.name
  sampling_rate = var.sampling_rate

  endpoint {
    stream_type = var.endpoint.stream_type

    kinesis_stream_config {
      role_arn   = var.endpoint.kinesis_stream_config.role_arn
      stream_arn = var.endpoint.kinesis_stream_config.stream_arn
    }
  }
}
