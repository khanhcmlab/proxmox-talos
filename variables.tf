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

variable "proxmox_host_hoang2" {
  description = "Proxmox Hostname or IP (Node hoang2)"
  type        = string
}

variable "proxmox_host_hoang1" {
  description = "Proxmox Hostname or IP (Node hoang1)"
  type        = string
}

variable "proxmox_host_as" {
  description = "Proxmox Hostname or IP (Node as)"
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

variable "talos_control_plane_vip" {
  description = "Virtual IP for Talos control plane (load balancer or first control plane)"
  type        = string
  default     = "192.168.1.100"
}

variable "talos_node_ips" {
  description = "IP addresses for Talos nodes"
  type = object({
    control_plane_1 = string
    control_plane_2 = string
    control_plane_3 = string
    worker_1        = string
    worker_2        = string
  })
  default = {
    control_plane_1 = "192.168.1.50"
    control_plane_2 = "192.168.1.51"
    control_plane_3 = "192.168.1.52"
    worker_1        = "192.168.1.53"
    worker_2        = "192.168.1.54"
  }
}
