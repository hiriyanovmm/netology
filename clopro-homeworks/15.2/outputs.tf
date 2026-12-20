output "image_url" {
  value = "https://storage.yandexcloud.net/${yandex_storage_bucket.img.bucket}/${yandex_storage_object.cat.key}"
}

output "nlb_ip" {
  value = var.lb_mode == "nlb" ? [
    for l in yandex_lb_network_load_balancer.nlb[0].listener :
    [for a in l.external_address_spec : a.address]
  ] : null
}

output "alb_ip" {
  value = var.lb_mode == "alb" ? yandex_alb_load_balancer.alb[0].listener[0].endpoint[0].address[0].external_ipv4_address[0].address : null
}

output "lb_mode" {
  value = var.lb_mode
}
