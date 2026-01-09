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
 
