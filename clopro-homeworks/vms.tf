data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

locals {
  metadata = {
    ssh-keys = "${var.vm_user}:${file(pathexpand(var.ssh_public_key_path))}"
  }
}

# ---------- NAT-инстанс ----------
resource "yandex_compute_instance" "nat" {
  name        = "nat-instance"
  hostname    = "nat-instance"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
    core_fraction = var.vm_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = var.nat_image_id   # у public/private: data.yandex_compute_image.ubuntu.id
      size     = var.vm_resources.disk_size
      type     = var.disk_type
    }
  }

  network_interface {
    subnet_id  = yandex_vpc_subnet.public.id
    ip_address = var.nat_ip # фиксированный 192.168.10.254
    nat        = true       # публичный IP, через него выходит приватная сеть
  }

  scheduling_policy {
    preemptible = var.vm_resources.preemptible
  }

  metadata = local.metadata
}

# ---------- ВМ в публичной подсети (bastion) ----------
resource "yandex_compute_instance" "public_vm" {
  name        = "public-vm"
  hostname    = "public-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
    core_fraction = var.vm_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id   # у public/private: data.yandex_compute_image.ubuntu.id
      size     = var.vm_resources.disk_size
      type     = var.disk_type
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.public.id
    nat       = true
  }

  scheduling_policy {
    preemptible = var.vm_resources.preemptible
  }

  metadata = local.metadata
}

# ---------- ВМ в приватной подсети ----------
resource "yandex_compute_instance" "private_vm" {
  name        = "private-vm"
  hostname    = "private-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
    core_fraction = var.vm_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id   # у public/private: data.yandex_compute_image.ubuntu.id
      size     = var.vm_resources.disk_size
      type     = var.disk_type
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.private.id
    nat       = false # только внутренний IP
  }

  scheduling_policy {
    preemptible = var.vm_resources.preemptible
  }

  metadata = local.metadata
}
