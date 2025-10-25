output "container_name" {
  value = docker_container.nginx.name
}

output "container_id" {
  value = docker_container.nginx.id
}

output "mapped_port" {
  value       = docker_container.nginx.ports[0].external
  description = "Host port mapped to container port 80"
}
