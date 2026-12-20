resource "yandex_storage_bucket" "img" {
  bucket     = "${var.student}-${var.date}"
  access_key = yandex_iam_service_account_static_access_key.ig.access_key
  secret_key = yandex_iam_service_account_static_access_key.ig.secret_key

  force_destroy = true

  anonymous_access_flags {
    read = true
    list = false
  }

  depends_on = [yandex_resourcemanager_folder_iam_member.ig]
}

resource "yandex_storage_object" "cat" {
  bucket       = yandex_storage_bucket.img.bucket
  key          = "cat.jpg"
  source       = "${path.module}/cat.jpg"
  content_type = "image/jpeg"
  access_key   = yandex_iam_service_account_static_access_key.ig.access_key
  secret_key   = yandex_iam_service_account_static_access_key.ig.secret_key
}
