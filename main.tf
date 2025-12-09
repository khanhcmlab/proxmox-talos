terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.87.0"
    }
  }

  backend "s3" {
    bucket         = "khanhcmlab-terraform-state"
    key            = "proxmox-services/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "khanhcmlab-terraform-locks"
    encrypt        = true
  }
}

provider "proxmox" {
  endpoint = var.proxmox_api_url
  username = var.proxmox_user
  password = var.proxmox_password
  insecure = var.proxmox_tls_insecure

  ssh {
    agent       = false
    username    = var.ssh_user
    private_key = var.ssh_private_key
    node {
      name    = "hp"
      address = var.proxmox_host
    }
    node {
      name    = "gl"
      address = var.proxmox_host_gl
    }
    node {
      name    = "hoang1"
      address = var.proxmox_host_hoang1
    }
  }
}

resource "proxmox_virtual_environment_download_file" "talos_image" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "hp"
  url                 = "https://github.com/siderolabs/talos/releases/download/v1.11.5/metal-amd64.iso"
  file_name           = "talos-metal-amd64.iso"
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_download_file" "talos_image_gl" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "gl"
  url                 = "https://github.com/siderolabs/talos/releases/download/v1.11.5/metal-amd64.iso"
  file_name           = "talos-metal-amd64.iso"
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_download_file" "talos_image_hoang1" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "hoang1"
  url                 = "https://github.com/siderolabs/talos/releases/download/v1.11.5/metal-amd64.iso"
  file_name           = "talos-metal-amd64.iso"
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_1" {
  name      = "talos-control-plane-1"
  node_name = "hp"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.50/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_1" {
  name      = "talos-worker-1"
  node_name = "hp"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 24576
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.53/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_2" {
  name      = "talos-control-plane-2"
  node_name = "gl"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 3072
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_gl.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.51/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_2" {
  name      = "talos-worker-2"
  node_name = "gl"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 5120
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_gl.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.54/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_public_key]
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_3" {
  name      = "talos-control-plane-3"
  node_name = "hoang1"

  cpu {
    cores = 2
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_hoang1.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "192.168.1.52/24"
        gateway = "192.168.1.1"
      }
    }

    user_account {
      username = var.vm_user
      password = var.vm_password
      keys     = [var.vm_ssh_public_key]
    }
  }
}