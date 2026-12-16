variable "docker_host" {
  description = "Docker endpoint supplied by the deployment workflow."
  type        = string
}

variable "port" {
  description = "Host port assigned to the edge proxy."
  type        = number
}

variable "bind_ip" {
  description = "Loopback address where the edge proxy publishes its port."
  type        = string
  default     = "127.0.0.1"

  validation {
    condition     = var.bind_ip == "127.0.0.1"
    error_message = "The edge port must bind to 127.0.0.1."
  }
}
