terraform {
  required_version = ">= 1.5.0"
  required_providers {
    eveng = {
      source  = "CorentinPtrl/eveng"
    }
  }
}

provider "eveng" {
  host     = var.eve_url
  username = var.eve_user
  password = var.eve_password
<<<<<<< HEAD
=======
}

resource "eveng_lab" "mpls_lab" {
  name        = "Topologia_MPLS_Pinto_TF"
  author      = "NetDevOps"
  description = "Topologia MPLS desplegada con Terraform"
}

resource "eveng_network" "mgmt_cloud" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "Mgmt-Cloud"
  type     = "pnet0"
  left     = 420
  top      = 40
}

resource "eveng_node" "pe_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 180
  top      = 220
}

resource "eveng_node" "p_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "P_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 360
  top      = 140
}

resource "eveng_node" "p_2" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "P_2"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 360
  top      = 300
}

resource "eveng_node" "rr_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "RR_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 520
  top      = 220
}

resource "eveng_node" "pe_2" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE_2"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 680
  top      = 220
>>>>>>> origin/main
}

resource "eveng_lab" "mpls_lab" {
  name        = "Topologia_MPLS_Pinto_TF"
  author      = "NetDevOps"
  description = "Topologia MPLS desplegada con Terraform"
}

resource "eveng_network" "mgmt_cloud" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "Mgmt-Cloud"
  type     = "pnet0"
  left     = 420
  top      = 40
}

resource "eveng_node" "pe_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 180
  top      = 220
}

resource "eveng_node" "p_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "P_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 360
  top      = 140
}

resource "eveng_node" "p_2" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "P_2"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 360
  top      = 300
}

resource "eveng_node" "rr_1" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "RR_1"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 520
  top      = 220
}

resource "eveng_node" "pe_2" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "PE_2"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 680
  top      = 220
}


resource "eveng_node" "r_nuevo" {
  lab_path = eveng_lab.mpls_lab.path
  name     = "R_NUEVO"
  template = "iol"
  type     = "iol"
  image    = var.iol_image
  ethernet = 2
  left     = 440
  top      = 420
}