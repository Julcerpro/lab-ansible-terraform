variable "eve_url" {
  type    = string
  default = "http://192.168.233.128"
}

variable "eve_user" {
  type    = string
  default = "admin"
}

variable "eve_password" {
  type      = string
  sensitive = true
  default   = "eve"
}

variable "iol_image" {
  description = "Binario IOS L3 instalado en /opt/unetlab/addons/iol/bin/"
  type        = string
  default     = "i86bi-linux-l3-adventerprisek9-15.4.1T.bin"
}
