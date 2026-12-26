output "droplet_name" {
  description = "Name of the created Droplet."
  value       = digitalocean_droplet.app.name
}

output "droplet_ipv4_address" {
  description = "Public IPv4 address of the Droplet."
  value       = digitalocean_droplet.app.ipv4_address
}
