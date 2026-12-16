terraform {
  required_version = ">= 1.5.0"
  required_providers {
    eveng = {
      source = "CorentinPtrl/eveng"
    }
  }
}

provider "eveng" {
  host     = var.eve_url
  username = var.eve_user
  password = var.eve_password
}

resource "eveng_lab" "mpls_lab" {
  name        = "Topologia_MPLS_Pinto_TF"
  author      = "NetDevOps"
  description = "Topologia MPLS desplegada con Terraform"
}

resource "eveng_network" "net_cloud" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "Net"
  type     = "pnet0"
  left     = 500
  top      = 620
}

# --- BORDE MATRIZ ---
resource "eveng_node" "r12_fw" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R12"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  icon     = "Firewall-2D-Kemp-S.svg"
  ethernet = 4
  left     = 60
  top      = 180
}

resource "eveng_node" "ce_matriz" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "CE-MATRIZ"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 200
  top      = 210
}

resource "eveng_node" "r11_sw" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R11"
  template = "iol"
  type     = "iol"
  image    = "i86bi-linux-l2-ipbasek9-15.1g.bin"
  icon     = "Switch L3.png"
  ethernet = 4
  left     = 130
  top      = 360
}

# --- NUCLEO MPLS ---
resource "eveng_node" "pe_01" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE-01"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 330
  top      = 130
}

resource "eveng_node" "pe_02" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE-02"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 330
  top      = 290
}

resource "eveng_node" "provider" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "Provider"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 480
  top      = 160
}

resource "eveng_node" "rr" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "RR"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 480
  top      = 330
}

resource "eveng_node" "p_03" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "P-03"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 620
  top      = 160
}

# --- BORDE SUCURSAL ---
resource "eveng_node" "ce_sucursal" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "CE-Sucursal"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 760
  top      = 160
}

resource "eveng_node" "r17" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R17"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 4
  left     = 880
  top      = 180
}

resource "eveng_node" "r13" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R13"
  template = "iol"
  type     = "iol"
  image    = "i86bi-linux-l2-ipbasek9-15.1g.bin"
  ethernet = 4
  left     = 880
  top      = 320
}

resource "eveng_node" "r15" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R15"
  template = "iol"
  type     = "iol"
  image    = "i86bi-linux-l2-ipbasek9-15.1g.bin"
  ethernet = 4
  left     = 880
  top      = 470
}