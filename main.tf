terraform {
  required_version = ">= 1.0"

  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = ">= 2.9.14"
    }
  }
}

provider "proxmox" {
  pm_api_url          = var.proxmox_api_url
  pm_api_token_id     = var.proxmox_api_token_id
  pm_api_token_secret = var.proxmox_api_token_secret
  pm_tls_insecure     = var.proxmox_tls_insecure
}

resource "proxmox_vm_qemu" "talos_vm" {
  name        = var.talos_vm_name
  target_node = "hp"
  iso         = "local:iso/metal-amd64.iso"

  # VM Settings
  cores   = var.talos_vm_cores
  sockets = 1
  memory  = var.talos_vm_memory

  # Boot settings
  boot   = "order=scsi0;ide2"
  scsihw = "virtio-scsi-pci"

  # OS type
  os_type = "l26"

  # Disk configuration
  disk {
    size    = var.talos_vm_disk_size
    type    = "scsi"
    storage = var.talos_vm_storage
  }

  # Network configuration
  network {
    model  = "virtio"
    bridge = var.talos_vm_bridge
  }

  # VM lifecycle
  onboot = true
  agent  = 0
}
