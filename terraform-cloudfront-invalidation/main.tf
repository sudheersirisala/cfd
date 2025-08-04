
module "cf_invalidation_s3" {
#  for_each = var.bucket_cloudfront_map

  source = "./modules/s3-cloudfront-invalidation"

  bucket_name                = each.value.bucket_name
  cloudfront_distribution_id = module.cloudfront_distribution.cloudfront_distribution_id
}


module "cloudfront_distribution" {
  source = "./modules/cloudfront-distribution"

  bucket_name             = var.bucket_name
  origin_path             = var.origin_path
  default_ttl             = var.default_ttl
  min_ttl                 = var.min_ttl
  max_ttl                 = var.max_ttl
#  aliases                 = var.aliases
  viewer_protocol_policy  = var.viewer_protocol_policy
  is_enabled              = var.is_enabled
}