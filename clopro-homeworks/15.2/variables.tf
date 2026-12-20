variable "sa_key_file" {
  type    = string
  default = "~/.ssh/yc_svc_authorized_key.json"
}

variable "cloud_id" {
  type = string
  default = "b1g5e2u3vjfhcta5u75c"
}

variable "folder_id" {
  type = string
  default = "b1gl4ritu3jghgdhulun"
}

variable "zone" {
  type    = string
  default = "ru-central1-a"
}

variable "student" {
  type    = string
  default = "hiriyanovmm"
}

variable "date" {
  type    = string
  default = "20122026"
}

variable "image_id" {
  type    = string
  default = "fd827b91d99psvq5fjit"
}

variable "ssh_pub_key_path" {
  type    = string
  default = "~/.ssh/adm_hiryanov_pub"
}

variable "vm_count" {
  type    = number
  default = 3
}

variable "lb_mode" {
  type    = string
  default = "nlb"
  validation {
    condition     = contains(["nlb", "alb"], var.lb_mode)
    error_message = "lb_mode must be nlb or alb."
  }
}
