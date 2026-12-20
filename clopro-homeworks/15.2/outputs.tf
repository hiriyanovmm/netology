output "image_url" {
  value = "https://storage.yandexcloud.net/${yandex_storage_bucket.img.bucket}/${yandex_storage_object.cat.key}"
}

output "nlb_ip" {
  value = [for l in yandex_lb_network_load_balancer.nlb.listener : [for a in l.external_address_spec : a.address]]
}

output "alb_ip" {
  value = yandex_alb_load_balancer.alb.listener[0].endpoint[0].address[0].external_ipv4_address[0].address
}
