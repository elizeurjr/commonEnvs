terraform {
    required_version = "~> 1.0"
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

provider "digitalocean" {
  token = "TF_TOKEN_DIGITALOCEAN"
}

# Create a new Web Droplet in the nyc2 region
resource "digitalocean_droplet" "serverApp" {
  image   = droplet_image
  name    = var.droplet_name
  region  = var.droplet_region
  size    = var.droplet_size
  ssh_keys = [data.digitalocean_ssh_key.ssh-key.id]
}

data "digitalocean_ssh_key" "ssh-key" {
  name = var.droplet_ssh_key_name
}

resource "digitalocean_firewall" "web" {
  name = "only-22-80-and-443"

  droplet_ids = [digitalocean_droplet.web.id]

  inbound_rule {
    protocol         = "tcp"
    port_range       = "22"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "22"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

}

output "droplet_ip" {
  value = digitalocean_droplet.serverApp.ipv4_address
}