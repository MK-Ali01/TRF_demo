output "container_name" {
  description = "Name of the running container"
  value       = docker_container.nginx.name
}

output "container_url" {
  description = "URL to open in a browser"
  value       = "http://localhost:${var.external_port}"
}
