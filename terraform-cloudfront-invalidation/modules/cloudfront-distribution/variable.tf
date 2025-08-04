#CFD variables
variable "bucket_name" {
  description = "Name of the S3 bucket to use as origin"
  type        = string
}

variable "origin_path" {
  description = "Optional origin path in S3"
  type        = string
  default     = ""
}

variable "default_ttl" {
  description = "Default TTL in seconds"
  type        = number
  default     = 3600
}

variable "min_ttl" {
  description = "Minimum TTL in seconds"
  type        = number
  default     = 0
}

variable "max_ttl" {
  description = "Maximum TTL in seconds"
  type        = number
  default     = 86400
}

# variable "aliases" {
#   description = "Optional list of alternate domain names"
#   type        = list(string)
#   default     = []
# }

variable "viewer_protocol_policy" {
  description = "Protocol policy (redirect-to-https, https-only, allow-all)"
  type        = string
  default     = "redirect-to-https"
}

variable "is_enabled" {
  description = "Enable or disable the distribution"
  type        = bool
  default     = true
}