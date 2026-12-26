variable "do_token" {
  description = "DigitalOcean API token."
  type        = string
  sensitive   = true
}

variable "project_name" {
  description = "Name prefix for DigitalOcean resources."
  type        = string
  default     = "nodejs-service"
}

variable "region" {
  description = "DigitalOcean region."
  type        = string
  default     = "fra1"
}

variable "droplet_size" {
  description = "DigitalOcean Droplet size."
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "droplet_image" {
  description = "Operating system image."
  type        = string
  default     = "ubuntu-24-04-x64"
}

variable "ssh_public_key_path" {
  description = "Path to the local SSH public key."
  type        = string
}
