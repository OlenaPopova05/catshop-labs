output "url" {
  description = "Base URL of the Nginx proxy."
  value       = trimsuffix(coalesce(var.public_url, "http://${var.bind_ip}:${var.port}"), "/")
}
