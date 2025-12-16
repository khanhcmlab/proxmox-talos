#!/bin/bash

CLUSTER_NAME=home-lab

# Current DHCP IPs
CONTROL_PLANE_1=192.168.1.33
CONTROL_PLANE_2=192.168.1.209
CONTROL_PLANE_3=192.168.1.112
WORKER1=192.168.1.214
WORKER2=192.168.1.122

# Target Static IPs
NEW_CONTROL_PLANE_1=192.168.1.50
NEW_CONTROL_PLANE_2=192.168.1.51
NEW_CONTROL_PLANE_3=192.168.1.52
NEW_WORKER1=192.168.1.53
NEW_WORKER2=192.168.1.54

talosctl gen secrets -o _out/secrets.yaml --force
talosctl gen config --with-secrets _out/secrets.yaml $CLUSTER_NAME https://$CONTROL_PLANE_1:6443 --force -o _out/config
TALOSCONFIG="_out/config/talosconfig"

if [ ! -f "$TALOSCONFIG" ]; then
    echo "Error: talosconfig not found at $TALOSCONFIG"
    echo "Please run gen-config-and-apply.sh first to generate the config"
    exit 1
fi

echo "Patching static IP configurations to Talos nodes..."

mkdir -p _out/patches

# Patch Control Plane 1
echo "Patching Control Plane 1 ($CONTROL_PLANE_1 -> $NEW_CONTROL_PLANE_1)..."
talosctl machineconfig patch _out/config/controlplane.yaml --patch @control-plane1.yml --output _out/patches/control-plane1-patch.yml

# Patch Control Plane 2
echo "Patching Control Plane 2 ($CONTROL_PLANE_2 -> $NEW_CONTROL_PLANE_2)..."
talosctl machineconfig patch _out/config/controlplane.yaml --patch @control-plane2.yml --output _out/patches/control-plane2-patch.yml

# Patch Control Plane 3
echo "Patching Control Plane 3 ($CONTROL_PLANE_3 -> $NEW_CONTROL_PLANE_3)..."
talosctl machineconfig patch _out/config/controlplane.yaml --patch @control-plane3.yml --output _out/patches/control-plane3-patch.yml

# Patch Worker 1
echo "Patching Worker 1 ($WORKER1 -> $NEW_WORKER1)..."
talosctl machineconfig patch _out/config/worker.yaml --patch @worker1.yml --output _out/patches/worker1-patch.yml

# Patch Worker 2
echo "Patching Worker 2 ($WORKER2 -> $NEW_WORKER2)..."
talosctl machineconfig patch _out/config/worker.yaml --patch @worker2.yml --output _out/patches/worker2-patch.yml

echo ""
echo "Applying configurations to each node..."

# Apply config to Control Plane 1
echo "Applying config to Control Plane 1..."
talosctl apply-config --insecure -n $CONTROL_PLANE_1 --file _out/patches/control-plane1-patch.yml

# Apply config to Control Plane 2
echo "Applying config to Control Plane 2..."
talosctl apply-config --insecure -n $CONTROL_PLANE_2 --file _out/patches/control-plane2-patch.yml

# Apply config to Control Plane 3
echo "Applying config to Control Plane 3..."
talosctl apply-config --insecure -n $CONTROL_PLANE_3 --file _out/patches/control-plane3-patch.yml

# Apply config to Worker 1
echo "Applying config to Worker 1..."
talosctl apply-config --insecure -n $WORKER1 --file _out/patches/worker1-patch.yml

# Apply config to Worker 2
echo "Applying config to Worker 2..."
talosctl apply-config --insecure -n $WORKER2 --file _out/patches/worker2-patch.yml

# sleep 20
# talosctl reboot --insecure --nodes $CONTROL_PLANE_1,$CONTROL_PLANE_2,$CONTROL_PLANE_3,$WORKER1,$WORKER2

# echo ""
echo "Done! Nodes will reboot with new static IPs."
echo "After reboot, update your talosconfig endpoints to use the new IPs:"
echo "  talosctl config endpoint $NEW_CONTROL_PLANE_1 $NEW_CONTROL_PLANE_2 $NEW_CONTROL_PLANE_3"
