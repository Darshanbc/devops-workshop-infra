aws_region                             = "ap-south-1"
aws_profile                            = "dev-terraform"

# ECR repository settings
repository_name                        = "canteen-api-261100610016"
image_tag_mutability                   = "IMMUTABLE"
image_tag_mutability_exclusion_filters = []
scan_on_push                           = true
encryption                             = { encryption_type = "AES256" }
force_delete                           = false
lifecycle_policy                       = null
repository_policy                      = null
tags                                   = {}
