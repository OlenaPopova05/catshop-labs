variable "docker_host" {
  description = "Docker endpoint supplied by the deployment workflow."
  type        = string
}

variable "image_ref" {
  description = "Catshop image reference pinned to its registry digest."
  type        = string
}

variable "db_password" {
  description = "Postgres password from this environment's DB_PASSWORD secret."
  type        = string
  sensitive   = true
}

variable "app_secret" {
  description = "Application secret from this environment's APP_SECRET secret."
  type        = string
  sensitive   = true
}

variable "cat_greeting" {
  description = "Greeting from this environment's CAT_GREETING variable."
  type        = string
}
