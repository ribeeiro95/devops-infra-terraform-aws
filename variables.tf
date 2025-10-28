variable "bucket_name" {
  description = "Nome do bucket S3"
  type        = string
  default     = "gustavo-terraform-bucket-sa-east-1"
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t2.micro"
}

variable "aws_region" {
  description = "Região AWS"
  type        = string
  default     = "sa-east-1"
}
