output "instance_id" {
  value = aws_instance.splunk.id
}

output "private_ip" {
  value = aws_instance.splunk.private_ip
}

output "public_ip" {
  value = aws_instance.splunk.public_ip
}

output "splunk_url" {
  value = "http://${aws_instance.splunk.public_ip}:8000"
}