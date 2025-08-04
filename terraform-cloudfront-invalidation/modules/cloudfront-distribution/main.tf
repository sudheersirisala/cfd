#Adding CloudFront Distribution
resource "aws_cloudfront_distribution" "s3_distribution" {
  enabled = var.is_enabled
#  aliases = var.aliases

  origin {
    domain_name = "${var.bucket_name}.s3.ap-south-1.amazonaws.com"
    origin_id   = var.bucket_name

    s3_origin_config {
      origin_access_identity = "" # Optional if using OAC/OAI
    }
  }

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = var.bucket_name

    viewer_protocol_policy = var.viewer_protocol_policy

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }

    min_ttl     = var.min_ttl
    default_ttl = var.default_ttl
    max_ttl     = var.max_ttl
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name = "${var.bucket_name}-cf-distribution"
  }
}
