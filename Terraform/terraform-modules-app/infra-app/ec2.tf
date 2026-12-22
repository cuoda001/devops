# key-pair
resource "aws_key_pair" "terra-key-ec2" {
  key_name   = "${var.env}-infra-app-key"
  public_key = file("terra-key-ec2.pub")

  tags = {
    Environment = var.env
  }
}

# vpc and security groups
resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_groups" {
  name        = "${var.env}-infra-app-sg"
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
   Name = "${var.env}-infra-app-sg"
  }
}

resource "aws_instance" "terra-automate-aws_instance" {
  count = var.instance_count
  depends_on = [aws_security_group.my_security_groups]
  key_name        = aws_key_pair.terra-key-ec2.key_name
  security_groups = [aws_security_group.my_security_groups.name, "default"]
  instance_type   = var.instance_type
  ami             = var.ec2_ami_id
  root_block_device {
    volume_size = var.env == "prod" ? 20 : 10
    volume_type = "gp3"
  }

  tags = {
    Name = "${var.env}-infra-app-instance"
    Environment = var.env
  }
}
