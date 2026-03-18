variable "droplet_name" {
  description = "Name of the droplet to create"
  type        = string
  default     = var.droplet_name
}

variable "droplet_region" {
  description = "Region where the droplet will be created"
  type        = string
  default     = var.droplet_region
}

variable "droplet_size" {
  description = "Size of the droplet to create"
  type        = string
  default     = var.droplet_size
}

variable "droplet_ssh_key_name" {
  description = "Name of the SSH key to use"
  type        = string
  default     = var.droplet_ssh_key_name
}

variable "droplet_image" {
  description = "Image to use for the droplet"
  type        = string
  default     = var.droplet_image
}

variable "token"   {
  description = "DigitalOcean API token"
  type        = string
  default     = var.token
}