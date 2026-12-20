resource "yandex_iam_service_account" "ig" {
  name = "ig-sa"
}

locals {
  ig_roles = [
    "compute.editor",
    "vpc.user",
    "vpc.publicAdmin",
    "iam.serviceAccounts.user",
    "load-balancer.editor",
    "alb.editor",
    "storage.editor",
  ]
}


resource "yandex_resourcemanager_folder_iam_member" "ig" {
  for_each  = toset(local.ig_roles)
  folder_id = var.folder_id
  role      = each.value
  member    = "serviceAccount:${yandex_iam_service_account.ig.id}"
}

resource "yandex_iam_service_account_static_access_key" "ig" {
  service_account_id = yandex_iam_service_account.ig.id
}
