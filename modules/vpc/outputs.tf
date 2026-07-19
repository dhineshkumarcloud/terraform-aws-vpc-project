output "vpc_id" {
  value = aws_vpc.network.id
}

output "vpc_cidr" {
  value = aws_vpc.network.cidr_block
}