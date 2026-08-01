
---

# 2. `prerequisites.md`

```markdown
# Prerequisites


## Operating System

The lab uses:
Ubuntu Server 22.04 LTS



## Required Packages

Each node requires:

```bash
curl
wget
vim
git
apt-transport-https
ca-certificates




Install:

sudo apt update

sudo apt install -y \
curl \
wget \
vim \
git \
apt-transport-https \
ca-certificates


Disable Swap

Kubernetes requires swap disabled.

Check:

swapon --show

Disable:

sudo swapoff -a

Persist:

Edit:

/etc/fstab


Comment swap line.

Kernel Modules

Load:


sudo modprobe overlay

sudo modprobe br_netfilter

Persist:


cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF

Network Configuration

Required:

cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf
net.bridge.bridge-nf-call-iptables = 1
net.ipv4.ip_forward = 1
net.bridge.bridge-nf-call-ip6tables = 1
EOF


sudo sysctl --system