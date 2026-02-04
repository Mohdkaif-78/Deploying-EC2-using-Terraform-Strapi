output "instance_public_ip" {
    value = aws_instance.web.public_ip
}

output "key_file_location" {
  value = local_file.private_key.filename
}

output "ssh_command" {
    value = "ssh -i ${local_file.private_key.filename} ubuntu@${aws_instance.web.public_ip}"
}