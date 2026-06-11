output "public_ip" {
  value = aws_instance.nginx_server.public_ip
}

output "instance_id" {
  value = aws_instance.nginx_server.id
}
