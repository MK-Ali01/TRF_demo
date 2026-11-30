variable "docker_host" {
  description = "Docker daemon address. Default is the Docker Desktop named pipe on Windows."
  type        = string
  default     = "npipe:////./pipe/docker_engine"
}

variable "image_name" {
  description = "Docker image to run"
  type        = string
  default     = "nginx:latest"
}

variable "container_name" {
  description = "Name of the container created by Terraform"
  type        = string
  default     = "tf-jenkins-nginx"
}

variable "external_port" {
  description = "Port on the host machine that maps to port 80 in the container"
  type        = number
  default     = 8081
}
