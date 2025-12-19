# Pick a kube-vip version (example uses latest release var from docs; feel free to pin)
export VIP=192.168.1.100
export KVVERSION=$(curl -sL https://api.github.com/repos/kube-vip/kube-vip/releases | jq -r ".[0].name")
export INTERFACE=ens18

# If your workstation has Docker:
# alias kube-vip="docker run --network host --rm ghcr.io/kube-vip/kube-vip:$KVVERSION"

# Generate a StaticPod manifest in ARP mode for **services only**

alias kube-vip="sudo ctr image pull ghcr.io/kube-vip/kube-vip:$KVVERSION; sudo ctr run --rm --net-host ghcr.io/kube-vip/kube-vip:$KVVERSION vip /kube-vip"

kube-vip manifest pod \
    --interface $INTERFACE \
    --address $VIP \
    --controlplane \
    --arp \
    --leaderElection \
    --enableLoadBalancer \
    --ddns \
    --bgp=false > kube-vip.yaml