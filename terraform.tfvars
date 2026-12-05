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

ami_id        = "ami-00f9432980e1a6641"
instance_type = "t3.large"
subnet_id     = "subnet-07f76875082fb2445"
ingress_rules = [
  {
    description = "SSH from the student IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["49.204.144.232/32"]
  },
  {
    description = "HTTP access to Jenkins"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

]
fileName       = "jenkins_key"
filePermission = "0600"