variable "lxd_host" {
  type    = string
}

variable "lxd_port" {
  type    = string
  default = "8443"
}

variable "lxd_password" {
  type    = string
}

terraform {
  required_providers {
    lxd = {
      source = "terraform-lxd/lxd"
      version = "1.7.2"
    }
  }
}

provider "lxd" {
  generate_client_certificates = true
  accept_remote_certificate    = true

  lxd_remote {
    name     = "dev-lxd-host"
    scheme   = "https"
    address  = var.lxd_host
    port     = var.lxd_port
    password = var.lxd_password
    default  = true
  }

}

resource "lxd_cached_image" "focal" {
  source_remote = "ubuntu"
  source_image  = "20.04"
}

resource "lxd_container" "test" {
  name        = "test-container"
  image       = lxd_cached_image.focal.fingerprint
  profiles    = ["default"]
  ephemeral   = false

  config = {
    "boot.autostart" = true
  }

  limits = {
    cpu = 2
  }

}

output "ip" {
  value = lxd_container.test.ip_address
}
