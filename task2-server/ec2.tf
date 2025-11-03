resource "aws_instance" "my_ec2" {
  ami           = "ami-024294779773cf91a"   # Amazon Linux 2 (example for eu-west-2 / London)
  instance_type = "t2.micro"
  key_name = "MyThirdServerKey"
  vpc_security_group_ids  = [aws_security_group.allow_rules.id]
  user_data = <<-EOF
  #!/bin/bash 
  sudo echo "Start Up Launch 2" > /home/ec2-user/startup.txt 
  sudo yum update -y
  sudo yum install -y httpd
  sudo systemctl start httpd
  sudo systemctl enable httpd
  mkdir -p /var/www/html/
  echo "<h1>Hello from Terraform\!</h1>" | sudo tee /var/www/html/index.html
  EOF

  user_data_replace_on_change = true
  lifecycle {
  create_before_destroy = true
  }

  tags = {
    Name = "nc-terraform-ec2"
    Purpose = "webserver deployment"
  }
}

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
    Purpose = "the default virtual private cloud used by the webserver"
  }
}


