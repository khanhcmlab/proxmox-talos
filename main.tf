terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.87.0"
    }
    talos = {
      source  = "siderolabs/talos"
      version = "0.7.0"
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

resource "proxmox_virtual_environment_download_file" "talos_image_hoang2" {
  content_type        = "iso"
  datastore_id        = "local"
  node_name           = "hoang2"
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_3" {
  name      = "talos-control-plane-3"
  node_name = "hoang1"
  started   = true

  agent {
    enabled = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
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

  lifecycle {
    ignore_changes = [
      started
    ]
  }
}

# Talos Cluster Configuration
resource "talos_machine_secrets" "this" {}

data "talos_machine_configuration" "control_plane_1" {
  cluster_name     = "home-lab"
  cluster_endpoint = "https://${proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]}:6443"
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  config_patches = [
    yamlencode({
      machine = {
        network = {
          hostname = "talos-cp1"
        }
      }
    })
  ]
}

data "talos_machine_configuration" "control_plane_2" {
  cluster_name     = "home-lab"
  cluster_endpoint = "https://${proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]}:6443"
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  config_patches = [
    yamlencode({
      machine = {
        network = {
          hostname = "talos-cp2"
        }
      }
    })
  ]
}

data "talos_machine_configuration" "control_plane_3" {
  cluster_name     = "home-lab"
  cluster_endpoint = "https://${proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]}:6443"
  machine_type     = "controlplane"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  config_patches = [
    yamlencode({
      machine = {
        network = {
          hostname = "talos-cp3"
        }
      }
    })
  ]
}

data "talos_machine_configuration" "worker_1" {
  cluster_name     = "home-lab"
  cluster_endpoint = "https://${proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]}:6443"
  machine_type     = "worker"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  config_patches = [
    yamlencode({
      machine = {
        network = {
          hostname = "talos-worker1"
        }
      }
    })
  ]
}

data "talos_machine_configuration" "worker_2" {
  cluster_name     = "home-lab"
  cluster_endpoint = "https://${proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]}:6443"
  machine_type     = "worker"
  machine_secrets  = talos_machine_secrets.this.machine_secrets

  config_patches = [
    yamlencode({
      machine = {
        network = {
          hostname = "talos-worker2"
        }
      }
    })
  ]
}

resource "talos_machine_configuration_apply" "control_plane_1" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.control_plane_1.machine_configuration
  node                        = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]
  endpoint                    = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]

  depends_on = [proxmox_virtual_environment_vm.talos_control_plane_1]
}

resource "talos_machine_configuration_apply" "control_plane_2" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.control_plane_2.machine_configuration
  node                        = proxmox_virtual_environment_vm.talos_control_plane_2.ipv4_addresses[1][0]
  endpoint                    = proxmox_virtual_environment_vm.talos_control_plane_2.ipv4_addresses[1][0]

  depends_on = [proxmox_virtual_environment_vm.talos_control_plane_2]
}

resource "talos_machine_configuration_apply" "control_plane_3" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.control_plane_3.machine_configuration
  node                        = proxmox_virtual_environment_vm.talos_control_plane_3.ipv4_addresses[1][0]
  endpoint                    = proxmox_virtual_environment_vm.talos_control_plane_3.ipv4_addresses[1][0]

  depends_on = [proxmox_virtual_environment_vm.talos_control_plane_3]
}

resource "talos_machine_configuration_apply" "worker_1" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.worker_1.machine_configuration
  node                        = proxmox_virtual_environment_vm.talos_worker_1.ipv4_addresses[1][0]
  endpoint                    = proxmox_virtual_environment_vm.talos_worker_1.ipv4_addresses[1][0]

  depends_on = [proxmox_virtual_environment_vm.talos_worker_1]
}

resource "talos_machine_configuration_apply" "worker_2" {
  client_configuration        = talos_machine_secrets.this.client_configuration
  machine_configuration_input = data.talos_machine_configuration.worker_2.machine_configuration
  node                        = proxmox_virtual_environment_vm.talos_worker_2.ipv4_addresses[1][0]
  endpoint                    = proxmox_virtual_environment_vm.talos_worker_2.ipv4_addresses[1][0]

  depends_on = [proxmox_virtual_environment_vm.talos_worker_2]
}

resource "talos_machine_bootstrap" "this" {
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]
  endpoint             = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]

  depends_on = [
    talos_machine_configuration_apply.control_plane_1,
    talos_machine_configuration_apply.control_plane_2,
    talos_machine_configuration_apply.control_plane_3
  ]
}

resource "talos_cluster_kubeconfig" "this" {
  client_configuration = talos_machine_secrets.this.client_configuration
  node                 = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]
  endpoint             = proxmox_virtual_environment_vm.talos_control_plane_1.ipv4_addresses[1][0]

  depends_on = [talos_machine_bootstrap.this]
}

output "talosconfig" {
  value     = talos_machine_secrets.this.client_configuration
  sensitive = true
}

output "kubeconfig" {
  value     = talos_cluster_kubeconfig.this.kubeconfig_raw
  sensitive = true
}