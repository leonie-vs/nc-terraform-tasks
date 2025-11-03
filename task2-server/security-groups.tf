resource "aws_security_group" "allow_rules" {
  name        = "allow_rules"
  description = "Allow rules inbound / outbound traffic from custom and public IP"
  vpc_id      = aws_default_vpc.default.id

  tags = {
    Name = "de-terraform-tasks-allow_rules"
    Purpose = " sets security rules for terraform group"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ingress" {
    security_group_id = aws_security_group.allow_rules.id
    cidr_ipv4   = "185.69.144.194/32"
    from_port   = 22
    ip_protocol = "tcp"
    to_port     = 22

    tags = {
      Name = "allow_ssh"
      Purpose = "ingress port 22"
    }
}
resource "aws_vpc_security_group_ingress_rule" "allow_HTTP_ingress"{
    security_group_id = aws_security_group.allow_rules.id
    cidr_ipv4   = "0.0.0.0/0"
    from_port   = 80
    ip_protocol = "tcp"
    to_port     = 80

    tags = {
      Name = "allow_http"
      Purpose = "ingress port 80"
    }
}

resource "aws_vpc_security_group_egress_rule" "allow_egress" {
    security_group_id = aws_security_group.allow_rules.id
    cidr_ipv4 = "0.0.0.0/0"
    ip_protocol = "-1"

    tags = {
      Name = "allow_http"
      Purpose = "egress port to anywhere"
    }
}