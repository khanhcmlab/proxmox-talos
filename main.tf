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
    node {
      name    = "hoang2"
      address = var.proxmox_host_hoang2
    }
  }
}

resource "null_resource" "create_snippets_dir_hp" {
  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = var.ssh_user
      private_key = var.ssh_private_key
      host        = var.proxmox_host
    }

    inline = [
      "mkdir -p /var/lib/vz/snippets"
    ]
  }
}

resource "null_resource" "create_snippets_dir_gl" {
  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = var.ssh_user
      private_key = var.ssh_private_key
      host        = var.proxmox_host_gl
    }

    inline = [
      "mkdir -p /var/lib/vz/snippets"
    ]
  }
}

resource "null_resource" "create_snippets_dir_hoang1" {
  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = var.ssh_user
      private_key = var.ssh_private_key
      host        = var.proxmox_host_hoang1
    }

    inline = [
      "mkdir -p /var/lib/vz/snippets"
    ]
  }
}

resource "null_resource" "create_snippets_dir_hoang2" {
  provisioner "remote-exec" {
    connection {
      type        = "ssh"
      user        = var.ssh_user
      private_key = var.ssh_private_key
      host        = var.proxmox_host_hoang2
    }

    inline = [
      "mkdir -p /var/lib/vz/snippets"
    ]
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

resource "proxmox_virtual_environment_file" "talos_config_cp1" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "hp"

  depends_on = [null_resource.create_snippets_dir_hp]

  source_raw {
    data = <<EOF
machine:
  network:
    interfaces:
      - interface: ens18
        dhcp: false
        addresses:
          - "192.168.1.50/24"
        routes:
          - network: "0.0.0.0/0"
            gateway: "192.168.1.1"
EOF
    file_name = "talos-config-cp1.yaml"
  }
}

resource "proxmox_virtual_environment_file" "talos_config_worker1" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "hp"

  depends_on = [null_resource.create_snippets_dir_hp]

  source_raw {
    data = <<EOF
machine:
  network:
    interfaces:
      - interface: ens18
        dhcp: false
        addresses:
          - "192.168.1.53/24"
        routes:
          - network: "0.0.0.0/0"
            gateway: "192.168.1.1"
EOF
    file_name = "talos-config-worker1.yaml"
  }
}

resource "proxmox_virtual_environment_file" "talos_config_cp2" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "gl"

  depends_on = [null_resource.create_snippets_dir_gl]

  source_raw {
    data = <<EOF
machine:
  network:
    interfaces:
      - interface: ens18
        dhcp: false
        addresses:
          - "192.168.1.51/24"
        routes:
          - network: "0.0.0.0/0"
            gateway: "192.168.1.1"
EOF
    file_name = "talos-config-cp2.yaml"
  }
}

resource "proxmox_virtual_environment_file" "talos_config_worker2" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "gl"

  depends_on = [null_resource.create_snippets_dir_gl]

  source_raw {
    data = <<EOF
machine:
  network:
    interfaces:
      - interface: ens18
        dhcp: false
        addresses:
          - "192.168.1.54/24"
        routes:
          - network: "0.0.0.0/0"
            gateway: "192.168.1.1"
EOF
    file_name = "talos-config-worker2.yaml"
  }
}

resource "proxmox_virtual_environment_file" "talos_config_cp3" {
  content_type = "snippets"
  datastore_id = "local"
  node_name    = "hoang1"

  depends_on = [null_resource.create_snippets_dir_hoang1]

  source_raw {
    data = <<EOF
machine:
  network:
    interfaces:
      - interface: ens18
        dhcp: false
        addresses:
          - "192.168.1.52/24"
        routes:
          - network: "0.0.0.0/0"
            gateway: "192.168.1.1"
EOF
    file_name = "talos-config-cp3.yaml"
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_1" {
  name      = "talos-control-plane-1"
  node_name = "hp"

  depends_on = [proxmox_virtual_environment_file.talos_config_cp1]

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

  initialization {
    datastore_id      = "local-lvm"
    interface         = "ide2"
    user_data_file_id = proxmox_virtual_environment_file.talos_config_cp1.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_1" {
  name      = "talos-worker-1"
  node_name = "hp"

  depends_on = [proxmox_virtual_environment_file.talos_config_worker1]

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

  initialization {
    datastore_id      = "local-lvm"
    interface         = "ide2"
    user_data_file_id = proxmox_virtual_environment_file.talos_config_worker1.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_2" {
  name      = "talos-control-plane-2"
  node_name = "gl"

  depends_on = [proxmox_virtual_environment_file.talos_config_cp2]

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

  initialization {
    datastore_id      = "local-lvm"
    interface         = "ide2"
    user_data_file_id = proxmox_virtual_environment_file.talos_config_cp2.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_worker_2" {
  name      = "talos-worker-2"
  node_name = "gl"

  depends_on = [proxmox_virtual_environment_file.talos_config_worker2]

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

  initialization {
    datastore_id      = "local-lvm"
    interface         = "ide2"
    user_data_file_id = proxmox_virtual_environment_file.talos_config_worker2.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}

resource "proxmox_virtual_environment_vm" "talos_control_plane_3" {
  name      = "talos-control-plane-3"
  node_name = "hoang1"

  depends_on = [proxmox_virtual_environment_file.talos_config_cp3]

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

  initialization {
    datastore_id      = "local-lvm"
    interface         = "ide2"
    user_data_file_id = proxmox_virtual_environment_file.talos_config_cp3.id

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
}