variable "ami_id" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "ssh_cidr" {
  type = string
}

variable "splunk_cidr" {
  type = string
}

variable "splunk_password" {
  type      = string
  sensitive = true
}  