terraform {
  backend "s3" {
    bucket = "safiatu-terraform-state-2026"
    key    = "terraform-splunk/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}