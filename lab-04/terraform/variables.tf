variable "docker_host" {
  description = "Docker endpoint supplied by the deployment workflow."
  type        = string
}

variable "port" {
  description = "Host port assigned to the Nginx proxy."
  type        = number
}

variable "bind_ip" {
  description = "Host IP address where the Nginx proxy publishes its port."
  type        = string
}

variable "public_url" {
  description = "Public base URL supplied by the course deployment workflow."
  type        = string
  default     = null
}
