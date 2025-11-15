variable "proxmox_api_url" {
  description = "Proxmox API URL (e.g., https://proxmox.example.com:8006/api2/json)"
  type        = string
}

variable "proxmox_api_token_id" {
  description = "Proxmox API Token ID (e.g., root@pam!mytoken)"
  type        = string
}

variable "proxmox_api_token_secret" {
  description = "Proxmox API Token Secret"
  type        = string
  sensitive   = true
}

variable "proxmox_tls_insecure" {
  description = "Skip TLS verification"
  type        = bool
  default     = true
}

# Talos VM Configuration
variable "talos_vm_name" {
  description = "Name of the Talos VM"
  type        = string
  default     = "talos-vm-01"
}

variable "talos_vm_cores" {
  description = "Number of CPU cores for the Talos VM"
  type        = number
  default     = 2
}

variable "talos_vm_memory" {
  description = "Memory in MB for the Talos VM"
  type        = number
  default     = 4096
}

variable "talos_vm_disk_size" {
  description = "Disk size for the Talos VM (e.g., '32G')"
  type        = string
  default     = "32G"
}

variable "talos_vm_storage" {
  description = "Storage location for the Talos VM disk"
  type        = string
  default     = "local-lvm"
}

variable "talos_vm_bridge" {
  description = "Network bridge for the Talos VM"
  type        = string
  default     = "vmbr0"
}
