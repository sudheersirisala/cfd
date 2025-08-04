
bucket_cloudfront_map = {
  "site1" = {
    bucket_name                = "capcon-poc-1"
   # cloudfront_distribution_id = "E27S847OTAZP9H"
  }
  # "site2" = {
  #   bucket_name                = "my-site2-bucket"
  #   cloudfront_distribution_id = "E2WXYZ456ABC"
  # }
}

#CFD variables
bucket_name            = "capcon-poc-1"
origin_path            = "/"
default_ttl            = 604800
min_ttl                = 604800
max_ttl                = 604800  # 7 days
viewer_protocol_policy = "redirect-to-https"
is_enabled             = true