variable "proxmox_api_url" {
  description = "Proxmox API URL (e.g., https://proxmox.example.com:8006/api2/json)"
  type        = string
}

variable "proxmox_user" {
  description = "Proxmox User (e.g., root@pam)"
  type        = string
}

variable "proxmox_password" {
  description = "Proxmox Password"
  type        = string
  sensitive   = true
}

variable "proxmox_tls_insecure" {
  description = "Skip TLS verification"
  type        = bool
  default     = true
}

variable "proxmox_host" {
  description = "Proxmox Hostname or IP (Node hp)"
  type        = string
}

variable "proxmox_host_gl" {
  description = "Proxmox Hostname or IP (Node gl)"
  type        = string
}

variable "proxmox_host_hoang1" {
  description = "Proxmox Hostname or IP (Node hoang1)"
  type        = string
}

variable "proxmox_host_hoang2" {
  description = "Proxmox Hostname or IP (Node hoang2)"
  type        = string
}

variable "ssh_user" {
  description = "SSH User for Proxmox Host"
  type        = string
}

variable "ssh_private_key" {
  description = "SSH Private Key for Proxmox Host"
  type        = string
  sensitive   = true
}