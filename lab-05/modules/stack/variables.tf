variable "environment" {
  description = "Environment name used to scope Docker resources."
  type        = string
}

variable "replicas" {
  description = "Number of application copies in this environment."
  type        = number
  default     = 2

  validation {
    condition     = var.replicas >= 1 && floor(var.replicas) == var.replicas
    error_message = "The number of replicas must be a positive integer."
  }
}

variable "image_ref" {
  description = "Catshop image reference pinned to its registry digest."
  type        = string

  validation {
    condition     = can(regex("^[^@[:space:]]+@sha256:[0-9a-f]{64}$", var.image_ref))
    error_message = "The Catshop image must be a registry reference pinned to a SHA-256 digest."
  }
}

variable "db_password" {
  description = "Postgres password from this environment's DB_PASSWORD secret."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.db_password) > 0
    error_message = "The DB_PASSWORD secret must be set for this environment."
  }
}

variable "app_secret" {
  description = "Application secret from this environment's APP_SECRET secret."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.app_secret) > 0
    error_message = "The APP_SECRET secret must be set for this environment."
  }
}

variable "cat_greeting" {
  description = "Greeting from this environment's CAT_GREETING variable."
  type        = string
}
