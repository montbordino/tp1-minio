variable "minio_server" {
  type        = string
  default     = "127.0.0.1:9000"
}

variable "minio_user" {
  type        = string
  default     = "minioadmin"
  sensitive   = true
}

variable "minio_password" {
  type        = string
  default     = "minioadmin"
  sensitive   = true
}

variable "bucket_name" {
  type        = string
  default     = "webbucket"
}

variable "webpath" {
  type        = string
  default     = "website/src/"
}

variable "index_file" {
  type        = string
  default     = "index.html"
}

variable "css_file" {
  type        = string
  default     = "style.css"
}
