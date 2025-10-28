#############################################
# 🌍 PROJETO TERRAFORM + AWS (Gustavo Ribeiro)
# Infraestrutura: S3 + VPC + Subnet + SG + EC2
#############################################

#############################
# 🚀 Recurso 1: Bucket S3
#############################
resource "aws_s3_bucket" "meu_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "Bucket Terraform Gustavo"
    Environment = "Dev"
  }
}

#############################
# 🌐 Recurso 2: VPC e Subnet
#############################
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "main-vpc"
  }
}

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "sa-east-1a"

  tags = {
    Name = "public-subnet"
  }
}

#############################
# 🔐 Recurso 3: Security Group
#############################
resource "aws_security_group" "allow_web" {
  name        = "allow_web"
  description = "Permite acesso via HTTP, HTTPS e SSH"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "Permitir acesso HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Permitir acesso HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Permitir acesso SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "SG-Web-Terraform"
  }
}

#############################
# 💻 Recurso 4: Instância EC2
#############################
resource "aws_instance" "meu_servidor" {
  ami                    = "ami-0ba39aef11896824a" # Amazon Linux 2023 (sa-east-1)
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.allow_web.id]

  tags = {
    Name = "Servidor Terraform Gustavo"
  }
}
