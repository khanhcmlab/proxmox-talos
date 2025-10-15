# Simple example for creating a Talos VM on Proxmox
module "talos_vm" {
  source = "../.."

  # Proxmox connection
  proxmox_endpoint  = var.proxmox_endpoint
  proxmox_api_token = var.proxmox_api_token
  proxmox_node      = var.proxmox_node

  # VM configuration
  vm_name          = "talos-simple"
  vm_id            = 101
  vm_cpu_cores     = 2
  vm_memory_mb     = 2048
  vm_disk_size_gb  = 20

  # Use DHCP for networking
  enable_cloud_init = false
  vm_started        = true
}

# Variables for the example
variable "proxmox_endpoint" {
  description = "Proxmox API endpoint"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token"
  type        = string
  sensitive   = true
}

variable "proxmox_node" {
  description = "Proxmox node name"
  type        = string
}

# Outputs
output "vm_info" {
  description = "VM information"
  value = {
    id   = module.talos_vm.vm_id
    name = module.talos_vm.vm_name
    node = module.talos_vm.vm_node
  }
}