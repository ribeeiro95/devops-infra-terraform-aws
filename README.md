# 🚀 Projeto Terraform AWS – Gustavo Ribeiro

Este projeto demonstra a criação de uma infraestrutura na AWS usando **Terraform**, incluindo:

- **Bucket S3**  
- **VPC** e **Subnet Pública**  
- **Security Group** (HTTP, HTTPS e SSH)  
- **Instância EC2** (Amazon Linux 2023)  

O objetivo é fornecer um ambiente de teste/deploy pronto para estudos e portfólio.

---

## 🧰 Tecnologias utilizadas

- [Terraform](https://www.terraform.io/) (>= v1.5.0)  
- [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest) (~> v5.0)  
- Amazon Web Services (região **sa-east-1**)  

---

## 📁 Estrutura do projeto

```

devops-infra-terraform-aws/
├── main.tf         # Recursos AWS: S3, VPC, Subnet, SG, EC2
├── variables.tf    # Variáveis do projeto
├── outputs.tf      # Outputs da infraestrutura
├── provider.tf     # Configuração do provider AWS
└── terraform.tfvars # Valores das variáveis (opcional)

````

---

## ⚙️ Pré-requisitos

1. Conta AWS ativa com permissões para criar:  
   - S3, VPC, Subnet, Security Groups e EC2  
2. Terraform instalado na máquina (>= v1.5.0)  
3. AWS CLI configurada localmente (opcional, para verificar recursos)  

---

## 📝 Variáveis configuráveis

No arquivo `variables.tf`:

| Variável         | Descrição                       | Valor padrão                         |
|-----------------|---------------------------------|-------------------------------------|
| `bucket_name`    | Nome do bucket S3               | `gustavo-terraform-bucket-sa-east-1` |
| `instance_type`  | Tipo da instância EC2           | `t2.micro`                           |
| `aws_region`     | Região AWS                       | `sa-east-1`                          |

---

## 🚀 Como usar

1. Inicialize o Terraform e instale o provider AWS:

```bash
terraform init
````

2. Valide a configuração:

```bash
terraform validate
```

3. Crie um **plano de execução**:

```bash
terraform plan
```

4. Aplique o plano e crie a infraestrutura:

```bash
terraform apply -auto-approve
```

5. Confira os **outputs da infraestrutura**:

```bash
terraform output
```

Exemplo de saída:

```
bucket_name = gustavo-terraform-bucket-sa-east-1
instance_public_ip = 54.94.xxx.xxx
vpc_id = vpc-0abc123def456
subnet_id = subnet-0abc123def456
```

6. Para **remover toda a infraestrutura**, utilize:

```bash
terraform destroy -auto-approve
```

---

## 📦 Recursos criados

| Recurso                        | Descrição                                   |
| ------------------------------ | ------------------------------------------- |
| `aws_s3_bucket.meu_bucket`     | Bucket S3 para armazenar arquivos           |
| `aws_vpc.main`                 | Rede virtual privada                        |
| `aws_subnet.public`            | Subnet pública para instâncias EC2          |
| `aws_security_group.allow_web` | Permite acesso HTTP, HTTPS e SSH            |
| `aws_instance.meu_servidor`    | EC2 Amazon Linux 2023, associada à VPC e SG |

---

## 🔒 Segurança

* O Security Group permite acesso público em **HTTP(80), HTTPS(443) e SSH(22)**.
* Para ambientes de produção, **restrinja os IPs de acesso SSH**.

---

## 📌 Observações

* Este projeto é ideal para **aprendizado e portfólio DevOps**.
* Todos os recursos são criados na região **sa-east-1**.
* O bucket S3 criado é **não versionado e público apenas se configurado manualmente**.

---

## 👤 Autor

**Gustavo Ribeiro** – Corretor de imóveis e entusiasta de tecnologia & DevOps
[GitHub](https://github.com/ribeeiro95)

---

## 📖 Referências

* [Documentação Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
* [Terraform: Getting Started](https://developer.hashicorp.com/terraform/tutorials)

```