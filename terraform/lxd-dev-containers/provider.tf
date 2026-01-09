terraform {
  required_providers {
    lxd = {
      source = "terraform-lxd/lxd"
    }
  }
}

provider "lxd" {
  generate_client_certificates = true
  accept_remote_certificate    = true

  remote {
    name     = "dev-lxd-host"
    address  = var.lxd_host
    password = var.lxd_password
    default  = true
  }

}
 
