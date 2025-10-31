resource "aws_security_group" "allow_ssh" {
  name        = "allow_ssh"
  description = "Allow ssh inbound traffic from custom IP"
  vpc_id      = aws_default_vpc.default.id

  tags = {
    Name = "allow_ssh"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_ingress" {
    security_group_id = aws_security_group.allow_ssh.id
    cidr_ipv4   = "85.255.236.36/32"
    from_port   = 22
    ip_protocol = "tcp"
    to_port     = 22
}

# resource "aws_vpc_security_group_egress_rule" "allow_ssh_egress" {
#     # TO BE IMPLEMENTED
# }