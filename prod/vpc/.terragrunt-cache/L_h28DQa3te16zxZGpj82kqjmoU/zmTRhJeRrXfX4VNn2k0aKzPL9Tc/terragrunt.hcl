# файл для VPC
terraform {
  source = "../../modules/vpc"
}

inputs = {
    cidr_block = ["192.168.100.0/24"]
#    env        = "dev"
    env        = "prod"
    zone       = "ru-central1-a"
}

