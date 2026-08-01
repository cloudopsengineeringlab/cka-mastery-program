#!/bin/bash

set -e

echo "======================================"
echo " Preparing Kubernetes installation"
echo "======================================"


# Update packages

sudo apt update

sudo apt upgrade -y


echo "======================================"
echo " Disable swap"
echo "======================================"


sudo swapoff -a

# Disable swap permanently

sudo sed -i '/ swap / s/^/#/' /etc/fstab


echo "======================================"
echo " Loading Kubernetes kernel modules"
echo "======================================"


cat <<EOF | sudo tee /etc/modules-load.d/k8s.conf
overlay
br_netfilter
EOF


sudo modprobe overlay
sudo modprobe br_netfilter


echo "======================================"
echo " Configuring sysctl parameters"
echo "======================================"


cat <<EOF | sudo tee /etc/sysctl.d/k8s.conf

net.bridge.bridge-nf-call-iptables = 1
net.bridge.bridge-nf-call-ip6tables = 1
net.ipv4.ip_forward = 1

EOF


sudo sysctl --system


echo "======================================"
echo " Installing required packages"
echo "======================================"


sudo apt install -y \
ca-certificates \
curl \
gnupg


echo "======================================"
echo " Adding Kubernetes repository"
echo "======================================"


sudo mkdir -p /etc/apt/keyrings


curl -fsSL https://pkgs.k8s.io/core:/stable:/v1.32/deb/Release.key \
| sudo gpg --dearmor \
-o /etc/apt/keyrings/kubernetes-apt-keyring.gpg


echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] \
https://pkgs.k8s.io/core:/stable:/v1.32/deb/ /" \
| sudo tee /etc/apt/sources.list.d/kubernetes.list


sudo apt update


echo "======================================"
echo " Installing Kubernetes components"
echo "======================================"


sudo apt install -y \
kubelet \
kubeadm \
kubectl


echo "======================================"
echo " Hold Kubernetes packages"
echo "======================================"


sudo apt-mark hold kubelet kubeadm kubectl


echo "======================================"
echo " Enable kubelet service"
echo "======================================"


sudo systemctl enable kubelet


echo "======================================"
echo " Kubernetes installation completed"
echo "======================================"