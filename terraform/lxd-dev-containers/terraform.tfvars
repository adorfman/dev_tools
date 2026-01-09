lxd_host  = "https://192.168.56.201:8443"
lxd_port  = "8443" 
lxd_password = "testtest12"

dist_images = {
  debian_bookworm = {
    image  = "debian/12",
    remote = "images"
  },
  alma_9 = {
    image  = "almalinux/9",
    remote = "images"
  },
  ubuntu_noble = {
    image  = "24.04",
    remote = "ubuntu"
  } 
}

dist_containers = { 
  debian_bookworm = {
    name  = "debian-bookworm",
    image = "debian_bookworm"
  },
  ubuntu_noble = {
    name  = "ubuntu-noble",
    image = "ubuntu_noble"
  },
  alma_9 = {
    name  = "alma-9",
    image = "alma_9"
  }, 
}
