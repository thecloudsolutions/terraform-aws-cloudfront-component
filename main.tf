module "cloudfront" {
  source = "./module"

  for_each = var.cloudfront_map

  distribution              = each.value.distribution
  origin_access_controls    = lookup(each.value, "origin_access_controls", {})
  cache_policies            = lookup(each.value, "cache_policies", {})
  origin_request_policies   = lookup(each.value, "origin_request_policies", {})
  response_headers_policies = lookup(each.value, "response_headers_policies", {})
  functions                 = lookup(each.value, "functions", {})
  vpc_origins               = lookup(each.value, "vpc_origins", {})
  monitoring_subscription   = lookup(each.value, "monitoring_subscription", null)
}
