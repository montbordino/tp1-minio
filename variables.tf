variable "minio_server" {
  type    = string
}

variable "minio_user" {
  type      = string
  sensitive = true
}

variable "minio_password" {
  type      = string
  sensitive = true
}

variable "bucket_name" {
  type    = string
}

variable "webpath" {
  type    = string
}

variable "index_file" {
  type    = string
}

variable "css_file" {
  type    = string
}
