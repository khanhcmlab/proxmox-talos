#!/bin/bash

CLUSTER_NAME=home-lab

# Current DHCP IPs
CONTROL_PLANE_1=192.168.1.239
CONTROL_PLANE_2=192.168.1.81
CONTROL_PLANE_3=192.168.1.80
WORKER1=192.168.1.248
WORKER2=192.168.1.183
WORKER3=192.168.1.145
WORKER4=192.168.1.71
WORKER5=192.168.1.72


# Target Static IPs
NEW_CONTROL_PLANE_1=192.168.1.50
NEW_CONTROL_PLANE_2=192.168.1.51
NEW_CONTROL_PLANE_3=192.168.1.52
NEW_WORKER1=192.168.1.53
NEW_WORKER2=192.168.1.54
NEW_WORKER3=192.168.1.55
NEW_WORKER4=192.168.1.56
NEW_WORKER5=192.168.1.57

# VIP


talosctl gen secrets -o _out/secrets.yaml --force
talosctl gen config --with-secrets _out/secrets.yaml $CLUSTER_NAME https://$CONTROL_PLANE_1:6443 --force -o _out/config

TALOSCONFIG="_out/config/talosconfig"

if [ ! -f "$TALOSCONFIG" ]; then
    echo "Error: talosconfig not found at $TALOSCONFIG"
    echo "Please run gen-config-and-apply.sh first to generate the config"
    exit 1
fi

echo "Patching static IP configurations to Talos nodes..."

echo ""
echo "Applying configurations to each node..."

# Apply config to Control Plane 1
echo "Applying config to Control Plane 1..."
talosctl apply-config --insecure -n $CONTROL_PLANE_1 --file _out/config/controlplane.yaml --config-patch @control-plane1.yml --config-patch @vip.yml

# Apply config to Control Plane 2
echo "Applying config to Control Plane 2..."
talosctl apply-config --insecure -n $CONTROL_PLANE_2 --file _out/config/controlplane.yaml --config-patch @control-plane2.yml --config-patch @vip.yml
# Apply config to Control Plane 3
echo "Applying config to Control Plane 3..."
talosctl apply-config --insecure -n $CONTROL_PLANE_3 --file _out/config/controlplane.yaml --config-patch @control-plane3.yml --config-patch @vip.yml

# Apply config to Worker 1
echo "Applying config to Worker 1..."
talosctl apply-config --insecure -n $WORKER1 --file _out/config/worker.yaml --config-patch @worker1.yml

# Apply config to Worker 2
echo "Applying config to Worker 2..."
talosctl apply-config --insecure -n $WORKER2 --file _out/config/worker.yaml --config-patch @worker2.yml

# Apply config to Worker 3
echo "Applying config to Worker 3..."
talosctl apply-config --insecure -n $WORKER3 --file _out/config/worker.yaml --config-patch @worker3.yml

# Apply config to Worker 4
echo "Applying config to Worker 4..."
talosctl apply-config --insecure -n $WORKER4 --file _out/config/worker.yaml --config-patch @worker4.yml

# Apply config to Worker 5
echo "Applying config to Worker 5..."
talosctl apply-config --insecure -n $WORKER5 --file _out/config/worker.yaml --config-patch @worker5.yml

# talosctl bootstrap --nodes $NEW_CONTROL_PLANE_1 
# talosctl bootstrap --nodes 192.168.1.50 
# talosctl config endpoint $NEW_CONTROL_PLANE_1 $NEW_CONTROL_PLANE_2 $NEW_CONTROL_PLANE_3
# talosctl kubeconfig --nodes $NEW_CONTROL_PLANE_1

echo ""
echo "Done! Nodes will reboot with new static IPs."
