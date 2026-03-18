output "droplet_ip" {
  value = digitalocean_droplet.serverApp.ipv4_address
}