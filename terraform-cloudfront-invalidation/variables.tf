
variable "bucket_cloudfront_map" {
  type = map(object({
    bucket_name                = string
    cloudfront_distribution_id = string
  }))
}


#CFD variables
variable "bucket_name" {
  type        = string
  description = "S3 bucket name used for CloudFront origin"
}

variable "origin_path" {
  type        = string
  description = "Origin path within the S3 bucket"
  default     = ""
}

variable "default_ttl" {
  type        = number
  default     = 3600
}

variable "min_ttl" {
  type        = number
  default     = 0
}

variable "max_ttl" {
  type        = number
  default     = 86400
}

# variable "aliases" {
#   type        = list(string)
#   default     = []
# }

variable "viewer_protocol_policy" {
  type        = string
  default     = "redirect-to-https"
}

variable "is_enabled" {
  type        = bool
  default     = true
}
