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

variable "dist_images" {
  type    = map(
    object({
      remote = string,
      image  = string 
    })
  )
  default = {}
}  

variable "dist_containers" {
  type    = map(
    object({
      name  = string,
      image = string
    })
  )
  default = {}
} 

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

/*

output "ip" {
  value = lxd_container.test.ip_address
}
*/


/*
resource "lxd_cached_image" "debian13" {
  source_remote = "canonical"
  source_image  = "debian/13"
  copy_aliases  = true 
}
*/

resource "lxd_cached_image" "cached_images" {
  for_each      = var.dist_images 
  source_remote = each.value.remote
  source_image  = each.value.image
  copy_aliases  = true  
}  

resource "lxd_instance" "dev_container" {
  for_each    = var.dist_containers
  name        = each.value.name
  image       = lookup( lookup( lxd_cached_image.cached_images, each.value.image, ""), "fingerprint" , "" )
  profiles    = ["default"]
  ephemeral   = false

  config = {
    "boot.autostart" = true
  }

  limits = {
    cpu = 2
  }

}
