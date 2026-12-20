resource "yandex_alb_backend_group" "bg" {
  count = var.lb_mode == "alb" ? 1 : 0
  name  = "lamp-bg"

  http_backend {
    name             = "b1"
    weight           = 1
    port             = 80
    target_group_ids = [yandex_compute_instance_group.lamp.application_load_balancer[0].target_group_id]

    healthcheck {
      timeout  = "2s"
      interval = "3s"
      http_healthcheck {
        path = "/"
      }
    }
  }
}

resource "yandex_alb_http_router" "router" {
  count = var.lb_mode == "alb" ? 1 : 0
  name  = "lamp-router"
}

resource "yandex_alb_virtual_host" "vh" {
  count          = var.lb_mode == "alb" ? 1 : 0
  name           = "lamp-vh"
  http_router_id = yandex_alb_http_router.router[0].id

  route {
    name = "root"
    http_route {
      http_route_action {
        backend_group_id = yandex_alb_backend_group.bg[0].id
      }
    }
  }
}

resource "yandex_alb_load_balancer" "alb" {
  count              = var.lb_mode == "alb" ? 1 : 0
  name               = "lamp-alb"
  network_id         = yandex_vpc_network.net.id
  security_group_ids = [yandex_vpc_security_group.sg.id]

  allocation_policy {
    location {
      zone_id   = var.zone
      subnet_id = yandex_vpc_subnet.a.id
    }
  }

  listener {
    name = "http"
    endpoint {
      address {
        external_ipv4_address {}
      }
      ports = [80]
    }
    http {
      handler {
        http_router_id = yandex_alb_http_router.router[0].id
      }
    }
  }
}
