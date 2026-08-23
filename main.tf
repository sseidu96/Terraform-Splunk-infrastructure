module "splunk" {
  source = "./modules/splunk"

  ami_id          = var.ami_id
  instance_type   = "t2.medium"
  instance_name   = "splunk-server"
  vpc_id          = var.vpc_id
  subnet_id       = var.subnet_id
  ssh_cidr        = var.ssh_cidr
  splunk_cidr     = var.splunk_cidr
  splunk_password = var.splunk_password
}