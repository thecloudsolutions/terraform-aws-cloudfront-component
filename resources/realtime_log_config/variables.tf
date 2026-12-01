variable "endpoint" {
  type = object({
    stream_type = string
    # (Required) The type of data stream where real-time log data is sent. The only valid value is Kinesis.

    kinesis_stream_config = object({
      # (Required) The Amazon Kinesis data stream configuration.
      role_arn = string
      # (Required) The ARN of an IAM role that CloudFront can use to send real-time log data to the Kinesis data stream. 
      stream_arn = string
      # (Required) The ARN of the Kinesis data stream.
    })
  })
  description = "(Required) The Amazon Kinesis data streams where real-time log data is sent."
}

variable "fields" {
  type        = list(string)
  description = "(Required) A list of fields to include in the real-time log configuration. Valid values are: `timestamp`, `c-ip`, `x-edge-location`, `sc-bytes`, `cs-method`, `cs(Host)`, `cs-uri-stem`, `sc-status`, `cs(User-Agent)`, `cs(Cookie)`, `cs(Referer)`, `cs-protocol`, `cs-bytes`, `time-taken`."
}

variable "name" {
  type        = string
  description = "(Required) The unique name to identify this real-time log configuration."
}

variable "sampling_rate" {
  type        = number
  description = "(Required) The sampling rate for this real-time log configuration. The sampling rate determines the percentage of viewer requests that are represented in the real-time log data. An integer between 1 and 100, inclusive."
}
