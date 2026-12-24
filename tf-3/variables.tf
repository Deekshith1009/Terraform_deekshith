variable "region" {
  default = "ap-southeast-2"
}

variable "project" {
  default = "task3"
}

locals {
  apps = {
    backend  = { port = 5000, health = "/api/hello" }
    frontend = { port = 3000, health = "/" }
  }
}
