# Plantilla base para Topologia_MPLS_Pinto.unl (PE_1, PE_2, P_1, P_2, RR_1).
# Completa el bloque provider y recursos segun el provider de EVE-NG que uses.

terraform {
  required_version = ">= 1.5.0"
}

output "lab_target" {
  value = "${var.lab_name} en ${var.eve_ng_ip} con nodos: ${join(", ", var.routers)}"
}
