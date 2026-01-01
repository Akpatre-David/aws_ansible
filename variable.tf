variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID"
  default     = "ami-0ecb62995f68bb549"
}

variable "server_name" {
  description = "Base name for EC2 instances"
  default     = "ansible-server"
}

variable "key_name" {
  description = "AWS key pair name"
  default     = "linux_key"
}

variable "public_key_path" {
  description = "Path to public SSH key"
  default     = "/home/davidubuntu/Desktop/aws_ansible/linux_key.pub"
}

variable "instance_count" {
  description = "Number of EC2 instances"
  default     = 2
}

variable "ssh_port" {
  description = "SSH port"
  default     = 22
}

variable "http_port" {
  description = "HTTP port"
  default     = 80
}

variable "cidr_block" {
  description = "Allowed CIDR block"
  default     = "0.0.0.0/0"
}

variable "egress_protocol" {
  description = "Egress protocol"
  default     = -1
}
