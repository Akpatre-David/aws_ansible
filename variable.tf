variable "aws-region" {
  default = "us-east-1"
}

variable "instance-type" {
  default = "t3.micro"
}

variable "ami-id" {
  default = "ami-0ecb62995f68bb549"
}

variable "server_name" {
  default = "ansible-server"
}

variable "key_name" {
  default = "linux_key"
}   

variable "public_key_path" {
  default = "/home/davidubuntu/Desktop/aws_ansible/linux_key.pub"
}

variable "instance_count" {
  default = 2
}
variable "ssh_port" {
  default = "22"
}

variable "http_port" {
  default = "80"
}

variable "cidr_block" {
  default = "0.0.0.0/0"
}

variable "egress_protocol" {
    default = "-1"
}

