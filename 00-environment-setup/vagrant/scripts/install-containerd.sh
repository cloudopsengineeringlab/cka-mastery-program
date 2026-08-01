#!/bin/bash

set -e

echo "======================================"
echo " Installing containerd"
echo "======================================"


# Update system packages

sudo apt update

sudo apt install -y \
ca-certificates \
curl \
gnupg \
lsb-release


echo "======================================"
echo " Installing containerd package"
echo "======================================"


sudo apt install -y containerd


echo "======================================"
echo " Generating containerd configuration"
echo "======================================"


sudo mkdir -p /etc/containerd

containerd config default | sudo tee /etc/containerd/config.toml > /dev/null


echo "======================================"
echo " Configuring systemd cgroup driver"
echo "======================================"


sudo sed -i \
's/SystemdCgroup = false/SystemdCgroup = true/' \
/etc/containerd/config.toml


echo "======================================"
echo " Restarting containerd service"
echo "======================================"


sudo systemctl restart containerd

sudo systemctl enable containerd


echo "======================================"
echo " Checking containerd status"
echo "======================================"


sudo systemctl status containerd --no-pager


echo "======================================"
echo " containerd installation completed"
echo "======================================"