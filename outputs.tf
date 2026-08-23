output "splunk_instance_id" {
  description = "Splunk EC2 instance ID"
  value       = module.splunk.instance_id
}

output "splunk_private_ip" {
  description = "Splunk server private IP"
  value       = module.splunk.private_ip
}

output "splunk_public_ip" {
  description = "Splunk server public IP"
  value       = module.splunk.public_ip
}

output "splunk_url" {
  description = "Splunk Web URL"
  value       = module.splunk.splunk_url
}