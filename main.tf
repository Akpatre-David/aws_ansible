
resource "aws_key_pair" "linux_key" {
  key_name   = var.key_name
  public_key = file (var.public_key_path)
}

resource "aws_security_group" "ssh" {
  name = "allow_ssh_http"

  ingress {
    from_port   = var.ssh_port
    to_port     = var.ssh_port
    protocol    = "tcp"
    cidr_blocks = var.cidr_block
  }

  ingress {
    from_port   = var.http_port
    to_port     = var.http_port
    protocol    = "tcp"
    cidr_blocks = var.cidr_block
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = var.egress_protocol
    cidr_blocks = var.cidr_block
  }
}

resource "aws_instance" "linux" {
  count         = var.instance_count
  ami           = var.ami-id
  instance_type = var.instance-type
  key_name      = aws_key_pair.linux_key.key_name
  security_groups = [aws_security_group.ssh.name]

  tags = {
    Name = "ansible-server-${count.index + 1}"
  }
}

output "ip_address" {
  value = aws_instance.linux[*].public_ip
}


