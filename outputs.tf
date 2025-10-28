output "bucket_name" {
  value = aws_s3_bucket.meu_bucket.bucket
}

output "instance_public_ip" {
  value = aws_instance.meu_servidor.public_ip
}

output "vpc_id" {
  value = aws_vpc.main.id
}

output "subnet_id" {
  value = aws_subnet.public.id
}
