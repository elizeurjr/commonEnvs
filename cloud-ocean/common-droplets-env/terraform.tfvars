droplet_name = "server-app"
droplet_region = "nyc1"
droplet_size = "s-1vcpu-1gb"
# ssh key name should match the name of an existing SSH key in your DigitalOcean account
droplet_ssh_key_name = "digital-ocean-tf-key"
droplet_image = "ubuntu-24-04-x64"
# DigitalOcean API token should be set as an environment variable named TF_TOKEN_DIGITALOCEAN
token="TF_TOKEN_DIGITALOCEAN"