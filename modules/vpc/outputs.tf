output "vpc_id" {
  value = aws_vpc.myvpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "private_subnet_id" {
  value = aws_subnet.private_subnet.id
}

output "my_security_group_id" {
  value = aws_security_group.my_security_group.id
}

output "private_security_group_id" {
  value = aws_security_group.private_security_group.id
}