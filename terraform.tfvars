aws_region    = "ap-south-1"
ami_id        = "ami-09d8c1e69d114dbf7"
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
