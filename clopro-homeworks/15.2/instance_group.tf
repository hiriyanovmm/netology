resource "yandex_compute_instance_group" "lamp" {
  name               = "lamp-group"
  folder_id          = var.folder_id
  service_account_id = yandex_iam_service_account.ig.id

  depends_on = [yandex_resourcemanager_folder_iam_member.ig]

  instance_template {
    platform_id = "standard-v3"

    resources {
      cores         = 2
      memory        = 2
      core_fraction = 20
    }

    boot_disk {
      initialize_params {
        image_id = var.image_id
        type     = "network-hdd"
        size     = 10
      }
    }

    network_interface {
      network_id         = yandex_vpc_network.net.id
      subnet_ids         = [yandex_vpc_subnet.a.id]
      nat                = true
      security_group_ids = [yandex_vpc_security_group.sg.id]
    }

    metadata = {
      ssh-keys  = "yc-user:${file(pathexpand(var.ssh_pub_key_path))}"
      user-data = <<-EOF
        #cloud-config
        write_files:
          - path: /var/www/html/index.html
            permissions: "0644"
            content: |
              <html><body>
              <h1>LAMP, host: HOSTNAME_PLACEHOLDER</h1>
              <img src="https://storage.yandexcloud.net/${yandex_storage_bucket.img.bucket}/${yandex_storage_object.cat.key}" width="400">
              </body></html>
        runcmd:
          - sed -i "s/HOSTNAME_PLACEHOLDER/$(hostname)/" /var/www/html/index.html
      EOF
    }
  }

  scale_policy {
    fixed_scale {
      size = var.vm_count
    }
  }

  allocation_policy {
    zones = [var.zone]
  }

  deploy_policy {
    max_unavailable = 1
    max_expansion   = 0
  }

  health_check {
    interval            = 5
    timeout             = 2
    healthy_threshold   = 3
    unhealthy_threshold = 3
    http_options {
      port = 80
      path = "/"
    }
  }

  dynamic "load_balancer" {
    for_each = var.lb_mode == "nlb" ? [1] : []
    content {
      target_group_name = "lamp-nlb-tg"
    }
  }

  dynamic "application_load_balancer" {
    for_each = var.lb_mode == "alb" ? [1] : []
    content {
      target_group_name = "lamp-alb-tg"
    }
  }
}
