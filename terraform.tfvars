aws_region    = "ap-south-1"
ami_id        = "ami-00f9432980e1a6641"
instance_type = "t3.large"
subnet_id     = "subnet-0e31083c071d01142"
ingress_rules = [
  {
    description = "SSH from the student IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["45.112.148.130/32"]
  },
  {
    description = "HTTP access to Jenkins"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

]
instance_name ="workshop-jenkins-kiran.261100610008"
fileName       = "jenkins_key"
filePermission = "0600"
