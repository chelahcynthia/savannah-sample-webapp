output "container_name" {
  value = docker_container.web_app_container.name
}

output "app_url" {
  value = "http://localhost:8080"
}
