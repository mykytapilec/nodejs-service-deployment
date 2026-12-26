resource "digitalocean_ssh_key" "app" {
  name       = "${var.project_name}-ssh-key"
  public_key = file(pathexpand(var.ssh_public_key_path))
}

resource "digitalocean_droplet" "app" {
  name   = var.project_name
  region = var.region
  size   = var.droplet_size
  image  = var.droplet_image

  ssh_keys = [
    digitalocean_ssh_key.app.fingerprint
  ]

  tags = [
    "nodejs-service",
    "terraform"
  ]
}
