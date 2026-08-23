variable "ami_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t2.medium"
}

variable "instance_name" {
  type    = string
  default = "splunk-server"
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
