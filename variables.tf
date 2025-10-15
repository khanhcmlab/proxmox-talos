# Proxmox provider configuration variables
variable "proxmox_endpoint" {
  description = "Proxmox VE API endpoint (e.g., https://your-proxmox-server:8006)"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API token (format: PVEAPIToken=username@realm!token_name=secret)"
  type        = string
  sensitive   = true
}

variable "proxmox_insecure" {
  description = "Skip TLS verification (set to false in production)"
  type        = bool
  default     = true
}

variable "proxmox_node" {
  description = "Proxmox node name where the VM will be created"
  type        = string
}

# VM configuration variables
variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "talos-vm"
}

variable "vm_id" {
  description = "VM ID (must be unique)"
  type        = number
  default     = 100
}

variable "vm_cpu_cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 2
}

variable "vm_cpu_type" {
  description = "CPU type"
  type        = string
  default     = "host"
}

variable "vm_memory_mb" {
  description = "Amount of memory in MB"
  type        = number
  default     = 2048
}

variable "vm_disk_datastore" {
  description = "Datastore for VM disk"
  type        = string
  default     = "local-lvm"
}

variable "vm_disk_size_gb" {
  description = "Disk size in GB"
  type        = number
  default     = 20
}

variable "vm_network_bridge" {
  description = "Network bridge for VM"
  type        = string
  default     = "vmbr0"
}

# Cloud-init configuration
variable "enable_cloud_init" {
  description = "Enable cloud-init configuration"
  type        = bool
  default     = false
}

variable "vm_ip_address" {
  description = "Static IP address (leave empty for DHCP)"
  type        = string
  default     = ""
}

variable "vm_ip_netmask" {
  description = "Network netmask (e.g., 24 for /24)"
  type        = number
  default     = 24
}

variable "vm_ip_gateway" {
  description = "Network gateway IP address"
  type        = string
  default     = ""
}

variable "vm_user" {
  description = "Default user for cloud-init"
  type        = string
  default     = "root"
}

variable "vm_password" {
  description = "Default password for cloud-init"
  type        = string
  default     = ""
  sensitive   = true
}

variable "vm_ssh_keys" {
  description = "List of SSH public keys"
  type        = list(string)
  default     = []
}

variable "vm_dns_servers" {
  description = "List of DNS servers"
  type        = list(string)
  default     = ["8.8.8.8", "8.8.4.4"]
}

variable "vm_dns_domain" {
  description = "DNS domain"
  type        = string
  default     = "local"
}

# Template configuration
variable "vm_template_name" {
  description = "Template name to clone from (leave empty for fresh install)"
  type        = string
  default     = ""
}

variable "vm_template_id" {
  description = "Template VM ID to clone from"
  type        = number
  default     = null
}

# VM runtime configuration
variable "vm_started" {
  description = "Start VM after creation"
  type        = bool
  default     = true
}

variable "vm_tags" {
  description = "List of tags for the VM"
  type        = list(string)
  default     = ["terraform", "talos"]
}

variable "vm_description" {
  description = "VM description"
  type        = string
  default     = "Talos VM managed by Terraform"
}