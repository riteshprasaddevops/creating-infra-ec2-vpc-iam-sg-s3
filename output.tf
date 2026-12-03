output "Server-Public-IP" {
  value = aws_instance.server.public_ip
}
output "Server-Private-IP" {
  value = aws_instance.server.private_ip
}
output "Server-ID" {
  value = aws_instance.server.id
}
output "bucket-name" {
  value = aws_s3_bucket.bucket.bucket
}
output "security-group-id" {
  value = aws_security_group.terraform-sg.id
}
output "vpc-id" {
  value = aws_vpc.network.id
}
output "public-subnet-id" {
  value = aws_subnet.public-subnet.id
}
output "private-subnet-id" {
  value = aws_subnet.private-subnet.id
}