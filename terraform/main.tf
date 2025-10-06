# Create a Docker network (VPC equivalent)
resource "docker_network" "web_network" {
  name = "web_network"
}

# Create a Docker image (simulate VM)
resource "docker_image" "web_app_image" {
  name         = "devops-assessment-app:latest"
  keep_locally = true
}

# Create a container (VM)
resource "docker_container" "web_app_container" {
  name  = "web_app_container"
  image = docker_image.web_app_image.name
  networks_advanced {
    name = docker_network.web_network.name
  }

  ports {
    internal = 8080
    external = 8080
  }
}
