resource "aws_instance" "my_ec2" {
  ami           = "ami-024294779773cf91a"   # Amazon Linux 2 (example for eu-west-2 / London)
  instance_type = "t2.micro"
  key_name = "MyThirdServerKey"
  vpc_security_group_ids  = [aws_security_group.allow_ssh.id]
  tags = {
    Name = "nc-terraform-ec2"
  }
}

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}