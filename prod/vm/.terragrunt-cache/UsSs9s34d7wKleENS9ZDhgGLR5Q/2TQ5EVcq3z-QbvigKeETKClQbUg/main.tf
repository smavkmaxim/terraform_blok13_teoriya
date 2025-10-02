terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  zone = "ru-central1-d"
  service_account_key_file = "/opt/authorized_key.json"
}

resource "yandex_compute_instance" "vm" {
  name = "vm-${var.env}"
  zone = var.zone
  folder_id = "b1g7900iq9jgnr4sut9l"
  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id 
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "env" {
  type    = string
  default = "dev"
}

variable "image_id" {
  type    = string
  default = "fd82sqrj4uk9j7vlki3q"
}

variable "subnet_id" {
  type    = string
}
