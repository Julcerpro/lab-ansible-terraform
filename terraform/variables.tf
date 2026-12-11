variable "eve_ng_ip" {
  description = "Direccion IP del servidor EVE-NG"
  type        = string
}

variable "lab_name" {
  description = "Nombre del laboratorio en EVE-NG"
  type        = string
  default     = "Topologia_MPLS_Pinto.unl"
}

variable "routers" {
  description = "Routers de la topologia MPLS"
  type        = list(string)
  default     = ["PE_1", "PE_2", "P_1", "P_2", "RR_1"]
}
