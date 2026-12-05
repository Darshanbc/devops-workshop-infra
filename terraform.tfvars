aws_region    = "ap-south-1"
ami_id        = "ami-00f9432980e1a6641"
instance_type = "t3.large"
subnet_id     = "subnet-07ed275e59ea63408"
ingress_rules = [
  {
    description = "SSH from the student IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

]
ecr_repository_arn = "ARN :arn:aws:ecr:ap-south-1:865681832876:repository/team-25/canteen-api"
instance_name  = "workshop-jenkins-261100680025"
fileName       = "jenkins_key"
filePermission = "0600"
