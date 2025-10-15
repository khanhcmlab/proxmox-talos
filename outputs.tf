# VM information outputs
output "vm_id" {
  description = "The VM ID"
  value       = proxmox_virtual_environment_vm.talos_vm.vm_id
}

output "vm_name" {
  description = "The VM name"
  value       = proxmox_virtual_environment_vm.talos_vm.name
}

output "vm_node" {
  description = "The Proxmox node where the VM is running"
  value       = proxmox_virtual_environment_vm.talos_vm.node_name
}

output "vm_started" {
  description = "Whether the VM is started"
  value       = proxmox_virtual_environment_vm.talos_vm.started
}

output "vm_mac_addresses" {
  description = "The VM network MAC addresses"
  value       = try(proxmox_virtual_environment_vm.talos_vm.mac_addresses, [])
}

output "vm_ipv4_addresses" {
  description = "The VM IPv4 addresses"  
  value       = try(proxmox_virtual_environment_vm.talos_vm.ipv4_addresses, [])
}

output "vm_ipv6_addresses" {
  description = "The VM IPv6 addresses"
  value       = try(proxmox_virtual_environment_vm.talos_vm.ipv6_addresses, [])
}