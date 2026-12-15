variable "sa_key_file" {
  description = "Путь к authorized key сервисного аккаунта (JSON)"
  type        = string
  default     = "~/.authorized_key.json"
}

variable "cloud_id" {
  type = string
}

variable "folder_id" {
  type = string
}

variable "zone" {
  description = "Зона доступности"
  type        = string
  default     = "ru-central1-d"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/adm_hiryanov_pub"
}

variable "vm_user" {
  type    = string
  default = "ubuntu"
}

variable "public_cidr" {
  type    = list(string)
  default = ["192.168.10.0/24"]
}

variable "private_cidr" {
  type    = list(string)
  default = ["192.168.20.0/24"]
}

variable "nat_image_id" {
  description = "Образ NAT-инстанса из задания"
  type        = string
  default     = "fd80mrhj8fl2oe87o4e1"
}

variable "nat_ip" {
  type    = string
  default = "192.168.10.254"
}

variable "disk_type" {
  description = "Тип загрузочного диска: network-hdd | network-ssd | network-ssd-nonreplicated"
  type        = string
  default     = "network-hdd"
}

variable "vm_resources" {
  description = "Ресурсы ВМ (одинаковые для всех, учебный стенд)"
  type = object({
    cores         = number
    memory        = number
    core_fraction = number
    disk_size     = number
    preemptible   = bool
  })
  default = {
    cores         = 2
    memory        = 2
    core_fraction = 20
    disk_size     = 10
    preemptible   = true
  }
}
