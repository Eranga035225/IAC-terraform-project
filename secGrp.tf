resource "aws_security_group" "dov-sg2" {
  name        = "dov-sg2"
  description = "dov-sg2"
  # vpc_id      = aws_vpc.main.id

  tags = {
    Name = "dov-sg2"
  }
}

resource "aws_vpc_security_group_ingress_rule" "sshfromyIP" {
  security_group_id = aws_security_group.dov-sg2.id
  cidr_ipv4         = "0.0.0.0/0" # your IP address with /32 suffix, e.g.
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.dov-sg2.id
  cidr_ipv4         = "0.0.0.0/0" # allow from anywhere
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

# resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv6" {
#   security_group_id = aws_security_group.dov-sg2.id
#   cidr_ipv6         = "::/0" # allow from anywhere
#   from_port         = 80
#   ip_protocol       = "tcp"
#   to_port           = 80
# }



resource "aws_vpc_security_group_egress_rule" "allowAllOutbound_ipv4" {
  security_group_id = aws_security_group.dov-sg2.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}

resource "aws_vpc_security_group_egress_rule" "allowAllOutbound_ipv6" {
  security_group_id = aws_security_group.dov-sg2.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}