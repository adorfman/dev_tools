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

output "exec-output" {
  value =  [
    for c in lxd_instance.dev_container : {
      "name"     =  c.name 
      "ip"       = c.ipv4_address
      "location" = c.location
      "status"   = c.status
    }
  ]
}
