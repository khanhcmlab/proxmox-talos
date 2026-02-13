terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.87.0"
    }
  }

  backend "s3" {
    bucket         = "khanhcmlab-terraform-state"
    key            = "proxmox-talos/terraform.tfstate"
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
    node {
      name    = "hoang2"
      address = var.proxmox_host_hoang2
    }
    node {
      name    = "as"
      address = var.proxmox_host_as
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

resource "proxmox_virtual_environment_download_file" "talos_image_hoang2" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "hoang2"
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

resource "proxmox_virtual_environment_download_file" "talos_image_as" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "as"
  url                 = "https://github.com/siderolabs/talos/releases/download/v1.11.5/metal-amd64.iso"
  file_name           = "talos-metal-amd64.iso"
  overwrite_unmanaged = true
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_1" {
  name      = "talos-control-plane-1"
  node_name = "hp"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_1" {
  name      = "talos-worker-1"
  node_name = "hp"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 22528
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_2" {
  name      = "talos-control-plane-2"
  node_name = "gl"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_2" {
  name      = "talos-worker-2"
  node_name = "gl"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_3" {
  name      = "talos-control-plane-3"
  node_name = "hoang2"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_hoang2.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}


resource "proxmox_virtual_environment_vm" "talos_worker_3" {
  name      = "talos-worker-3"
  node_name = "hoang2"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_hoang2.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_4" {
  name      = "talos-worker-4"
  node_name = "hoang2"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 3
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 7168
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_5" {
  name      = "talos-worker-5"
  node_name = "hoang1"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 3
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 7168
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_6" {
  name      = "talos-worker-6"
  node_name = "as"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 4
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 12288
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_virtual_environment_download_file.talos_image_as.id
    interface    = "scsi0"
    size         = 25
  }

  network_device {
    bridge = "vmbr0"
  }

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}
