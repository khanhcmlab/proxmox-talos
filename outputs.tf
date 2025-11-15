# Talos VM Outputs
output "talos_vm_id" {
  description = "The ID of the Talos VM"
  value       = proxmox_vm_qemu.talos_vm.id
}

output "talos_vm_name" {
  description = "The name of the Talos VM"
  value       = proxmox_vm_qemu.talos_vm.name
}

output "talos_vm_ip" {
  description = "The IP address of the Talos VM"
  value       = proxmox_vm_qemu.talos_vm.default_ipv4_address
}
