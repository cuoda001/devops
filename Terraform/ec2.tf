# key-pair
resource "aws_key_pair" "terra-key-ec2" {
  key_name = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}

# vpc and security groups
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_groups" {
  name = "terra-automate-sg"
  description = "This is the security groups for the learning purposes "
  vpc_id = aws_default_vpc.default.id

  #inbound rules
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }

  #outbound rules
  egress  {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open"
  }

  tags = {
    name = "automate-security-groups"
  }
}

resource "aws_instance" "terra-automate-aws_instance" {
  key_name = aws_key_pair.terra-key-ec2.key_name
  security_groups = [aws_security_group.my_security_groups.name, "default"]
  instance_type = var.ec2_instance_type
  ami = var.ec2_ami_id

  root_block_device {
    volume_size = var.ec2_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    name = "terra-automate-aws_instance"

  }
}
