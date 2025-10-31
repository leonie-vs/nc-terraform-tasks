resource "aws_instance" "my_ec2" {
  ami           = "ami-024294779773cf91a"   # Amazon Linux 2 (example for eu-west-2 / London)
  instance_type = "t2.micro"
  tags = {
    Name = "nc-terraform-ec2"
  }
}
