variable "aws_region" {
  description = "AWS region containing the AMI and subnet."
  type        = string
}

variable "ami_id" {
  description = "Linux AMI ID in the selected region."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins."
  type        = string
  default     = "t3.medium"
}

variable "subnet_id" {
  description = "Existing public subnet ID."
  type        = string
}

variable "instance_name"{
  description="Name tag for the Jenkins EC2 instance."
  type=string
  default="workshop-jenkins"
}

variable "ingress_rules" {
  description = "Inbound security group rules for the workshop Jenkins host."
  type = list(object({
    description      = optional(string)
    from_port        = number
    to_port          = number
    protocol         = string
    cidr_blocks      = optional(list(string), [])
    ipv6_cidr_blocks = optional(list(string), [])
    prefix_list_ids  = optional(list(string), [])
    security_groups  = optional(list(string), [])
    self             = optional(bool, false)
  }))
  nullable = false
}
# -------------------------Jenkins file variables-------------------
variable "instance_name" { type = string }
variable "fileName" { type = string }
variable "filePermission" { type = string }