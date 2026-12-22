# key-pair
resource "aws_key_pair" "terra-key-ec2" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

# vpc and security groups
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_groups" {
  name        = "terra-automate-sg"
  description = "This is the security groups for the learning purposes "
  vpc_id      = aws_default_vpc.default.id

  #inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }

  #outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open"
  }

  tags = {
    name = "automate-security-groups"
  }
}

resource "aws_instance" "terra-automate-aws_instance" {
  #count = 2 # meta argument

  for_each = tomap({
    automate-micro  = "t2.micro"
    automate-medium = "t2.medium"
    automate-small = "t2.small"
  })

  depends_on = [aws_security_group.my_security_groups]

  key_name        = aws_key_pair.terra-key-ec2.key_name
  security_groups = [aws_security_group.my_security_groups.name, "default"]
  instance_type   = each.value
  ami             = var.ec2_ami_id
  user_data       = file("install_nginx.sh")
  root_block_device {
    volume_size = var.env == "prod" ? 20 : var.ec2_default_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = each.key

  }
}
