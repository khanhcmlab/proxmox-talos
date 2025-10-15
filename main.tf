terraform {
  required_version = ">= 1.0"
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

# Configure the Proxmox provider with API key authentication
provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = var.proxmox_insecure
}

# Create a virtual machine
resource "proxmox_virtual_environment_vm" "talos_vm" {
  name      = var.vm_name
  node_name = var.proxmox_node
  vm_id     = var.vm_id

  # Agent configuration
  agent {
    enabled = true
  }

  # CPU configuration
  cpu {
    cores = var.vm_cpu_cores
    type  = var.vm_cpu_type
  }

  # Memory configuration  
  memory {
    dedicated = var.vm_memory_mb
  }

  # Disk configuration
  disk {
    datastore_id = var.vm_disk_datastore
    interface    = "scsi0" 
    size         = var.vm_disk_size_gb
    file_format  = "qcow2"
  }

  # Network configuration
  network_device {
    bridge = var.vm_network_bridge
    model  = "virtio"
  }

  # Cloud-init configuration (if enabled)
  dynamic "initialization" {
    for_each = var.enable_cloud_init ? [1] : []
    content {
      ip_config {
        ipv4 {
          address = var.vm_ip_address != "" ? "${var.vm_ip_address}/${var.vm_ip_netmask}" : "dhcp"
          gateway = var.vm_ip_gateway
        }
      }
      
      user_account {
        username = var.vm_user
        password = var.vm_password
        keys     = var.vm_ssh_keys
      }

      dns {
        servers = var.vm_dns_servers
        domain  = var.vm_dns_domain
      }
    }
  }

  # Operating system type
  operating_system {
    type = "l26"  # Linux 2.6+ kernel
  }

  # Template cloning (if using a template)
  dynamic "clone" {
    for_each = var.vm_template_id != null ? [1] : []
    content {
      vm_id = var.vm_template_id
    }
  }

  # Start VM after creation
  started = var.vm_started

  # Tags for organization
  tags = var.vm_tags

  # Description
  description = var.vm_description
}